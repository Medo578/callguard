import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:callguard/core/shared/constants/app_constants.dart';
import 'package:callguard/core/shared/utils/extensions.dart';

class PermissionExplanationCard extends StatelessWidget {
  final VoidCallback onGrantPermission;
  final VoidCallback? onDismiss;

  const PermissionExplanationCard({
    super.key,
    required this.onGrantPermission,
    this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final colorScheme = context.colorScheme;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.contacts_rounded,
                    color: colorScheme.onPrimaryContainer,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    'Access Your Contacts',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (onDismiss != null)
                  IconButton(
                    onPressed: onDismiss,
                    icon: const Icon(Icons.close),
                    visualDensity: VisualDensity.compact,
                  ),
              ],
            ),
            const SizedBox(height: 20),
            _BulletPoint(
              icon: Icons.shield_outlined,
              color: colorScheme.primary,
              text: 'Your contacts are encrypted and never shared with third parties',
            ),
            const SizedBox(height: 12),
            _BulletPoint(
              icon: Icons.sync_rounded,
              color: colorScheme.tertiary,
              text: 'Sync contacts to identify unknown callers from your network',
            ),
            const SizedBox(height: 12),
            _BulletPoint(
              icon: Icons.visibility_off_outlined,
              color: colorScheme.error,
              text: 'We only read names and phone numbers, never other data',
            ),
            const SizedBox(height: 12),
            _BulletPoint(
              icon: Icons.toggle_off_outlined,
              color: colorScheme.secondary,
              text: 'You can disable sync anytime in Settings',
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      final uri = Uri.parse(AppConstants.privacyPolicyUrl);
                      if (await canLaunchUrl(uri)) {
                        await launchUrl(uri, mode: LaunchMode.externalApplication);
                      }
                    },
                    icon: const Icon(Icons.description_outlined, size: 18),
                    label: const Text('Learn More'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: FilledButton.icon(
                    onPressed: onGrantPermission,
                    icon: const Icon(Icons.check_circle_outline, size: 18),
                    label: const Text('Grant Permission'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _BulletPoint extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String text;

  const _BulletPoint({
    required this.icon,
    required this.color,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: color.withAlpha(25),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 18, color: color),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              text,
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
