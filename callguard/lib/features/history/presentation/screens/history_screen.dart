import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:callguard/core/theme/app_theme.dart';
import 'package:callguard/core/widgets/app_bottom_nav.dart';
import 'package:callguard/core/widgets/banner_ad_widget.dart';
import 'package:callguard/l10n/app_localizations.dart';

class HistoryScreen extends HookConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context, isDark, t),
            Expanded(child: _buildBody(context, isDark, t)),
            const BannerAdWidget(),
          ],
        ),
      ),
      bottomNavigationBar: const AppBottomNav(currentLocation: '/history'),
    );
  }

  Widget _buildHeader(BuildContext context, bool isDark, AppLocalizations t) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1565C0), Color(0xFF0D47A1)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Colors.white.withAlpha(30),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.history_rounded,
                color: Colors.white,
                size: 22,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              t.history_title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
            const Spacer(),
            Container(
              decoration: BoxDecoration(
                color: Colors.white.withAlpha(25),
                borderRadius: BorderRadius.circular(14),
              ),
              child: IconButton(
                icon: const Icon(Icons.delete_outline_rounded, color: Colors.white),
                onPressed: () {},
                  tooltip: t.history_clear_all,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, bool isDark, AppLocalizations t) {
    final historyItems = _demoHistory(t);
    if (historyItems.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: isDark
                    ? Colors.white.withAlpha(10)
                    : Colors.black.withAlpha(8),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.history_rounded,
                size: 48,
                color: isDark
                    ? Colors.white.withAlpha(60)
                    : Colors.black.withAlpha(40),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              t.history_empty_title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              t.history_empty_desc,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: isDark
                    ? Colors.white.withAlpha(120)
                    : Colors.black.withAlpha(80),
              ),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      itemCount: historyItems.length,
      separatorBuilder: (_, __) => const SizedBox(height: 6),
      itemBuilder: (context, index) {
        return _buildHistoryItem(context, historyItems[index], isDark);
      },
    );
  }

  Widget _buildHistoryItem(
    BuildContext context,
    _HistoryEntry entry,
    bool isDark,
  ) {
    final color = entry.isSpam ? AppTheme.dangerRed : AppTheme.accentGreen;

    return GlassContainer(
      padding: const EdgeInsetsDirectional.fromSTEB(4, 4, 16, 4),
      borderRadius: BorderRadius.circular(16),
      boxShadow: null,
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              gradient: LinearGradient(
                colors: [color.withAlpha(30), color.withAlpha(10)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Icon(
              entry.isSpam ? Icons.warning_rounded : Icons.check_circle_rounded,
              color: color,
              size: 22,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Directionality(
                  textDirection: TextDirection.ltr,
                  child: Text(
                    entry.phoneNumber,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Text(
                      entry.type,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: color,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      entry.time,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: isDark
                            ? Colors.white.withAlpha(100)
                            : Colors.black.withAlpha(80),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (entry.reports > 0)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: AppTheme.dangerRed.withAlpha(20),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '${entry.reports}',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppTheme.dangerRed,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
        ],
      ),
    );
  }

  List<_HistoryEntry> _demoHistory(AppLocalizations t) {
    return [
      _HistoryEntry('+966 55 123 4567', t.history_fraud, '5 min ago', isSpam: true, reports: 42),
      _HistoryEntry('+966 50 111 2233', t.history_safe, '1 hour ago', isSpam: false),
      _HistoryEntry('+966 59 998 8776', t.history_suspicious, '3 hours ago', isSpam: true, reports: 12),
      _HistoryEntry('+966 55 555 4443', t.history_shipping, '1 day ago', isSpam: false),
      _HistoryEntry('+966 50 777 6655', t.history_fraud, '2 days ago', isSpam: true, reports: 87),
    ];
  }
}

class _HistoryEntry {
  final String phoneNumber;
  final String type;
  final String time;
  final bool isSpam;
  final int reports;

  const _HistoryEntry(
    this.phoneNumber,
    this.type,
    this.time, {
    this.isSpam = false,
    this.reports = 0,
  });
}
