import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:callguard/l10n/app_localizations.dart';
import 'package:callguard/core/shared/utils/extensions.dart';
import 'package:callguard/features/admin/domain/entities/admin_stats_entity.dart';
import 'package:callguard/features/admin/presentation/providers/admin_provider.dart';
import 'package:callguard/features/admin/presentation/widgets/stats_card.dart';
import 'package:callguard/features/admin/presentation/widgets/admin_drawer.dart';

class AdminDashboardScreen extends ConsumerStatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  ConsumerState<AdminDashboardScreen> createState() =>
      _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends ConsumerState<AdminDashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(adminProvider.notifier).loadStats();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(adminProvider);
    final stats = state.statsState;
    final isWide = context.screenWidth > 900;

    if (isWide) {
      return Row(
        children: [
          const _AdminSidebar(),
          Expanded(
            child: _buildContent(context, stats, isWide),
          ),
        ],
      );
    }

    return Scaffold(
      drawer: const AdminDrawer(currentRoute: '/admin'),
      body: SafeArea(
        child: _buildContent(context, stats, isWide),
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    AdminStatsState stats,
    bool isWide,
  ) {
    final isDark = context.isDarkMode;

    return Scaffold(
      appBar: isWide
          ? null
          : AppBar(
              title: Text(AppLocalizations.of(context)!.admin_dashboard),
              leading: Builder(
                builder: (ctx) => IconButton(
                  icon: const Icon(Icons.menu),
                  onPressed: () => Scaffold.of(ctx).openDrawer(),
                ),
              ),
            ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isWide)
            Container(
              padding: const EdgeInsets.fromLTRB(32, 24, 32, 8),
              child: Text(
                AppLocalizations.of(context)!.admin_stats,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            )
          else
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
              child: Text(
                AppLocalizations.of(context)!.admin_stats,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
            ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                await ref.read(adminProvider.notifier).loadStats();
              },
              child: stats.status == AdminStatus.loading
                  ? const Center(child: CircularProgressIndicator())
                  : stats.status == AdminStatus.error
                      ? _buildError(context, stats.error!)
                      : stats.stats != null
                          ? _buildStatsGrid(context, stats.stats!, isWide)
                          : const SizedBox.shrink(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildError(BuildContext context, String error) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 48, color: context.colorScheme.error),
          const SizedBox(height: 16),
          Text(error, textAlign: TextAlign.center),
          const SizedBox(height: 16),
          FilledButton.tonal(
            onPressed: () => ref.read(adminProvider.notifier).loadStats(),
            child: Text(AppLocalizations.of(context)!.admin_retry),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsGrid(
    BuildContext context,
    AdminStatsEntity statsEntity,
    bool isWide,
  ) {
    return Padding(
      padding: EdgeInsets.all(isWide ? 32 : 20),
      child: GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: isWide ? 1.6 : 1.3,
        children: [
          StatsCard(
            label: AppLocalizations.of(context)!.admin_total_users,
            value: statsEntity.totalUsers,
            icon: Icons.people,
            color: const Color(0xFF1565C0),
          ),
          StatsCard(
            label: AppLocalizations.of(context)!.admin_fraud_numbers,
            value: statsEntity.totalSpamNumbers,
            icon: Icons.block,
            color: const Color(0xFFD32F2F),
          ),
          StatsCard(
            label: AppLocalizations.of(context)!.admin_total_reports,
            value: statsEntity.totalReports,
            icon: Icons.report,
            color: Colors.orange,
          ),
          StatsCard(
            label: AppLocalizations.of(context)!.admin_active_today,
            value: statsEntity.activeUsersToday,
            icon: Icons.trending_up,
            color: const Color(0xFF00C853),
          ),
        ],
      ),
    );
  }
}

class _AdminSidebar extends StatelessWidget {
  const _AdminSidebar();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      color: const Color(0xFF0F172A),
      child: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1565C0).withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.shield,
                      color: Color(0xFF1565C0),
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'CallGuard',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            _navItem(
              icon: Icons.dashboard,
              label: AppLocalizations.of(context)!.admin_dashboard,
              isSelected: true,
            ),
            _navItem(icon: Icons.people, label: AppLocalizations.of(context)!.admin_users),
            _navItem(icon: Icons.report, label: AppLocalizations.of(context)!.admin_reports),
            _navItem(icon: Icons.phone, label: AppLocalizations.of(context)!.admin_phone_numbers),
            const Spacer(),
            const Divider(color: Colors.white12, height: 1),
            Padding(
              padding: const EdgeInsets.all(12),
              child: SizedBox(
                width: double.infinity,
                child: TextButton.icon(
                  onPressed: () => context.go('/'),
                  icon: const Icon(Icons.arrow_back, color: Colors.white54),
                  label: Text(
                    AppLocalizations.of(context)!.admin_back_to_app,
                    style: const TextStyle(color: Colors.white54, fontSize: 14),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Widget _navItem({
    required IconData icon,
    required String label,
    bool isSelected = false,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      decoration: BoxDecoration(
        color: isSelected
            ? const Color(0xFF1565C0).withValues(alpha: 0.15)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        dense: true,
        leading: Icon(
          icon,
          color: isSelected ? const Color(0xFF1565C0) : Colors.white54,
          size: 22,
        ),
        title: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.white54,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}
