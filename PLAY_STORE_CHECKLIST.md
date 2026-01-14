# Play Store Publishing Checklist

## ✅ Completed Items

- [x] Project structure organized
- [x] Localization (EN/ES) implemented
- [x] Repository pattern for backend-ready architecture
- [x] Currency formatting
- [x] AdMob integration (currently with test IDs)
- [x] Sound effects
- [x] Progress bar widget
- [x] Image display for people and items
- [x] Rewarded ads for earning money
- [x] Bulk buying (x10, x100)

## 🔧 Required Before Publishing

### 1. App Signing & Build Configuration
- [ ] Generate upload key (keystore)
- [ ] Configure key.properties
- [ ] Update build.gradle with signing config
- [ ] Test release build

### 2. App Identity & Branding
- [ ] Create app icon (512x512 for Play Store)
- [ ] Generate adaptive icons for Android
- [x] Update applicationId (now: com.jovannyrch.rich_spend_simulato)
- [ ] Set final app name
- [ ] Choose app version (currently: 1.0.0+1)

### 3. Google AdMob Setup
- [ ] Replace test AdMob App ID in AndroidManifest.xml
- [ ] Replace test ad unit IDs in code
- [ ] Enable ads: Change `AdServiceFactory.createDisabled()` to enabled
- [ ] Test real ads in production mode

### 4. Play Store Listing
- [ ] App title (max 50 characters)
- [ ] Short description (max 80 characters)
- [ ] Full description (max 4000 characters)
- [ ] Screenshots (minimum 2, recommended 8)
  - Phone: 16:9 or 9:16 ratio
  - Tablet: Optional but recommended
- [ ] Feature graphic (1024x500)
- [ ] App icon (512x512)
- [ ] Promotional video (optional)

### 5. Legal & Privacy
- [ ] Create Privacy Policy (required for ads)
- [ ] Host Privacy Policy URL
- [ ] Review app permissions
- [ ] Add Terms of Service (optional but recommended)
- [ ] Data safety form in Play Console

### 6. Content Rating
- [ ] Complete IARC questionnaire
- [ ] Review rating for your target audience
- [ ] Add content warnings if needed

### 7. App Details & Categories
- [ ] Choose app category (Games > Simulation)
- [ ] Add tags
- [ ] Set target age group
- [ ] Choose countries/regions for distribution

### 8. Testing & Quality
- [ ] Test on multiple Android devices
- [ ] Test on different screen sizes
- [ ] Test both English and Spanish
- [ ] Test with real AdMob ads
- [ ] Test rewarded ads flow
- [ ] Verify sound plays correctly
- [ ] Test bulk buying
- [ ] Check image loading
- [ ] Internal testing track (recommended)
- [ ] Closed alpha/beta testing (recommended)

### 9. Technical Requirements
- [ ] Target API level 34 (Android 14) or higher
- [ ] Support 64-bit architectures
- [ ] Optimize app size (currently ~20MB)
- [ ] Enable ProGuard/R8 for release
- [ ] Remove debug code

### 10. Store Optimization (ASO)
- [ ] Research keywords
- [ ] Optimize title with keywords
- [ ] Write compelling description
- [ ] Create attractive screenshots
- [ ] A/B test store listing (after launch)

## 📱 Next Immediate Steps

1. **Generate Upload Key**
2. **Update Package Name**
3. **Create App Icons**
4. **Setup Real AdMob IDs**
5. **Write Store Listing**
6. **Create Screenshots**
7. **Write Privacy Policy**
8. **Test Release Build**
9. **Submit for Review**

## 🚀 Post-Launch

- [ ] Monitor crash reports
- [ ] Track user feedback
- [ ] Monitor ad performance
- [ ] Plan updates and features
- [ ] Respond to reviews
- [ ] Update screenshots/descriptions based on performance

## 📞 Important Links

- Google Play Console: https://play.google.com/console
- AdMob Console: https://apps.admob.com
- Privacy Policy Generator: https://app-privacy-policy-generator.firebaseapp.com
- Android Icon Generator: https://romannurik.github.io/AndroidAssetStudio

## ⚠️ Critical Items

**Must complete before submission:**
1. Upload key and signing configuration
2. Privacy Policy URL
3. Real AdMob App ID
4. App icon (512x512)
5. Minimum 2 screenshots
6. Package name change from com.example.*
