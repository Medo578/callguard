import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:unity_ads_plugin/unity_ads_plugin.dart';
import 'package:callguard/core/shared/ads/ads_config.dart';
import 'package:callguard/core/shared/ads/ads_provider.dart';

class BannerAdWidget extends ConsumerWidget {
  const BannerAdWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final supported = ref.watch(adsSupportedProvider);
    if (!supported) return const SizedBox.shrink();

    return Container(
      constraints: const BoxConstraints(maxHeight: 60),
      child: UnityBannerAd(
        placementId: AdsConfig.bannerPlacementId,
        onLoad: (_) {},
        onClick: (_) {},
        onFailed: (_, __, ___) {},
      ),
    );
  }
}
