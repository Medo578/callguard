import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:callguard/core/theme/app_theme.dart';
import 'package:callguard/core/widgets/app_bottom_nav.dart';
import 'package:callguard/core/widgets/banner_ad_widget.dart';
import 'package:callguard/core/widgets/loading_widget.dart';
import 'package:callguard/features/contacts/domain/entities/contact_entity.dart';
import 'package:callguard/features/contacts/presentation/providers/contacts_provider.dart';
import 'package:callguard/features/contacts/data/datasources/device_contacts_datasource.dart';
import 'package:callguard/l10n/app_localizations.dart';

class ContactsScreen extends HookConsumerWidget {
  const ContactsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context)!;
    final contactsState = ref.watch(contactsProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
              _buildHeader(context, ref, contactsState, isDark, t),
            Expanded(
              child: _buildBody(context, ref, contactsState, isDark, t),
            ),
            const BannerAdWidget(),
          ],
        ),
      ),
      bottomNavigationBar: const AppBottomNav(currentLocation: '/contacts'),
    );
  }

  Widget _buildHeader(
    BuildContext context,
    WidgetRef ref,
    ContactsState state,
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
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        child: Column(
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
                    Icons.contacts_rounded,
                    color: Colors.white,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  t.contacts_title,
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
                    icon: const Icon(Icons.sync_rounded, color: Colors.white),
                    onPressed: () => ref.read(contactsProvider.notifier).syncContacts(),
                    tooltip: t.contacts_sync,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildSearchBar(context, ref, state, isDark, t),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar(
    BuildContext context,
    WidgetRef ref,
    ContactsState state,
    bool isDark,
    AppLocalizations t,
  ) {
    return GlassContainer(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      borderRadius: BorderRadius.circular(16),
      boxShadow: null,
      child: TextField(
        onChanged: (query) => ref.read(contactsProvider.notifier).search(query),
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          hintText: t.contacts_search_hint,
          hintTextDirection: TextDirection.rtl,
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(vertical: 12),
          prefixIcon: Icon(
            Icons.search_rounded,
            color: isDark
                ? Colors.white.withAlpha(100)
                : Colors.black.withAlpha(80),
          ),
          suffixIcon: state.searchQuery.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear_rounded, size: 18),
                  onPressed: () => ref.read(contactsProvider.notifier).search(''),
                )
              : null,
        ),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    WidgetRef ref,
    ContactsState state,
    bool isDark,
    AppLocalizations t,
  ) {
    switch (state.status) {
      case ContactsStateStatus.initial:
        ref.read(contactsProvider.notifier).loadContacts();
        return LoadingWidget(message: t.contacts_loading);
      case ContactsStateStatus.loading:
        return LoadingWidget(message: t.contacts_syncing);
      case ContactsStateStatus.permissionRequired:
        return _buildPermissionScreen(context, ref, isDark, t);
      case ContactsStateStatus.loaded:
        return _buildContactsList(context, ref, state, isDark, t);
      case ContactsStateStatus.error:
        return _buildErrorState(context, ref, state, isDark, t);
    }
  }

  Widget _buildPermissionScreen(
    BuildContext context,
    WidgetRef ref,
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
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppTheme.primaryBlue.withAlpha(20),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.contacts_rounded,
                size: 48,
                color: AppTheme.primaryBlue,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              t.contacts_advanced_protection,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              t.contacts_permission_desc,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: isDark
                    ? Colors.white.withAlpha(153)
                    : Colors.black.withAlpha(128),
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () => _handlePermission(ref),
              icon: const Icon(Icons.contacts_rounded),
              label: Text(t.contacts_enable_sync),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactsList(
    BuildContext context,
    WidgetRef ref,
    ContactsState state,
    bool isDark,
    AppLocalizations t,
  ) {
    final contacts = state.filteredContacts;

    if (contacts.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              state.searchQuery.isNotEmpty
                  ? Icons.search_off_rounded
                  : Icons.contact_page_outlined,
              size: 48,
              color: isDark
                  ? Colors.white.withAlpha(60)
                  : Colors.black.withAlpha(40),
            ),
            const SizedBox(height: 16),
            Text(
              state.searchQuery.isNotEmpty ? t.contacts_no_results : t.contacts_title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () => ref.read(contactsProvider.notifier).syncContacts(),
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        itemCount: contacts.length,
        separatorBuilder: (_, __) => const SizedBox(height: 6),
        itemBuilder: (context, index) {
          return _buildContactItem(context, contacts[index], isDark);
        },
      ),
    );
  }

  Widget _buildContactItem(
    BuildContext context,
    ContactEntity contact,
    bool isDark,
  ) {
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
              gradient: LinearGradient(
                colors: [
                  AppTheme.primaryBlue.withAlpha(30),
                  AppTheme.primaryBlue.withAlpha(10),
                ],
              ),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Center(
              child: Text(
                contact.name.isNotEmpty ? contact.name[0] : '?',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppTheme.primaryBlue,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  contact.name,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Directionality(
                  textDirection: TextDirection.ltr,
                  child: Text(
                    contact.normalizedPhoneNumber,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: isDark
                          ? Colors.white.withAlpha(120)
                          : Colors.black.withAlpha(100),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Icon(
            contact.isSynced ? Icons.cloud_done_rounded : Icons.cloud_off_rounded,
            size: 16,
            color: contact.isSynced
                ? AppTheme.accentGreen
                : (isDark ? Colors.white.withAlpha(60) : Colors.black.withAlpha(40)),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(
    BuildContext context,
    WidgetRef ref,
    ContactsState state,
    bool isDark,
    AppLocalizations t,
  ) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppTheme.dangerRed.withAlpha(15),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.error_outline_rounded,
                size: 40,
                color: AppTheme.dangerRed,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              state.errorMessage ?? t.error_unknown,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: isDark
                    ? Colors.white.withAlpha(153)
                    : Colors.black.withAlpha(128),
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.tonalIcon(
              onPressed: () => ref.read(contactsProvider.notifier).loadContacts(),
              icon: const Icon(Icons.refresh_rounded),
              label: Text(t.contacts_retry),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handlePermission(WidgetRef ref) async {
    final dataSource = ref.read(deviceContactsDataSourceProvider);
    final granted = await dataSource.requestPermission();
    if (granted) {
      ref.read(contactsProvider.notifier).syncContacts();
    }
  }
}
