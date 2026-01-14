import 'dart:io';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'ad_service.dart';
import 'ad_config.dart';

/// AdMob implementation of AdService
class AdMobService implements AdService {
  final AdConfig _config;
  BannerAd? _bannerAd;
  InterstitialAd? _interstitialAd;
  RewardedAd? _rewardedAd;
  bool _isInitialized = false;

  AdMobService(this._config);

  @override
  bool get adsEnabled => _config.enabled && _isInitialized;

  @override
  Future<bool> initialize() async {
    if (!_config.enabled) {
      return false;
    }

    try {
      await MobileAds.instance.initialize();
      _isInitialized = true;
      return true;
    } catch (e) {
      _isInitialized = false;
      return false;
    }
  }

  String _getBannerAdUnitId() {
    if (_config.testMode) {
      return Platform.isAndroid
          ? 'ca-app-pub-3940256099942544/6300978111'
          : 'ca-app-pub-3940256099942544/2934735716';
    }
    if (Platform.isAndroid) {
      return _config.androidBannerAdUnitId ?? 'ca-app-pub-3940256099942544/6300978111';
    } else if (Platform.isIOS) {
      return _config.iosBannerAdUnitId ?? 'ca-app-pub-3940256099942544/2934735716';
    }
    return Platform.isAndroid
        ? 'ca-app-pub-3940256099942544/6300978111'
        : 'ca-app-pub-3940256099942544/2934735716';
  }

  String _getRewardedAdUnitId() {
    if (_config.testMode) {
      return Platform.isAndroid
          ? 'ca-app-pub-3940256099942544/5224354917'
          : 'ca-app-pub-3940256099942544/1712485313';
    }
    if (Platform.isAndroid) {
      return _config.androidRewardedAdUnitId ?? 'ca-app-pub-3940256099942544/5224354917';
    } else if (Platform.isIOS) {
      return _config.iosRewardedAdUnitId ?? 'ca-app-pub-3940256099942544/1712485313';
    }
    return Platform.isAndroid
        ? 'ca-app-pub-3940256099942544/5224354917'
        : 'ca-app-pub-3940256099942544/1712485313';
  }

  @override
  Future<bool> loadBannerAd() async {
    if (!adsEnabled) return false;

    try {
      _bannerAd = BannerAd(
        adUnitId: _getBannerAdUnitId(),
        size: AdSize.banner,
        request: const AdRequest(),
        listener: BannerAdListener(
          onAdLoaded: (ad) {},
          onAdFailedToLoad: (ad, error) {
            ad.dispose();
          },
        ),
      );

      await _bannerAd!.load();
      return true;
    } catch (e) {
      return false;
    }
  }

  @override
  void showBannerAd() {
    // Banner ads are shown via BannerAdWidget in UI
    // This method is a placeholder for consistency
  }

  @override
  void hideBannerAd() {
    // Banner ads are hidden by removing BannerAdWidget from UI
  }

  @override
  void disposeBannerAd() {
    _bannerAd?.dispose();
    _bannerAd = null;
  }

  @override
  Future<bool> loadInterstitialAd() async {
    if (!adsEnabled) return false;

    try {
      await InterstitialAd.load(
        adUnitId: Platform.isAndroid
            ? 'ca-app-pub-3940256099942544/1033173712'
            : 'ca-app-pub-3940256099942544/4411468910',
        request: const AdRequest(),
        adLoadCallback: InterstitialAdLoadCallback(
          onAdLoaded: (ad) {
            _interstitialAd = ad;
          },
          onAdFailedToLoad: (error) {
            _interstitialAd = null;
          },
        ),
      );
      return _interstitialAd != null;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<bool> showInterstitialAd() async {
    if (_interstitialAd == null) return false;

    try {
      _interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
        onAdDismissedFullScreenContent: (ad) {
          ad.dispose();
          _interstitialAd = null;
        },
        onAdFailedToShowFullScreenContent: (ad, error) {
          ad.dispose();
          _interstitialAd = null;
        },
      );

      await _interstitialAd!.show();
      return true;
    } catch (e) {
      _interstitialAd?.dispose();
      _interstitialAd = null;
      return false;
    }
  }

  @override
  Future<bool> loadRewardedAd() async {
    if (!adsEnabled) return false;

    try {
      await RewardedAd.load(
        adUnitId: _getRewardedAdUnitId(),
        request: const AdRequest(),
        rewardedAdLoadCallback: RewardedAdLoadCallback(
          onAdLoaded: (ad) {
            _rewardedAd = ad;
          },
          onAdFailedToLoad: (error) {
            _rewardedAd = null;
          },
        ),
      );
      return _rewardedAd != null;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<bool> showRewardedAd() async {
    if (_rewardedAd == null) return false;

    bool rewardGranted = false;

    try {
      _rewardedAd!.fullScreenContentCallback = FullScreenContentCallback(
        onAdDismissedFullScreenContent: (ad) {
          ad.dispose();
          _rewardedAd = null;
        },
        onAdFailedToShowFullScreenContent: (ad, error) {
          ad.dispose();
          _rewardedAd = null;
        },
      );

      await _rewardedAd!.show(
        onUserEarnedReward: (ad, reward) {
          rewardGranted = true;
        },
      );

      return rewardGranted;
    } catch (e) {
      _rewardedAd?.dispose();
      _rewardedAd = null;
      return false;
    }
  }

  @override
  void dispose() {
    disposeBannerAd();
    _interstitialAd?.dispose();
    _rewardedAd?.dispose();
  }
}
