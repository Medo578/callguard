import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:callguard/core/shared/utils/extensions.dart';
import 'package:callguard/core/shared/constants/app_constants.dart';
import 'package:callguard/features/settings/presentation/providers/settings_provider.dart';
import 'package:callguard/l10n/app_localizations.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(settingsProvider.notifier).loadSettings();
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final settingsState = ref.watch(settingsProvider);
    final settings = settingsState.settings;
    final isDark = context.isDarkMode;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(t.settings_title),
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.pop(),
          ),
        ),
        body: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          children: [
            const SizedBox(height: 8),
            _sectionHeader(t.settings_general),
            const SizedBox(height: 8),
            _settingsCard(
              isDark: isDark,
              children: [
                _settingRow(
                  isDark: isDark,
                  icon: Icons.language,
                  title: t.settings_language,
                  trailing: Text(
                    settings.language == 'ar' ? t.settings_arabic : t.settings_english,
                    style: TextStyle(
                      color: isDark ? Colors.white70 : Colors.black54,
                    ),
                  ),
                  onTap: () => _showLanguagePicker(),
                ),
                _divider(isDark),
                _settingRow(
                  isDark: isDark,
                  icon: Icons.notifications_outlined,
                  title: t.settings_notifications,
                  trailing: _buildToggle(
                    value: settings.enableNotifications,
                    onChanged: (_) =>
                        ref.read(settingsProvider.notifier).toggleNotifications(),
                  ),
                ),
                _divider(isDark),
                _settingRow(
                  isDark: isDark,
                  icon: Icons.sync,
                  title: t.settings_auto_sync,
                  trailing: _buildToggle(
                    value: settings.autoSyncContacts,
                    onChanged: (_) =>
                        ref.read(settingsProvider.notifier).toggleAutoSync(),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            _sectionHeader(t.settings_about),
            const SizedBox(height: 8),
            _settingsCard(
              isDark: isDark,
              children: [
                _settingRow(
                  isDark: isDark,
                  icon: Icons.info_outline,
                  title: t.settings_version,
                  trailing: Text(
                    AppConstants.appVersion,
                    style: TextStyle(
                      color: isDark ? Colors.white70 : Colors.black54,
                      fontSize: 14,
                    ),
                  ),
                ),
                _divider(isDark),
                _settingRow(
                  isDark: isDark,
                  icon: Icons.description_outlined,
                  title: t.settings_licenses,
                  trailing: const Icon(Icons.chevron_left, color: Colors.grey),
                  onTap: () => showLicensePage(
                    context: context,
                    applicationName: AppConstants.appName,
                    applicationVersion: AppConstants.appVersion,
                  ),
                ),
                _divider(isDark),
                _settingRow(
                  isDark: isDark,
                  icon: Icons.privacy_tip_outlined,
                  title: t.settings_privacy_policy,
                  trailing: const Icon(Icons.chevron_left, color: Colors.grey),
                  onTap: () {},
                ),
              ],
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(right: 4, bottom: 4),
      child: Text(
        title,
        style: TextStyle(
          color: const Color(0xFF1565C0),
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _settingsCard({
    required bool isDark,
    required List<Widget> children,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.06) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.08)
              : Colors.black.withValues(alpha: 0.06),
        ),
      ),
      child: Column(children: children),
    );
  }

  Widget _settingRow({
    required bool isDark,
    required IconData icon,
    required String title,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, size: 22, color: const Color(0xFF1565C0)),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 15,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
            ),
            if (trailing != null) trailing,
          ],
        ),
      ),
    );
  }

  Widget _divider(bool isDark) {
    return Divider(
      height: 1,
      indent: 16,
      endIndent: 16,
      color: isDark ? Colors.white12 : Colors.black12,
    );
  }

  Widget _buildToggle({
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 50,
        height: 28,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: value
              ? const Color(0xFF1565C0)
              : Colors.grey.withValues(alpha: 0.3),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 3),
          child: Align(
            alignment: value ? Alignment.centerRight : Alignment.centerLeft,
            child: Container(
              width: 22,
              height: 22,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showLanguagePicker() {
    final t = AppLocalizations.of(context)!;
    final settings = ref.read(settingsProvider).settings;
    showDialog(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: Text(t.settings_choose_language),
        children: [
          RadioListTile<String>(
            title: Text(t.settings_english),
            value: 'en',
            groupValue: settings.language,
            onChanged: (v) {
              ref.read(settingsProvider.notifier).setLanguage(v!);
              Navigator.pop(ctx);
            },
          ),
          RadioListTile<String>(
            title: Text(t.settings_arabic),
            value: 'ar',
            groupValue: settings.language,
            onChanged: (v) {
              ref.read(settingsProvider.notifier).setLanguage(v!);
              Navigator.pop(ctx);
            },
          ),
        ],
      ),
    );
  }
}
