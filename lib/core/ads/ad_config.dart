import 'package:flutter/foundation.dart';

class AdConfig {
  const AdConfig._();

  static const _testBanner = 'ca-app-pub-3940256099942544/6300978111';
  static const _testInterstitial = 'ca-app-pub-3940256099942544/1033173712';

  static const _releaseBanner = String.fromEnvironment('ADMOB_BANNER_ID');
  static const _releaseInterstitial = String.fromEnvironment(
    'ADMOB_INTERSTITIAL_ID',
  );

  static String get bannerId => kReleaseMode ? _releaseBanner : _testBanner;
  static String get interstitialId =>
      kReleaseMode ? _releaseInterstitial : _testInterstitial;

  static bool get bannerEnabled => bannerId.isNotEmpty;
  static bool get interstitialEnabled => interstitialId.isNotEmpty;
}
