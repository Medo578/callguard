import 'dart:async';
import 'package:unity_ads_plugin/unity_ads_plugin.dart';
import 'ads_config.dart';

class AdsService {
  static bool _initialized = false;
  static bool _testMode = true;

  static bool get isInitialized => _initialized;

  static Future<void> initialize({bool testMode = true}) async {
    if (_initialized) return;
    if (!AdsConfig.isSupported) return;

    _testMode = testMode;

    final completer = Completer<void>();
    UnityAds.init(
      gameId: AdsConfig.gameId,
      testMode: testMode,
      onComplete: () {
        _initialized = true;
        completer.complete();
      },
      onFailed: (error, message) {
        _initialized = false;
        completer.complete();
      },
    );
    await completer.future;
  }

  static Future<void> loadInterstitial() async {
    if (!_initialized) return;
    final completer = Completer<void>();
    UnityAds.load(
      placementId: AdsConfig.interstitialPlacementId,
      onComplete: (_) => completer.complete(),
      onFailed: (_, __, ___) => completer.complete(),
    );
    await completer.future;
  }

  static Future<bool> showInterstitial() async {
    if (!_initialized) return false;
    final completer = Completer<bool>();
    UnityAds.showVideoAd(
      placementId: AdsConfig.interstitialPlacementId,
      onStart: (_) {},
      onComplete: (_) => completer.complete(true),
      onFailed: (_, __, ___) => completer.complete(false),
      onSkipped: (_) => completer.complete(false),
    );
    return completer.future;
  }

  static Future<bool> showRewarded() async {
    if (!_initialized) return false;
    final completer = Completer<bool>();
    UnityAds.showVideoAd(
      placementId: AdsConfig.rewardedPlacementId,
      onStart: (_) {},
      onComplete: (_) => completer.complete(true),
      onFailed: (_, __, ___) => completer.complete(false),
      onSkipped: (_) => completer.complete(false),
    );
    return completer.future;
  }

  static void setTestMode(bool testMode) {
    _testMode = testMode;
  }
}
