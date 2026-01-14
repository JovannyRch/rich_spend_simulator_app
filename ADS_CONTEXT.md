# Ads Context — Flutter Apps

## 1. Purpose
This document defines how advertisements must be implemented in Flutter apps.

Primary goals:
- Monetize without harming user experience
- Keep app lightweight and performant
- Centralize ad logic
- Allow easy removal or disabling of ads
- Support a future premium (no-ads) version

This context applies to **all Flutter projects**.

---

## 2. Ad Provider
- Use **Google AdMob** via the official Flutter plugin:
  - `google_mobile_ads`
- Do NOT use alternative ad SDKs unless explicitly requested.

---

## 3. Supported Ad Types (in order of priority)
### 1. Banner Ads
- Adaptive banner size
- Placed at the bottom of the screen
- Must not interfere with main interactions
- Loaded lazily

### 2. Interstitial Ads
- Shown only at natural breaks
- Must respect cooldown between displays
- Never block core actions

### 3. Rewarded Ads (Optional)
- User-initiated only
- Used to unlock optional features or content
- Never mandatory

---

## 4. Forbidden Ad Practices
- No ads on app startup
- No ads on critical user actions
- No auto-playing video ads
- No aggressive frequency
- No ads tied to errors or failures

---

## 5. Architecture Rules
Ads must be **fully isolated** from business logic and UI.

Recommended structure:
```text
core/
 └── ads/
     ├── ad_service.dart
     ├── ad_config.dart
     ├── banner_ad_widget.dart
     ├── interstitial_ad_controller.dart
     └── rewarded_ad_controller.dart (optional)
