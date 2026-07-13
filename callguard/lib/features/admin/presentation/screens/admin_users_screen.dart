import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:callguard/l10n/app_localizations.dart';
import 'package:callguard/core/shared/utils/extensions.dart';
import 'package:callguard/features/admin/presentation/providers/admin_provider.dart';
import 'package:callguard/features/admin/presentation/widgets/admin_drawer.dart';

class AdminUsersScreen extends ConsumerStatefulWidget {
  const AdminUsersScreen({super.key});

  @override
  ConsumerState<AdminUsersScreen> createState() => _AdminUsersScreenState();
}

class _AdminUsersScreenState extends ConsumerState<AdminUsersScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _searchUser() {
    final uid = _searchController.text.trim();
    if (uid.isNotEmpty) {
      ref.read(adminProvider.notifier).searchUser(uid);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final state = ref.watch(adminProvider);
    final usersState = state.usersState;

    return Scaffold(
      appBar: AppBar(
        title: Text(t.admin_manage_users),
      ),
      drawer: const AdminDrawer(currentRoute: '/admin/users'),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: t.admin_search_uid,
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
              onSubmitted: (_) => _searchUser(),
              onChanged: (_) => setState(() {}),
            ),
          ),
          if (_searchController.text.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  icon: const Icon(Icons.search),
                  label: Text(t.admin_search),
                  onPressed: _searchUser,
                ),
              ),
            ),
          const SizedBox(height: 8),
          Expanded(
            child: _buildUserContent(context, usersState, t),
          ),
        ],
      ),
    );
  }

  Widget _buildUserContent(BuildContext context, state, AppLocalizations t) {
    switch (state.status) {
      case AdminStatus.initial:
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.person_search, size: 64, color: context.colorScheme.onSurfaceVariant.withValues(alpha: 0.5)),
              const SizedBox(height: 16),
              Text(
                t.admin_search_uid,
                style: context.textTheme.bodyLarge?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        );
      case AdminStatus.loading:
        return const Center(child: CircularProgressIndicator());
      case AdminStatus.error:
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 48, color: context.colorScheme.error),
              const SizedBox(height: 16),
              Text(state.error ?? t.error_unknown),
              const SizedBox(height: 16),
              FilledButton.tonal(onPressed: _searchUser, child: Text(t.admin_retry)),
            ],
          ),
        );
      case AdminStatus.loaded:
        final user = state.user;
        if (user == null) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.person_off_outlined, size: 64, color: context.colorScheme.onSurfaceVariant.withValues(alpha: 0.5)),
                const SizedBox(height: 16),
                Text(t.admin_user_not_found, style: context.textTheme.bodyLarge),
              ],
            ),
          );
        }
        return _buildUserCard(context, user, t);
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildUserCard(BuildContext context, user, AppLocalizations t) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 48,
                  backgroundColor: context.colorScheme.primaryContainer,
                  child: user.photoUrl != null
                      ? ClipOval(
                          child: CachedNetworkImage(
                            imageUrl: user.photoUrl!,
                            width: 96,
                            height: 96,
                            fit: BoxFit.cover,
                            errorWidget: (_, __, ___) => Icon(
                              Icons.person, size: 48,
                              color: context.colorScheme.onPrimaryContainer,
                            ),
                          ),
                        )
                      : Icon(Icons.person, size: 48, color: context.colorScheme.onPrimaryContainer),
                ),
                const SizedBox(height: 16),
                Text(user.displayName, style: context.textTheme.titleLarge),
                const SizedBox(height: 4),
                if (user.email != null)
                  Text(user.email!, style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  )),
                if (user.phoneNumber != null)
                  Text(user.phoneNumber!, style: context.textTheme.bodySmall?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  )),
                const SizedBox(height: 16),
                Chip(
                  avatar: Icon(
                    user.isVerified ? Icons.verified : Icons.verified_outlined,
                    size: 18,
                  ),
                  label: Text(user.isVerified ? t.admin_verified : t.admin_not_verified),
                ),
                const Divider(height: 32),
                _infoRow(context, 'UID', user.uid),
                _infoRow(context, t.admin_reports, '${user.totalReports}'),
                _infoRow(context, t.admin_searches, '${user.totalSearches}'),
                _infoRow(context, t.admin_member_since, user.memberSince.formatted),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.tonalIcon(
                    icon: const Icon(Icons.block),
                    label: Text(t.admin_ban_user),
                    style: FilledButton.styleFrom(
                      backgroundColor: context.colorScheme.errorContainer,
                      foregroundColor: context.colorScheme.onErrorContainer,
                    ),
                    onPressed: () async {
                      final confirmed = await showDialog<bool>(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          title: Text(t.admin_ban_user),
                          content: Text(t.admin_ban_confirm(user.displayName)),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(t.settings_cancel)),
                            FilledButton(
                              style: FilledButton.styleFrom(
                                backgroundColor: context.colorScheme.error,
                                foregroundColor: context.colorScheme.onError,
                              ),
                              onPressed: () => Navigator.pop(ctx, true),
                              child: Text(t.admin_ban_user),
                            ),
                          ],
                        ),
                      );
                      if (confirmed == true) {
                        await ref.read(adminProvider.notifier).banUser(user.uid);
                        if (mounted) {
                          context.showSnackBar(t.admin_ban_success);
                        }
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _infoRow(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: context.textTheme.bodyMedium?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
          )),
          Flexible(
            child: Text(
              value,
              style: context.textTheme.bodyMedium,
              textAlign: TextAlign.end,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
