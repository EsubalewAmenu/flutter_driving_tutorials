# Android release setup

The application ID remains `com.herma.apps.drivertraining`, so Google Play treats
this build as an update to the existing application.

## Signing configuration

`android/key.properties` points to the original keystore outside this repository.
Both the properties file and keystore must remain private and must never be
committed. Keep secure backups of the keystore and its credentials.

## AdMob configuration

The production AdMob application, banner and interstitial IDs are configured in
the Android Gradle file and `lib/core/ads/ad_config.dart`. These IDs are public
application identifiers, not credentials. Debug builds always override the ad
unit IDs with Google's official test IDs.

The defaults can still be overridden for a different AdMob account:

```sh
ADMOB_APP_ID=ca-app-pub-XXXX~AAAA flutter build appbundle --release \
  --build-number NEW_PLAY_VERSION_CODE \
  --dart-define=ADMOB_BANNER_ID=ca-app-pub-XXXX/YYYY \
  --dart-define=ADMOB_INTERSTITIAL_ID=ca-app-pub-XXXX/ZZZZ
```

Without overrides, `flutter build appbundle --release` uses the configured
production IDs.

New installs and users upgrading to this release do not see ads during the
first 24 hours after their first launch of this version.

## Obfuscated release and symbols

Build the Play bundle with a retained Dart symbol map:

```sh
flutter build appbundle --release --obfuscate \
  --split-debug-info=build/symbols/android
```

Upload `build/app/outputs/bundle/release/app-release.aab` to Play Console. Keep
`build/symbols/android` private and archive it with the corresponding AAB. These
files are required to decode obfuscated Dart stack traces from this exact build.

## Play Console checklist

- Confirm the new version code is higher than the version currently in Play.
- Enroll in or confirm Play App Signing and use the existing upload certificate.
- Complete Data safety, Ads, Content rating, Target audience, and App access forms.
- Publish a privacy-policy URL describing advertising, device identifiers and consent.
- Add the Play store listing in AdMob and publish `app-ads.txt` on the developer website.
- Test the signed AAB through an internal testing track before production rollout.
- Review Android vitals and the pre-launch report.

Release builds target API 36 and enable R8 code minification plus resource shrinking.
