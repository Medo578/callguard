import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';
import 'package:callguard/l10n/app_localizations.dart';

class AppBottomNav extends StatelessWidget {
  final String currentLocation;

  const AppBottomNav({super.key, required this.currentLocation});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      height: 72,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black.withAlpha(100) : Colors.black.withAlpha(20),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
          child: Container(
            decoration: BoxDecoration(
              color: isDark
                  ? AppTheme.darkSurface.withAlpha(220)
                  : Colors.white.withAlpha(235),
              border: Border.all(
                color: isDark
                    ? Colors.white.withAlpha(12)
                    : Colors.white.withAlpha(200),
              ),
            ),
            child: Row(
              children: [
                _NavItem(
                  icon: Icons.home_rounded,
                  label: t.nav_home,
                  isActive: currentLocation == '/',
                  onTap: () => context.go('/'),
                ),
                _NavItem(
                  icon: Icons.history_rounded,
                  label: t.nav_history,
                  isActive: currentLocation == '/history',
                  onTap: () => context.go('/history'),
                ),
                _NavItem(
                  icon: Icons.search_rounded,
                  label: t.nav_search,
                  isActive: currentLocation == '/',
                  onTap: () => context.go('/'),
                  isCenter: true,
                ),
                _NavItem(
                  icon: Icons.contacts_rounded,
                  label: t.nav_contacts,
                  isActive: currentLocation == '/contacts',
                  onTap: () => context.go('/contacts'),
                ),
                _NavItem(
                  icon: Icons.person_rounded,
                  label: t.nav_profile,
                  isActive: currentLocation == '/profile',
                  onTap: () => context.go('/profile'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback? onTap;
  final bool isCenter;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    this.onTap,
    this.isCenter = false,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: EdgeInsets.symmetric(
            horizontal: 4,
            vertical: isCenter ? 0 : 8,
          ),
          height: isCenter ? 64 : 48,
          decoration: BoxDecoration(
            color: isActive
                ? AppTheme.primaryBlue.withAlpha(20)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(isCenter ? 32 : 16),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: isCenter ? 48 : 24,
                height: isCenter ? 48 : 24,
                decoration: isCenter
                    ? BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          colors: [
                            AppTheme.primaryBlue,
                            Color(0xFF0D47A1),
                          ],
                        ),
                        boxShadow: isActive
                            ? [
                                BoxShadow(
                                  color: AppTheme.primaryBlue.withAlpha(80),
                                  blurRadius: 12,
                                  spreadRadius: 1,
                                ),
                              ]
                            : null,
                      )
                    : null,
                child: Icon(
                  icon,
                  size: isCenter ? 24 : 22,
                  color: isCenter
                      ? Colors.white
                      : isActive
                          ? AppTheme.primaryBlue
                          : colorScheme.onSurfaceVariant,
                ),
              ),
              if (!isCenter) ...[
                const SizedBox(height: 2),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                    color: isActive
                        ? AppTheme.primaryBlue
                        : colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
