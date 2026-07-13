import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';
import 'package:callguard/core/theme/app_theme.dart';
import 'package:callguard/core/di/providers.dart';
import 'package:callguard/core/widgets/app_bottom_nav.dart';
import 'package:callguard/core/widgets/banner_ad_widget.dart';
import 'package:callguard/core/widgets/home_content.dart';
import 'package:callguard/features/search/presentation/providers/search_provider.dart';
import 'package:callguard/features/search/presentation/widgets/search_bar_widget.dart';
import 'package:callguard/features/search/presentation/widgets/result_card.dart';
import 'package:callguard/l10n/app_localizations.dart';

class SearchScreen extends HookConsumerWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context)!;
    final searchState = ref.watch(searchProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context, ref, searchState, isDark, t),
            Expanded(
              child: _buildBody(context, ref, searchState, isDark, t),
            ),
            const BannerAdWidget(),
          ],
        ),
      ),
      bottomNavigationBar: const AppBottomNav(currentLocation: '/'),
    );
  }

  Widget _buildHeader(
    BuildContext context,
    WidgetRef ref,
    SearchState state,
    bool isDark,
    AppLocalizations t,
  ) {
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
      child: Stack(
        children: [
          // Decorative blobs
          Positioned(
            top: -40,
            left: -40,
            child: Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withAlpha(10),
              ),
            ),
          ),
          Positioned(
            bottom: 30,
            right: -30,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withAlpha(8),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: Colors.white.withAlpha(30),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.person_rounded,
                        color: Colors.white,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            t.search_title,
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                  color: Colors.white.withAlpha(200),
                                ),
                          ),
                          Text(
                            'Ø£Ø­Ù…Ø¯ Ù…Ø­Ù…ÙˆØ¯',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withAlpha(25),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: IconButton(
                        icon: const Icon(
                          Icons.notifications_outlined,
                          color: Colors.white,
                        ),
                        onPressed: () {},
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withAlpha(25),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: IconButton(
                        icon: Icon(
                          isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                          color: Colors.white,
                        ),
                        onPressed: () {
                          ref.read(isDarkModeProvider.notifier).update((state) => !state);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                SearchBarWidget(
                  onSearch: (query) {
                    if (query.isNotEmpty) {
                      ref.read(searchProvider.notifier).search(query);
                    }
                  },
                  isLoading: state.status == SearchStateStatus.loading,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    WidgetRef ref,
    SearchState state,
    bool isDark,
    AppLocalizations t,
  ) {
    switch (state.status) {
      case SearchStateStatus.initial:
        return _buildInitialState(context, ref, state, isDark, t);
      case SearchStateStatus.loading:
        return _buildShimmerLoading(context, isDark);
      case SearchStateStatus.loaded:
        return _buildResult(context, ref, state, isDark);
      case SearchStateStatus.notFound:
        return _buildNotFound(context, ref, state, isDark, t);
      case SearchStateStatus.error:
        return _buildError(context, ref, state, isDark, t);
      case SearchStateStatus.rateLimited:
        return _buildRateLimited(context, ref, state, isDark, t);
    }
  }

  Widget _buildInitialState(
    BuildContext context,
    WidgetRef ref,
    SearchState state,
    bool isDark,
    AppLocalizations t,
  ) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const HomeContent(),
          const SizedBox(height: 20),
          _buildCategories(context, isDark, t),
          if (state.recentSearches.isNotEmpty) ...[
            const SizedBox(height: 20),
            _buildSearchHistory(context, ref, state, isDark, t),
          ],
        ],
      ),
    );
  }

  Widget _buildShimmerLoading(BuildContext context, bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: List.generate(4, (index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Shimmer.fromColors(
              baseColor: isDark
                  ? Colors.white.withAlpha(15)
                  : Colors.black.withAlpha(10),
              highlightColor: isDark
                  ? Colors.white.withAlpha(40)
                  : Colors.black.withAlpha(25),
              child: Container(
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildCategories(BuildContext context, bool isDark, AppLocalizations t) {
    final categories = [
      (t.search_banking, Icons.account_balance_rounded, AppTheme.primaryBlue),
      (t.search_shipping, Icons.local_shipping_rounded, AppTheme.warningYellow),
      (t.search_potential_fraud, Icons.warning_rounded, AppTheme.dangerRed),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          t.search_categories_title,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 12),
        Center(
          child: Wrap(
            spacing: 8,
            alignment: WrapAlignment.center,
            children: categories.map((c) {
              final (label, icon, color) = c;
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: color.withAlpha(15),
                  borderRadius: BorderRadius.circular(100),
                  border: Border.all(color: color.withAlpha(50)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(icon, size: 16, color: color),
                    const SizedBox(width: 6),
                    Text(
                      label,
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: color,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchHistory(
    BuildContext context,
    WidgetRef ref,
    SearchState state,
    bool isDark,
    AppLocalizations t,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.history_rounded,
                size: 18,
                color: isDark
                    ? Colors.white.withAlpha(153)
                    : Colors.black.withAlpha(128),
              ),
              const SizedBox(width: 6),
              Text(
                t.search_history_title,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () => ref.read(searchProvider.notifier).clearHistory(),
                child: Text(
                  t.search_clear_all,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: AppTheme.dangerRed,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: state.recentSearches.length,
            itemBuilder: (context, index) {
              final phone = state.recentSearches[index];
              final isSpam = index % 3 == 0;
              return _buildHistoryItem(context, ref, phone, isSpam, isDark, t);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryItem(
    BuildContext context,
    WidgetRef ref,
    String phone,
    bool isSpam,
    bool isDark,
    AppLocalizations t,
  ) {
    final color = isSpam ? AppTheme.dangerRed : AppTheme.accentGreen;
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: GlassContainer(
        padding: const EdgeInsetsDirectional.fromSTEB(4, 4, 12, 4),
        borderRadius: BorderRadius.circular(16),
        onTap: () => ref.read(searchProvider.notifier).search(phone),
        boxShadow: null,
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withAlpha(20),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                isSpam ? Icons.warning_rounded : Icons.check_circle_rounded,
                size: 18,
                color: color,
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
                      phone,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    isSpam ? t.search_fraud_number : t.search_safe_number,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: color,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_left,
              color: isDark
                  ? Colors.white.withAlpha(100)
                  : Colors.black.withAlpha(80),
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResult(
    BuildContext context,
    WidgetRef ref,
    SearchState state,
    bool isDark,
  ) {
    final result = state.result!;
    return SingleChildScrollView(
      padding: const EdgeInsets.only(top: 16, bottom: 24),
      child: ResultCard(
        result: result,
        onTap: () => context.push('/caller/${result.phoneNumber}'),
      ),
    );
  }

  Widget _buildNotFound(
    BuildContext context,
    WidgetRef ref,
    SearchState state,
    bool isDark,
    AppLocalizations t,
  ) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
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
                Icons.person_search_rounded,
                size: 48,
                color: isDark
                    ? Colors.white.withAlpha(100)
                    : Colors.black.withAlpha(80),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              t.search_not_found_title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Directionality(
              textDirection: TextDirection.ltr,
              child: Text(
                state.currentQuery,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppTheme.primaryBlue,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              t.search_not_found_desc,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: isDark
                    ? Colors.white.withAlpha(153)
                    : Colors.black.withAlpha(128),
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.tonalIcon(
              onPressed: () => context.push('/report/${state.currentQuery}'),
              icon: const Icon(Icons.flag_outlined),
              label: Text(t.search_report),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildError(
    BuildContext context,
    WidgetRef ref,
    SearchState state,
    bool isDark,
    AppLocalizations t,
  ) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppTheme.dangerRed.withAlpha(15),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.error_outline_rounded,
                size: 48,
                color: AppTheme.dangerRed,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              state.errorMessage ?? t.search_error,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: isDark
                    ? Colors.white.withAlpha(153)
                    : Colors.black.withAlpha(128),
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.tonalIcon(
              onPressed: () {
                ref.read(searchProvider.notifier).search(state.currentQuery);
              },
              icon: const Icon(Icons.refresh_rounded),
              label: Text(t.search_retry),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRateLimited(
    BuildContext context,
    WidgetRef ref,
    SearchState state,
    bool isDark,
    AppLocalizations t,
  ) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppTheme.warningYellow.withAlpha(15),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.timer_off_rounded,
                size: 48,
                color: AppTheme.warningYellow,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              t.search_rate_limited,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              t.search_rate_limited_desc,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: isDark
                    ? Colors.white.withAlpha(153)
                    : Colors.black.withAlpha(128),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
