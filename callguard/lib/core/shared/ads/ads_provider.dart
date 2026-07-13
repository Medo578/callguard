import 'package:flutter/foundation.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'ads_config.dart';
import 'ads_service.dart';

final adsInitializedProvider = FutureProvider<bool>((ref) async {
  await AdsService.initialize(testMode: !kReleaseMode);
  return AdsService.isInitialized;
});

final adsSupportedProvider = Provider<bool>((ref) => AdsConfig.isSupported);
