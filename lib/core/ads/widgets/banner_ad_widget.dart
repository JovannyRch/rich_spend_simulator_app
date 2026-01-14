import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'dart:io';
import 'package:rich_spend_simulator/core/ads/ad_service.dart';
import 'package:rich_spend_simulator/core/ads/ad_config.dart';


class BannerAdWidget extends StatefulWidget {
  final AdService adService;
  final AdConfig config;
  final AdSize? adSize;

  const BannerAdWidget({
    super.key,
    required this.adService,
    required this.config,
    this.adSize,
  });

  @override
  State<BannerAdWidget> createState() => _BannerAdWidgetState();
}

class _BannerAdWidgetState extends State<BannerAdWidget> {
  BannerAd? _bannerAd;
  bool _isLoaded = false;
  bool _hasFailed = false;

  @override
  void initState() {
    super.initState();
    _loadAd();
  }

  Future<void> _loadAd() async {
    // Don't load if ads are disabled
    if (!widget.adService.adsEnabled) {
      return;
    }

    try {
      // Get adaptive banner size
      final size = widget.adSize ?? 
        await AdSize.getCurrentOrientationAnchoredAdaptiveBannerAdSize(
          MediaQuery.of(context).size.width.truncate(),
        );

      if (size == null) {
        setState(() => _hasFailed = true);
        return;
      }
  
      _bannerAd = BannerAd(
        adUnitId: _getBannerAdUnitId(),
        size: size,
        request: const AdRequest(),
        listener: BannerAdListener(
          onAdLoaded: (_) {
            if (mounted) {
              setState(() => _isLoaded = true);
            }
          },
          onAdFailedToLoad: (ad, error) {
            ad.dispose();
            if (mounted) {
              setState(() {
                _hasFailed = true;
                _bannerAd = null;
              });
            }
          },
        ),
      );

      await _bannerAd!.load();
    } catch (e) {
      if (mounted) {
        setState(() => _hasFailed = true);
      }
    }
  }

  String _getBannerAdUnitId() {
    // Test ad unit IDs from Google Mobile Ads
    var testAdUnitId = Platform.isAndroid
        ? 'ca-app-pub-3940256099942544/6300978111'
        : 'ca-app-pub-3940256099942544/2934735716';
    
    if (widget.config.testMode) {
      return testAdUnitId;
    }
    if (Platform.isAndroid) {
      return widget.config.androidBannerAdUnitId ?? testAdUnitId;
    } else if (Platform.isIOS) {
      return widget.config.iosBannerAdUnitId ?? testAdUnitId;
    }
    return testAdUnitId;
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Return empty widget if ads are disabled
    if (!widget.adService.adsEnabled) {
      return const SizedBox.shrink();
    }

    // Return empty widget if ad failed to load (silent failure)
    if (_hasFailed) {
      return const SizedBox.shrink();
    }

    // Return empty widget while loading (silent loading)
    if (!_isLoaded || _bannerAd == null) {
      return const SizedBox.shrink();
    }

    // Show the ad
    return Container(
      alignment: Alignment.center,
      width: _bannerAd!.size.width.toDouble(),
      height: _bannerAd!.size.height.toDouble(),
      child: AdWidget(ad: _bannerAd!),
    );
  }
}
