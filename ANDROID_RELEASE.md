# Android release setup

The application ID remains `com.herma.apps.drivertraining`, so Google Play treats
this build as an update to the existing application.

## Required private values

1. Copy `android/key.properties.example` to `android/key.properties` and enter
   the original upload-key details. Never commit that file or the keystore.
2. Pass the AdMob application ID to Gradle and the ad-unit IDs to Dart:

```sh
ADMOB_APP_ID=ca-app-pub-XXXX~AAAA flutter build appbundle --release \
  --build-number NEW_PLAY_VERSION_CODE \
  --dart-define=ADMOB_BANNER_ID=ca-app-pub-XXXX/YYYY \
  --dart-define=ADMOB_INTERSTITIAL_ID=ca-app-pub-XXXX/ZZZZ
```

Debug builds always use Google's official test ad units. Release builds disable
an ad format when its `--dart-define` is omitted. The Gradle AdMob application-ID
placeholder falls back to Google's test ID, so verify the merged release manifest
before uploading.

## Play Console checklist

- Confirm the new version code is higher than the version currently in Play.
- Enroll in or confirm Play App Signing and use the existing upload certificate.
- Complete Data safety, Ads, Content rating, Target audience, and App access forms.
- Publish a privacy-policy URL describing advertising, device identifiers and consent.
- Add the Play store listing in AdMob and publish `app-ads.txt` on the developer website.
- Test the signed AAB through an internal testing track before production rollout.
- Review Android vitals and the pre-launch report.

Release builds target API 36 and enable R8 code minification plus resource shrinking.
