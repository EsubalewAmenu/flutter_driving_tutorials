import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'ad_config.dart';

class AdService {
  AdService._();

  static const _firstLaunchKey = 'first_app_launch_at_ms';
  static const _adFreePeriod = Duration(hours: 24);

  static InterstitialAd? _quizInterstitial;
  static bool _initialized = false;
  static bool _adsAllowed = false;

  static bool get canShowAds => _adsAllowed;

  @visibleForTesting
  static bool isAdFreePeriodElapsed(DateTime firstLaunch, DateTime now) {
    return !now.isBefore(firstLaunch.add(_adFreePeriod));
  }

  static Future<bool> _updateAdEligibility() async {
    final preferences = await SharedPreferences.getInstance();
    final now = DateTime.now();
    final storedFirstLaunch = preferences.getInt(_firstLaunchKey);

    if (storedFirstLaunch == null) {
      await preferences.setInt(_firstLaunchKey, now.millisecondsSinceEpoch);
      _adsAllowed = false;
      return false;
    }

    final firstLaunch = DateTime.fromMillisecondsSinceEpoch(storedFirstLaunch);
    _adsAllowed = isAdFreePeriodElapsed(firstLaunch, now);
    return _adsAllowed;
  }

  static Future<void> initialize() async {
    if (kIsWeb || _initialized) return;
    try {
      // New and upgrading users receive a quiet first-day experience. AdMob
      // and its consent flow are not initialized until the period has elapsed.
      if (!await _updateAdEligibility()) return;

      final consent = ConsentInformation.instance;
      final update = Completer<void>();
      consent.requestConsentInfoUpdate(
        ConsentRequestParameters(),
        () => update.complete(),
        (error) => update.completeError(error),
      );
      await update.future;
      await ConsentForm.loadAndShowConsentFormIfRequired((error) {
        if (error != null) debugPrint('Consent form skipped: $error');
      });
      if (!await consent.canRequestAds()) return;
      await MobileAds.instance.initialize();
      _initialized = true;
      loadQuizInterstitial();
    } catch (error) {
      debugPrint('Ads initialization skipped: $error');
    }
  }

  static void loadQuizInterstitial() {
    if (!canShowAds ||
        !_initialized ||
        !AdConfig.interstitialEnabled ||
        _quizInterstitial != null) {
      return;
    }
    InterstitialAd.load(
      adUnitId: AdConfig.interstitialId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) => _quizInterstitial = ad,
        onAdFailedToLoad: (error) {
          _quizInterstitial = null;
          debugPrint('Interstitial failed to load: $error');
        },
      ),
    );
  }

  static Future<void> showQuizCompletionAd(VoidCallback onComplete) async {
    if (!canShowAds) {
      onComplete();
      return;
    }

    final preferences = await SharedPreferences.getInstance();
    final completions = (preferences.getInt('quiz_completions') ?? 0) + 1;
    await preferences.setInt('quiz_completions', completions);

    // Preserve the first-run experience and avoid showing a full-screen ad
    // after every exam. The frequency can later be tuned with Remote Config.
    final ad = completions.isEven ? _quizInterstitial : null;
    if (ad == null) {
      loadQuizInterstitial();
      onComplete();
      return;
    }

    _quizInterstitial = null;
    var completed = false;
    void finish() {
      if (completed) return;
      completed = true;
      onComplete();
    }

    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        loadQuizInterstitial();
        finish();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        loadQuizInterstitial();
        finish();
      },
    );
    ad.show();
  }
}
