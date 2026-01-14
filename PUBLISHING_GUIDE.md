# Quick Setup Guide for Play Store Publishing

## Step 1: Generate Upload Key

Run in terminal:
```bash
keytool -genkey -v -keystore ~/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

Save the keystore file and passwords securely!

## Step 2: Configure Signing

Create `android/key.properties`:
```properties
storePassword=<password from step 1>
keyPassword=<password from step 1>
keyAlias=upload
storeFile=<path to upload-keystore.jks>
```

## Step 3: Update Package Name

Replace all instances of `com.example.rich_spend_simulator` with your own package name (already updated to `com.jovannyrch.rich_spend_simulato`)

Files to update:
- android/app/build.gradle.kts
- android/app/src/main/AndroidManifest.xml
- android/app/src/main/kotlin/... (directory structure)

## Step 4: Update Version

In `pubspec.yaml`:
```yaml
version: 1.0.0+1  # Keep or update as needed
```

## Step 5: Create App Icons

Use: https://www.appicon.co or similar
Upload 1024x1024 icon and download Android assets

## Step 6: Setup AdMob Production IDs

1. Go to https://apps.admob.com
2. Create new app
3. Get your App ID
4. Create ad units (Banner, Rewarded)
5. Update:
   - `android/app/src/main/AndroidManifest.xml` - Replace test App ID
   - `lib/core/ads/admob_service.dart` - Add production ad unit IDs
   - `lib/features/simulator/ui/simulator_screen.dart` - Enable ads

## Step 7: Build Release APK/AAB

```bash
flutter build appbundle --release
```

Output: `build/app/outputs/bundle/release/app-release.aab`

## Step 8: Create Privacy Policy

Required because app uses:
- AdMob (collects user data)
- Internet permission

Use generator: https://app-privacy-policy-generator.firebaseapp.com

Host on:
- GitHub Pages (free)
- Your website
- Google Sites

## Step 9: Take Screenshots

- Open app on device/emulator
- Take 4-8 screenshots showing:
  - Main spending screen
  - Person selection
  - Items list
  - After purchases
- Portrait orientation (1080x1920 or similar)

## Step 10: Submit to Play Console

1. Create app in Google Play Console
2. Upload AAB file
3. Fill out store listing
4. Complete privacy policy
5. Set content rating
6. Submit for review

Typical review time: 1-3 days

## Important Commands

```bash
# Build release AAB
flutter build appbundle --release

# Build release APK (for testing)
flutter build apk --release

# Check app size
flutter build appbundle --release --analyze-size

# Run in release mode
flutter run --release

# Clean build
flutter clean && flutter pub get
```
