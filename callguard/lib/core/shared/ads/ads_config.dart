import 'dart:io';
import 'package:flutter/foundation.dart';

class AdsConfig {
  static String get gameId {
    if (kIsWeb) return '';
    if (Platform.isAndroid) return '800084631';
    if (Platform.isIOS) return '800084631';
    return '';
  }

  static String get bannerPlacementId => 'Banner_Android';
  static String get interstitialPlacementId => 'Interstitial_Android';
  static String get rewardedPlacementId => 'Rewarded_Android';

  static bool get isSupported =>
      !kIsWeb && (Platform.isAndroid || Platform.isIOS);
}
