import 'ad_service.dart';

/// Configuration for ad service
class AdConfig {
  final bool enabled;
  final String? androidBannerAdUnitId;
  final String? androidRewardedAdUnitId;
  final String? iosBannerAdUnitId;
  final String? iosRewardedAdUnitId;
  final bool testMode;

  const AdConfig({
    this.enabled = false,
    this.androidBannerAdUnitId,
    this.androidRewardedAdUnitId,
    this.iosBannerAdUnitId,
    this.iosRewardedAdUnitId,
    this.testMode = true,
  });

  /// Default configuration with ads disabled
  static const disabled = AdConfig(enabled: false);

  /// Development configuration with test ads
  static const development = AdConfig(
    enabled: true,
    testMode: true,
  );

  /// Production configuration with real ad unit IDs
  static const production = AdConfig(
    enabled: true,
    testMode: false,
    androidBannerAdUnitId: 'ca-app-pub-4665787383933447/3418167451',
    androidRewardedAdUnitId: 'ca-app-pub-4665787383933447/4461793996',
    // Add iOS IDs when ready
    // iosBannerAdUnitId: 'ca-app-pub-XXXXXXXX/YYYYYY',
    // iosRewardedAdUnitId: 'ca-app-pub-XXXXXXXX/ZZZZZZ',
  );
}
