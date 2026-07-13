import 'package:flutter/material.dart';
import 'package:callguard/l10n/app_localizations.dart';
import 'package:callguard/features/caller/domain/entities/caller_info_entity.dart';
import 'package:callguard/features/caller/presentation/widgets/spam_badge.dart';

class CallerInfoHeader extends StatelessWidget {
  final CallerInfoEntity info;
  final double avatarRadius;
  final AppLocalizations t;

  const CallerInfoHeader({
    super.key,
    required this.info,
    this.avatarRadius = 48,
    required this.t,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isSpam = info.spamScore >= 61;
    final accentColor = isSpam
        ? const Color(0xFFD32F2F)
        : info.spamScore >= 31
            ? const Color(0xFFFBC02D)
            : const Color(0xFF00C853);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          children: [
            CircleAvatar(
              radius: avatarRadius,
              backgroundColor: accentColor.withAlpha(25),
              backgroundImage: info.photoUrl != null
                  ? NetworkImage(info.photoUrl!)
                  : null,
              child: info.photoUrl == null
                  ? Icon(
                      isSpam ? Icons.phishing : Icons.verified,
                      size: avatarRadius * 0.7,
                      color: accentColor,
                    )
                  : null,
            ),
            if (info.isVerified)
              Positioned(
                bottom: 2,
                right: 2,
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF1565C0),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: theme.colorScheme.surface,
                      width: 2,
                    ),
                  ),
                  padding: const EdgeInsets.all(3),
                  child: Icon(
                    Icons.verified_rounded,
                    size: avatarRadius * 0.35,
                    color: Colors.white,
                  ),
                ),
              ),
          ],
        ),
        SizedBox(height: avatarRadius * 0.35),
        if (info.businessName != null) ...[
          Text(
            info.businessName!,
            style: theme.textTheme.titleMedium?.copyWith(
              color: const Color(0xFF1565C0),
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
        ],
        Text(
          info.displayName ?? info.phoneNumber,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
        if (info.displayName != null && info.displayName != info.phoneNumber) ...[
          const SizedBox(height: 4),
          Text(
            info.phoneNumber,
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ],
        if (info.businessCategory != null) ...[
          const SizedBox(height: 8),
          Chip(
            label: Text(
              info.businessCategory!,
              style: theme.textTheme.labelSmall,
            ),
            visualDensity: VisualDensity.compact,
          ),
        ],
        const SizedBox(height: 12),
        SpamBadge(spamScore: info.spamScore, size: BadgeSize.medium, t: t),
      ],
    );
  }
}
