import 'ad_service.dart';
import 'ad_config.dart';
import 'no_op_ad_service.dart';
import 'admob_service.dart';

/// Factory for creating AdService instances
class AdServiceFactory {
  /// Create an AdService based on configuration
  /// 
  /// When ads are disabled, returns NoOpAdService
  /// When ads are enabled, returns AdMobService
  static AdService create(AdConfig config) {
    if (!config.enabled) {
      return NoOpAdService(config);
    }

    // Return AdMob implementation when ads are enabled
    return AdMobService(config);
  }

  /// Create AdService with default disabled configuration
  static AdService createDisabled() {
    return NoOpAdService(AdConfig.disabled);
  }

  /// Create AdService with development configuration
  static AdService createDevelopment() {
    return create(AdConfig.development);
  }
}
