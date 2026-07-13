import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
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
  String _selectedCategory = 'All';
  String _selectedStatus = 'All';

  final _categories = ['All', 'Spam', 'Scam', 'Telemarketer', 'Harassment', 'Robocall', 'Other'];
  final _statuses = ['All', 'Pending', 'Reviewed', 'Resolved'];

  @override
  void initState() {
    super.initState();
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
    final state = ref.watch(adminProvider);
    final numbersState = state.numbersState;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reports'),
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
                    value: _selectedCategory,
                    decoration: const InputDecoration(
                      labelText: 'Category',
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    ),
                    items: _categories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                    onChanged: (v) => setState(() => _selectedCategory = v!),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _selectedStatus,
                    decoration: const InputDecoration(
                      labelText: 'Status',
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    ),
                    items: _statuses.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                    onChanged: (v) => setState(() => _selectedStatus = v!),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: _buildReportsList(context, numbersState),
          ),
        ],
      ),
    );
  }

  Widget _buildReportsList(BuildContext context, numbersState) {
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
              Text(numbersState.error ?? 'An error occurred'),
              const SizedBox(height: 16),
              FilledButton.tonal(
                onPressed: () => ref.read(adminProvider.notifier).loadReportedNumbers(refresh: true),
                child: const Text('Retry'),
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
                Text('No reports found', style: context.textTheme.bodyLarge),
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
              return _buildReportCard(context, number);
            },
          ),
        );
    }
  }

  Widget _buildReportCard(BuildContext context, number) {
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
          '${number.phoneNumber}\nSpam Score: ${number.spamScore} | Reports: ${number.reportsCount}',
          style: context.textTheme.bodySmall,
        ),
        isThreeLine: true,
        trailing: PopupMenuButton<String>(
          onSelected: (value) async {
            switch (value) {
              case 'verify':
                await ref.read(adminProvider.notifier).verifyNumber(number.phoneNumber);
                if (mounted) context.showSnackBar('Number verified');
              case 'block':
                await ref.read(adminProvider.notifier).blockNumber(number.phoneNumber);
                if (mounted) context.showSnackBar('Number blocked');
              case 'delete':
                final confirmed = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text('Delete Report'),
                    content: const Text('Are you sure you want to delete this report?'),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
                      FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: context.colorScheme.error,
                          foregroundColor: context.colorScheme.onError,
                        ),
                        onPressed: () => Navigator.pop(ctx, true),
                        child: const Text('Delete'),
                      ),
                    ],
                  ),
                );
                if (confirmed == true) {
                  await ref.read(adminProvider.notifier).deleteReport(number.phoneNumber);
                  if (mounted) context.showSnackBar('Report deleted');
                }
            }
          },
          itemBuilder: (_) => [
            if (!number.isVerified)
              const PopupMenuItem(value: 'verify', child: ListTile(
                leading: Icon(Icons.verified),
                title: Text('Verify'),
              )),
            if (!number.isBlocked)
              const PopupMenuItem(value: 'block', child: ListTile(
                leading: Icon(Icons.block),
                title: Text('Block'),
              )),
            const PopupMenuItem(value: 'delete', child: ListTile(
              leading: Icon(Icons.delete_outline),
              title: Text('Delete'),
            )),
          ],
        ),
      ),
    );
  }
}
