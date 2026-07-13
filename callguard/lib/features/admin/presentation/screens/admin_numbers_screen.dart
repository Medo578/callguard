import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:callguard/l10n/app_localizations.dart';
import 'package:callguard/core/shared/utils/extensions.dart';
import 'package:callguard/features/admin/presentation/providers/admin_provider.dart';
import 'package:callguard/features/admin/presentation/widgets/admin_drawer.dart';

class AdminNumbersScreen extends ConsumerStatefulWidget {
  const AdminNumbersScreen({super.key});

  @override
  ConsumerState<AdminNumbersScreen> createState() => _AdminNumbersScreenState();
}

class _AdminNumbersScreenState extends ConsumerState<AdminNumbersScreen> {
  final _searchController = TextEditingController();
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(adminProvider.notifier).loadReportedNumbers(refresh: true);
    });
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
      ref.read(adminProvider.notifier).loadReportedNumbers();
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final state = ref.watch(adminProvider);
    final numbersState = state.numbersState;

    return Scaffold(
      appBar: AppBar(
        title: Text(t.admin_phone_numbers),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => ref.read(adminProvider.notifier).loadReportedNumbers(refresh: true),
          ),
        ],
      ),
      drawer: const AdminDrawer(currentRoute: '/admin/numbers'),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: t.admin_search_phone,
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {});
                          ref.read(adminProvider.notifier).loadReportedNumbers(refresh: true);
                        },
                      )
                    : null,
              ),
              onChanged: (v) => setState(() {}),
              onSubmitted: (v) {
                if (v.isNotEmpty) {
                  ref.read(adminProvider.notifier).loadReportedNumbers(
                    refresh: true,
                  );
                }
              },
            ),
          ),
          Expanded(
            child: _buildNumbersList(context, numbersState, t),
          ),
        ],
      ),
    );
  }

  Widget _buildNumbersList(BuildContext context, numbersState, AppLocalizations t) {
    switch (numbersState.status) {
      case AdminStatus.initial:
      case AdminStatus.loading:
        return const Center(child: CircularProgressIndicator());
      case AdminStatus.error:
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 48, color: context.colorScheme.error),
              const SizedBox(height: 16),
              Text(numbersState.error ?? t.error_unknown),
              const SizedBox(height: 16),
              FilledButton.tonal(
                onPressed: () => ref.read(adminProvider.notifier).loadReportedNumbers(refresh: true),
                child: Text(t.admin_retry),
              ),
            ],
          ),
        );
      case AdminStatus.loaded:
        if (numbersState.numbers.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.phone_disabled_outlined, size: 64, color: context.colorScheme.onSurfaceVariant.withValues(alpha: 0.5)),
                const SizedBox(height: 16),
                Text(t.admin_no_numbers, style: context.textTheme.bodyLarge),
              ],
            ),
          );
        }
        return RefreshIndicator(
          onRefresh: () async {
            await ref.read(adminProvider.notifier).loadReportedNumbers(refresh: true);
          },
          child: ListView.builder(
            controller: _scrollController,
            padding: const EdgeInsets.all(16),
            itemCount: numbersState.numbers.length + (numbersState.hasMore ? 1 : 0),
            itemBuilder: (context, index) {
              if (index >= numbersState.numbers.length) {
                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(child: CircularProgressIndicator()),
                );
              }
              final number = numbersState.numbers[index];
              return _buildNumberCard(context, number);
            },
          ),
        );
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildNumberCard(BuildContext context, number) {
    final t = AppLocalizations.of(context)!;
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          number.displayName,
                          style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      if (number.isVerified)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.green.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(t.admin_verified, style: TextStyle(fontSize: 11, color: Colors.green.shade700)),
                        ),
                      if (number.isBlocked)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.red.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(t.admin_block, style: TextStyle(fontSize: 11, color: Colors.red.shade700)),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(number.phoneNumber, style: context.textTheme.bodyMedium),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      _reputationBadge(context, t.reputation_spam_score, number.spamScore, Colors.red),
                      const SizedBox(width: 8),
                      _reputationBadge(context, t.reputation_confidence, number.confidenceScore, Colors.blue),
                      const SizedBox(width: 8),
                      Text(
                        '${number.reportsCount} ${t.result_reports}',
                        style: context.textTheme.labelSmall?.copyWith(
                          color: context.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            PopupMenuButton<String>(
              onSelected: (value) async {
                switch (value) {
                  case 'verify':
                    await ref.read(adminProvider.notifier).verifyNumber(number.phoneNumber);
                    if (mounted) context.showSnackBar(t.admin_number_verified);
                  case 'block':
                    await ref.read(adminProvider.notifier).blockNumber(number.phoneNumber);
                    if (mounted) context.showSnackBar(t.admin_number_blocked);
                  case 'unblock':
                    await ref.read(adminProvider.notifier).unblockNumber(number.phoneNumber);
                    if (mounted) context.showSnackBar(t.admin_number_unblocked);
                }
              },
              itemBuilder: (_) => [
                if (!number.isVerified)
                  PopupMenuItem(value: 'verify', child: ListTile(
                    leading: const Icon(Icons.verified),
                    title: Text(t.admin_verify),
                  )),
                if (!number.isBlocked)
                  PopupMenuItem(value: 'block', child: ListTile(
                    leading: const Icon(Icons.block),
                    title: Text(t.admin_block),
                  )),
                if (number.isBlocked)
                  PopupMenuItem(value: 'unblock', child: ListTile(
                    leading: const Icon(Icons.check_circle_outline),
                    title: Text(t.admin_unblock),
                  )),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _reputationBadge(BuildContext context, String label, int score, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        '$label: $score',
        style: TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.w500),
      ),
    );
  }
}
