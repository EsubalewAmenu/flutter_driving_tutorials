import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'ad_config.dart';

class AdService {
  AdService._();

  static InterstitialAd? _quizInterstitial;
  static bool _initialized = false;

  static Future<void> initialize() async {
    if (kIsWeb || _initialized) return;
    try {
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
    if (!_initialized ||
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
