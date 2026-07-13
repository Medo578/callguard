import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:callguard/l10n/app_localizations.dart';
import 'package:callguard/core/shared/utils/extensions.dart';
import 'package:callguard/core/shared/constants/app_constants.dart';
import 'package:callguard/features/admin/presentation/providers/admin_provider.dart';
import 'package:callguard/features/admin/presentation/widgets/admin_drawer.dart';

class AdminReportsScreen extends ConsumerStatefulWidget {
  const AdminReportsScreen({super.key});

  @override
  ConsumerState<AdminReportsScreen> createState() => _AdminReportsScreenState();
}

class _AdminReportsScreenState extends ConsumerState<AdminReportsScreen> {
  final _scrollController = ScrollController();
  String _selectedCategory = '';
  String _selectedStatus = '';
  late final List<_FilterOption> _categories;
  late final List<_FilterOption> _statuses;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final t = AppLocalizations.of(context)!;
      _categories = [
        _FilterOption('', t.admin_filter_all),
        _FilterOption('Spam', t.admin_filter_spam),
        _FilterOption('Scam', t.admin_filter_scam),
        _FilterOption('Telemarketer', t.admin_filter_telemarketer),
        _FilterOption('Harassment', t.admin_filter_harassment),
        _FilterOption('Robocall', t.admin_filter_robocall),
        _FilterOption('Other', t.admin_filter_other),
      ];
      _statuses = [
        _FilterOption('', t.admin_filter_all),
        _FilterOption('Pending', t.admin_filter_pending),
        _FilterOption('Reviewed', t.admin_filter_reviewed),
        _FilterOption('Resolved', t.admin_filter_resolved),
      ];
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(adminProvider.notifier).loadReportedNumbers();
    });
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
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
        title: Text(t.admin_reports),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => ref.read(adminProvider.notifier).loadReportedNumbers(refresh: true),
          ),
        ],
      ),
      drawer: const AdminDrawer(currentRoute: '/admin/reports'),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _selectedCategory.isEmpty ? null : _selectedCategory,
                    decoration: InputDecoration(
                      labelText: t.report_category,
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    ),
                    items: _categories.map((c) => DropdownMenuItem(value: c.value, child: Text(c.label))).toList(),
                    onChanged: (v) => setState(() => _selectedCategory = v ?? ''),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _selectedStatus.isEmpty ? null : _selectedStatus,
                    decoration: InputDecoration(
                      labelText: t.admin_status,
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    ),
                    items: _statuses.map((s) => DropdownMenuItem(value: s.value, child: Text(s.label))).toList(),
                    onChanged: (v) => setState(() => _selectedStatus = v ?? ''),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: _buildReportsList(context, numbersState, t),
          ),
        ],
      ),
    );
  }

  Widget _buildReportsList(BuildContext context, numbersState, AppLocalizations t) {
    switch (numbersState.status) {
      case AdminStatus.initial:
        return const Center(child: CircularProgressIndicator());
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
                Icon(Icons.inbox_outlined, size: 64, color: context.colorScheme.onSurfaceVariant.withValues(alpha: 0.5)),
                const SizedBox(height: 16),
                Text(t.admin_no_reports, style: context.textTheme.bodyLarge),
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
              return _buildReportCard(context, number, t);
            },
          ),
        );
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildReportCard(BuildContext context, number, AppLocalizations t) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: number.spamScore > 70
              ? Colors.red.withValues(alpha: 0.15)
              : number.spamScore > 40
                  ? Colors.orange.withValues(alpha: 0.15)
                  : context.colorScheme.primaryContainer,
          child: Icon(
            Icons.phone_outlined,
            color: number.spamScore > 70 ? Colors.red : context.colorScheme.onPrimaryContainer,
          ),
        ),
        title: Text(number.displayName, overflow: TextOverflow.ellipsis),
        subtitle: Text(
          '${number.phoneNumber}\n${t.reputation_spam_score}: ${number.spamScore} | ${t.result_reports}: ${number.reportsCount}',
          style: context.textTheme.bodySmall,
        ),
        isThreeLine: true,
        trailing: PopupMenuButton<String>(
          onSelected: (value) async {
            switch (value) {
              case 'verify':
                await ref.read(adminProvider.notifier).verifyNumber(number.phoneNumber);
                if (mounted) context.showSnackBar(t.admin_number_verified);
              case 'block':
                await ref.read(adminProvider.notifier).blockNumber(number.phoneNumber);
                if (mounted) context.showSnackBar(t.admin_number_blocked);
              case 'delete':
                final confirmed = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: Text(t.admin_delete),
                    content: Text('Are you sure you want to delete this report?'),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(t.settings_cancel)),
                      FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: context.colorScheme.error,
                          foregroundColor: context.colorScheme.onError,
                        ),
                        onPressed: () => Navigator.pop(ctx, true),
                        child: Text(t.admin_delete),
                      ),
                    ],
                  ),
                );
                if (confirmed == true) {
                  await ref.read(adminProvider.notifier).deleteReport(number.phoneNumber);
                  if (mounted) context.showSnackBar(t.admin_report_deleted);
                }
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
            PopupMenuItem(value: 'delete', child: ListTile(
              leading: const Icon(Icons.delete_outline),
              title: Text(t.admin_delete),
            )),
          ],
        ),
      ),
    );
  }
}

class _FilterOption {
  final String value;
  final String label;

  const _FilterOption(this.value, this.label);
}
