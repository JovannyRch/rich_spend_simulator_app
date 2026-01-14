import 'ad_service.dart';
import 'ad_config.dart';

/// No-op implementation of AdService when ads are disabled
/// This allows the app to function without any ad SDK
class NoOpAdService implements AdService {
  final AdConfig _config;

  NoOpAdService(this._config);

  @override
  bool get adsEnabled => _config.enabled;

  @override
  Future<bool> initialize() async {
    return false;
  }

  @override
  Future<bool> loadBannerAd() async {
    return false;
  }

  @override
  void showBannerAd() {
    // No-op
  }

  @override
  void hideBannerAd() {
    // No-op
  }

  @override
  void disposeBannerAd() {
    // No-op
  }

  @override
  Future<bool> loadInterstitialAd() async {
    return false;
  }

  @override
  Future<bool> showInterstitialAd() async {
    return false;
  }

  @override
  Future<bool> loadRewardedAd() async {
    return false;
  }

  @override
  Future<bool> showRewardedAd() async {
    return false;
  }

  @override
  void dispose() {
    // No-op
  }
}
