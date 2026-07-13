import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:callguard/l10n/app_localizations.dart';
import 'package:callguard/core/shared/utils/extensions.dart';

class AdminDrawer extends StatelessWidget {
  final String currentRoute;

  const AdminDrawer({super.key, required this.currentRoute});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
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
                context: context,
                icon: Icons.dashboard,
                label: AppLocalizations.of(context)!.admin_dashboard,
                route: '/admin',
              ),
              _navItem(
                context: context,
                icon: Icons.people,
                label: AppLocalizations.of(context)!.admin_users,
                route: '/admin/users',
              ),
              _navItem(
                context: context,
                icon: Icons.report,
                label: AppLocalizations.of(context)!.admin_reports,
                route: '/admin/reports',
              ),
              _navItem(
                context: context,
                icon: Icons.phone,
                label: AppLocalizations.of(context)!.admin_phone_numbers,
                route: '/admin/numbers',
              ),
              const Spacer(),
              const Divider(color: Colors.white12, height: 1),
              ListTile(
                leading: const Icon(Icons.arrow_back, color: Colors.white54),
                title: Text(
                  AppLocalizations.of(context)!.admin_back_to_app,
                  style: const TextStyle(color: Colors.white54, fontSize: 14),
                ),
                onTap: () {
                  Navigator.pop(context);
                  context.go('/');
                },
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem({
    required BuildContext context,
    required IconData icon,
    required String label,
    required String route,
  }) {
    final isSelected = currentRoute == route;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      decoration: BoxDecoration(
        color: isSelected
            ? const Color(0xFF1565C0).withValues(alpha: 0.15)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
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
        onTap: () {
          Navigator.pop(context);
          context.go(route);
        },
      ),
    );
  }
}
