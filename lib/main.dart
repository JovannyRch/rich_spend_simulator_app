import 'package:flutter/material.dart';
import 'app.dart';
import 'core/ads/ad_service_factory.dart';
import 'core/ads/ad_config.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize AdMob with production IDs
  final adService = AdServiceFactory.create(AdConfig.production);
  await adService.initialize();
  
  runApp(const MyApp());
}
