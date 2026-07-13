import 'package:flutter/material.dart';
import 'package:callguard/l10n/app_localizations.dart';
import 'package:callguard/core/shared/utils/extensions.dart';
import 'package:callguard/features/spam/domain/entities/reputation_entity.dart';

class ReputationCard extends StatelessWidget {
  final ReputationEntity reputation;
  final AppLocalizations t;

  const ReputationCard({
    super.key,
    required this.reputation,
    required this.t,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Card(
      color: isDark ? colorScheme.surfaceContainerHighest : Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (reputation.displayName != null)
                        Text(
                          reputation.displayName!,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      const SizedBox(height: 2),
                      Directionality(
                        textDirection: TextDirection.ltr,
                        child: Text(
                          reputation.phoneNumber,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                _buildVerificationBadge(theme),
              ],
            ),
            const SizedBox(height: 16),
            _buildScoreBar(
              theme: theme,
              label: t.reputation_spam_score,
              score: reputation.spamScore,
              color: const Color(0xFFD32F2F),
            ),
            const SizedBox(height: 10),
            _buildScoreBar(
              theme: theme,
              label: t.reputation_confidence,
              score: reputation.confidenceScore,
              color: const Color(0xFF1565C0),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(
                  Icons.report,
                  size: 14,
                  color: colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: 4),
                Text(
                  '${reputation.reportsCount} ${t.result_reports}',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const Spacer(),
                Icon(
                  Icons.update_rounded,
                  size: 14,
                  color: colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: 4),
                Text(
                  reputation.lastUpdated.timeAgo,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVerificationBadge(ThemeData theme) {
    Color badgeColor;
    IconData badgeIcon;
    String label;

    switch (reputation.verificationLevel) {
      case 'trusted':
        badgeColor = const Color(0xFF00C853);
        badgeIcon = Icons.verified;
        label = t.reputation_trusted;
      case 'verified':
        badgeColor = const Color(0xFF1565C0);
        badgeIcon = Icons.verified;
        label = t.caller_verified;
      case 'basic':
        badgeColor = const Color(0xFFFBC02D);
        badgeIcon = Icons.shield_outlined;
        label = t.reputation_basic;
      default:
        badgeColor = theme.colorScheme.onSurfaceVariant;
        badgeIcon = Icons.help_outline_rounded;
        label = t.reputation_unknown;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: badgeColor.withAlpha(25),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: badgeColor.withAlpha(60)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(badgeIcon, size: 12, color: badgeColor),
          const SizedBox(width: 4),
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: badgeColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScoreBar({
    required ThemeData theme,
    required String label,
    required int score,
    required Color color,
  }) {
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            Text(
              '$score%',
              style: theme.textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: score / 100,
            minHeight: 8,
            color: color,
            backgroundColor: colorScheme.surfaceContainerHighest,
          ),
        ),
      ],
    );
  }
}
