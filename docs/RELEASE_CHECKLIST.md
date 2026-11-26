# Android release checklist

- Confirm package ID `com.odoloom.app`, version name and build number. Google Play requires target API 36 or newer for new Android mobile apps from 31 August 2026. Recheck the policy before submission. [Google Play target API requirements](https://support.google.com/googleplay/android-developer/answer/11926878)
- Build and install the debug APK. Test an API 24 device or emulator and a current Android release. Check edge-to-edge insets, predictive back, notification permissions, documents, lock and restore.
- Inspect the merged release manifest, permissions and native library packaging for ARM64 and 16 KB Android page sizes. [Android page size guidance](https://developer.android.com/guide/practices/page-sizes)
- Provision a Play upload keystore using the publisher's secure process. Store the keystore outside the source tree. Store the secrets in local ignored `android/key.properties` or provision that file from the release CI secret store. Configure `storeFile`, `storePassword`, `keyAlias` and `keyPassword`. Use forward slashes or escaped backslashes in a Windows `storeFile` path.
- Run `flutter build appbundle --release`. Verify the bundle signature and upload key, version code and native libraries. The release configuration never falls back to the debug signing key. [Flutter Android signing and release](https://docs.flutter.dev/deployment/android)
- Publish the privacy policy, complete Quality and Data Safety reviews, generate store artwork and screenshots, and use an internal testing track after obtaining permission to upload.
- Validate Malayalam strings with an independent native speaker and run accessibility and performance checks on representative devices.

## Upload-key configuration

Use an existing upload key if the Play app already has one. For a new app, run the following from an authorized terminal after choosing a private location for the keystore. Let `keytool` prompt for the password.

```powershell
keytool -genkeypair -v -keystore "C:/secure/odoloom-upload.jks" -alias odoloom-upload -keyalg RSA -keysize 2048 -validity 10000
```

Create the ignored local `android/key.properties` file using the actual keystore path and values supplied when creating the key.

```properties
storeFile=C:/secure/odoloom-upload.jks
storePassword=<keystore password>
keyAlias=odoloom-upload
keyPassword=<key password>
```

Build with `flutter build appbundle --release` so Flutter refreshes the release plugin list. Use `jarsigner -verify -verbose -certs build/app/outputs/bundle/release/app-release.aab` to verify the signature before submission.
