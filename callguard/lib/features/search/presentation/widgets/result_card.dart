import 'package:flutter/material.dart';
import 'package:callguard/core/theme/app_theme.dart';
import 'package:callguard/features/search/domain/entities/search_result_entity.dart';
import 'package:callguard/l10n/app_localizations.dart';

class ResultCard extends StatelessWidget {
  final SearchResultEntity result;
  final VoidCallback? onTap;

  const ResultCard({
    super.key,
    required this.result,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final spamScore = result.spamInfo?.spamScore ?? 0;
    final spamLabel = spamScore > 60
        ? t.result_fraud
        : spamScore > 30
            ? t.result_suspicious
            : t.result_safe;
    final spamColor = spamScore > 60
        ? AppTheme.dangerRed
        : spamScore > 30
            ? AppTheme.warningYellow
            : AppTheme.accentGreen;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: GlassContainer(
        padding: const EdgeInsetsDirectional.fromSTEB(4, 4, 16, 4),
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  colors: [
                    spamColor.withAlpha(30),
                    spamColor.withAlpha(10),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Center(
                child: Icon(
                  result.businessCategory == 'bank'
                      ? Icons.account_balance_rounded
                      : result.businessCategory == 'courier'
                          ? Icons.local_shipping_rounded
                          : Icons.person_rounded,
                  color: spamColor,
                  size: 24,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (result.businessName != null) ...[
                    Text(
                      result.businessName!,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                  ],
                  Directionality(
                    textDirection: TextDirection.ltr,
                    child: Text(
                      result.phoneNumber,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: isDark
                            ? Colors.white.withAlpha(200)
                            : Colors.black.withAlpha(180),
                      ),
                    ),
                  ),
                  if (result.businessCategory != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      result.businessCategory!,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: isDark
                            ? Colors.white.withAlpha(120)
                            : Colors.black.withAlpha(100),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: spamColor.withAlpha(20),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    spamLabel,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: spamColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: 60,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: spamScore / 100,
                      backgroundColor: isDark
                          ? Colors.white.withAlpha(10)
                          : Colors.black.withAlpha(10),
                      valueColor: AlwaysStoppedAnimation(spamColor),
                      minHeight: 4,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
