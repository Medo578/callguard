import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:callguard/core/theme/app_theme.dart';

class LoadingWidget extends StatelessWidget {
  final String? message;
  final double size;

  const LoadingWidget({
    super.key,
    this.message,
    this.size = 48,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Shimmer.fromColors(
            baseColor: isDark
                ? Colors.white.withAlpha(40)
                : Colors.black.withAlpha(20),
            highlightColor: isDark
                ? Colors.white.withAlpha(80)
                : AppTheme.primaryBlue.withAlpha(60),
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.shield_outlined,
                size: size * 0.5,
                color: Colors.white.withAlpha(100),
              ),
            ),
          ),
          if (message != null) ...[
            const SizedBox(height: 16),
            Shimmer.fromColors(
              baseColor: isDark
                  ? Colors.white.withAlpha(40)
                  : Colors.black.withAlpha(20),
              highlightColor: isDark
                  ? Colors.white.withAlpha(80)
                  : AppTheme.primaryBlue.withAlpha(60),
              child: Container(
                height: 14,
                width: 160,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Shimmer.fromColors(
              baseColor: isDark
                  ? Colors.white.withAlpha(30)
                  : Colors.black.withAlpha(15),
              highlightColor: isDark
                  ? Colors.white.withAlpha(60)
                  : Colors.black.withAlpha(40),
              child: Container(
                height: 10,
                width: 120,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
