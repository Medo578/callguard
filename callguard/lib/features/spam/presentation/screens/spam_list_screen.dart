import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:callguard/core/shared/utils/extensions.dart';
import 'package:callguard/features/spam/presentation/providers/spam_provider.dart';
import 'package:callguard/l10n/app_localizations.dart';

class SpamListScreen extends ConsumerStatefulWidget {
  const SpamListScreen({super.key});

  @override
  ConsumerState<SpamListScreen> createState() => _SpamListScreenState();
}

class _SpamListScreenState extends ConsumerState<SpamListScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final spamState = ref.watch(spamProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(t.spam_list_title),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: t.spam_list_search,
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {});
                        },
                      )
                    : null,
              ),
              onChanged: (_) => setState(() {}),
            ),
          ),
          Expanded(
            child: _buildContent(t!, spamState),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(AppLocalizations t, spamState) {
    if (spamState.state == SpamProviderState.loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (spamState.spamNumbers.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.shield_outlined,
              size: 64,
              color: context.colorScheme.onSurfaceVariant.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 16),
            Text(
              t.spam_list_empty,
              style: context.textTheme.bodyLarge?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      );
    }

    final filtered = spamState.spamNumbers.where((n) {
      if (_searchController.text.isEmpty) return true;
      final query = _searchController.text.toLowerCase();
      return n.phoneNumber.contains(query) ||
          (n.displayName?.toLowerCase().contains(query) ?? false);
    }).toList();

    if (filtered.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 64,
              color: context.colorScheme.onSurfaceVariant.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 16),
            Text(
              t.spam_list_no_results,
              style: context.textTheme.bodyLarge?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: filtered.length,
      itemBuilder: (context, index) {
        final number = filtered[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.red.withValues(alpha: 0.15),
              child: const Icon(Icons.warning_rounded, color: Colors.red),
            ),
            title: Text(
              number.displayName ?? number.phoneNumber,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Text(
              number.phoneNumber,
              style: context.textTheme.bodySmall?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
            trailing: Text(
              '${t.result_spam} ${number.spamScore}%',
              style: context.textTheme.labelSmall?.copyWith(
                color: Colors.red,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        );
      },
    );
  }
}
