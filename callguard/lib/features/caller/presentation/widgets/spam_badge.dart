import 'package:flutter/material.dart';
import 'package:callguard/l10n/app_localizations.dart';

enum BadgeSize { small, medium, large }

class SpamBadge extends StatelessWidget {
  final int spamScore;
  final BadgeSize size;
  final AppLocalizations t;

  const SpamBadge({
    super.key,
    required this.spamScore,
    this.size = BadgeSize.medium,
    required this.t,
  });

  Color get _color {
    if (spamScore >= 61) return const Color(0xFFD32F2F);
    if (spamScore >= 31) return const Color(0xFFFBC02D);
    return const Color(0xFF00C853);
  }

  IconData get _icon {
    if (spamScore >= 61) return Icons.warning_rounded;
    if (spamScore >= 31) return Icons.info_outline_rounded;
    return Icons.check_circle_outline_rounded;
  }

  String get _label {
    if (spamScore >= 61) return t.result_spam;
    if (spamScore >= 31) return t.result_suspicious;
    return t.result_safe;
  }

  @override
  Widget build(BuildContext context) {
    final double hPadding, vPadding, iconSize, fontSize;
    switch (size) {
      case BadgeSize.small:
        hPadding = 6;
        vPadding = 2;
        iconSize = 10;
        fontSize = 10;
      case BadgeSize.medium:
        hPadding = 10;
        vPadding = 4;
        iconSize = 14;
        fontSize = 12;
      case BadgeSize.large:
        hPadding = 14;
        vPadding = 6;
        iconSize = 16;
        fontSize = 14;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: hPadding, vertical: vPadding),
      decoration: BoxDecoration(
        color: _color.withAlpha(30),
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: _color.withAlpha(80), width: 1),
      ),
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(_icon, size: iconSize, color: _color),
            const SizedBox(width: 4),
            Text(
              _label,
              style: TextStyle(
                color: _color,
                fontSize: fontSize,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
