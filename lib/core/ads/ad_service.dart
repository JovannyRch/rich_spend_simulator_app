/// Abstract interface for ad service functionality
/// Future: Implement with AdMob, Unity Ads, or other ad providers
abstract class AdService {
  /// Whether ads are enabled in the app
  bool get adsEnabled;

  /// Initialize the ad service
  /// Returns true if initialization was successful
  Future<bool> initialize();

  /// Load a banner ad
  /// Returns true if load was successful
  Future<bool> loadBannerAd();

  /// Show a banner ad
  void showBannerAd();

  /// Hide a banner ad
  void hideBannerAd();

  /// Dispose banner ad
  void disposeBannerAd();

  /// Load an interstitial ad
  /// Returns true if load was successful
  Future<bool> loadInterstitialAd();

  /// Show an interstitial ad
  /// Returns true if ad was shown
  Future<bool> showInterstitialAd();

  /// Load a rewarded ad
  /// Returns true if load was successful
  Future<bool> loadRewardedAd();

  /// Show a rewarded ad
  /// Returns true if ad was shown and reward should be granted
  Future<bool> showRewardedAd();

  /// Dispose the ad service
  void dispose();
}
