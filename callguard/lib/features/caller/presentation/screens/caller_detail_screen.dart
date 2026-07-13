import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:callguard/core/shared/utils/extensions.dart';
import 'package:callguard/core/shared/utils/phone_validator.dart';
import 'package:callguard/features/caller/domain/entities/caller_info_entity.dart';
import 'package:callguard/features/caller/presentation/providers/caller_provider.dart';
import 'package:callguard/features/spam/presentation/screens/report_screen.dart';
import 'package:callguard/l10n/app_localizations.dart';

class CallerDetailScreen extends ConsumerStatefulWidget {
  final String phoneNumber;

  const CallerDetailScreen({
    super.key,
    required this.phoneNumber,
  });

  @override
  ConsumerState<CallerDetailScreen> createState() => _CallerDetailScreenState();
}

class _CallerDetailScreenState extends ConsumerState<CallerDetailScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _pingController;
  late Animation<double> _pingAnimation;
  late AnimationController _progressController;
  late Animation<double> _progressAnimation;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _pingController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);
    _pingAnimation = Tween<double>(begin: 1.0, end: 1.15).animate(
      CurvedAnimation(parent: _pingController, curve: Curves.easeInOut),
    );

    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _progressAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _progressController, curve: Curves.easeOutCubic),
    );

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeIn,
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(callerProvider.notifier).lookup(widget.phoneNumber);
    });
  }

  @override
  void dispose() {
    _pingController.dispose();
    _progressController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final state = ref.watch(callerProvider);
    final theme = context.theme;

    return Scaffold(
      body: _buildBody(state, theme, t),
    );
  }

  Widget _buildBody(CallerProviderState state, ThemeData theme, AppLocalizations t) {
    switch (state.state) {
      case CallerState.initial:
        return const SizedBox.shrink();
      case CallerState.loading:
        return _buildLoading(theme, t);
      case CallerState.loaded:
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _fadeController.forward();
          _progressController.forward();
        });
        return _buildLoaded(state, theme, t);
      case CallerState.error:
        return _buildError(state, theme, t);
      case CallerState.blocked:
        return _buildBlocked(theme, t);
    }
  }

  Widget _buildLoading(ThemeData theme, AppLocalizations t) {
    return SafeArea(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: theme.colorScheme.primary),
            const SizedBox(height: 16),
            Text(
              t.caller_loading,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoaded(CallerProviderState state, ThemeData theme, AppLocalizations t) {
    final info = state.callerInfo!;
    final isSpam = info.spamScore >= 61;
    final isSuspicious = info.spamScore >= 31 && info.spamScore < 61;
    final dangerColor = const Color(0xFFD32F2F);
    final safeColor = const Color(0xFF00C853);
    final primaryColor = const Color(0xFF1565C0);
    final accentColor = isSpam ? dangerColor : isSuspicious ? const Color(0xFFFBC02D) : safeColor;
    final formattedPhone = PhoneValidator.formatForDisplay(info.phoneNumber);
    final categoryLabel = info.businessCategory ??
        (isSpam ? t.result_fraud : isSuspicious ? t.result_suspicious : t.result_safe);

    return FadeTransition(
      opacity: _fadeAnimation,
      child: SafeArea(
        child: Column(
          children: [
            _buildTopBar(theme, t),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const SizedBox(height: 24),
                    _buildAnimatedAvatar(accentColor, isSpam),
                    const SizedBox(height: 16),
                    Text(
                      categoryLabel,
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: accentColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Directionality(
                      textDirection: TextDirection.ltr,
                      child: Text(
                        formattedPhone,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                    if (info.displayName != null &&
                        info.displayName != info.phoneNumber) ...[
                      const SizedBox(height: 4),
                      Text(
                        info.displayName!,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                    const SizedBox(height: 24),
                    _buildSpamScoreCard(theme, info, dangerColor, primaryColor, t),
                    const SizedBox(height: 20),
                    _buildActionButtons(context, theme, info.phoneNumber, primaryColor, dangerColor, t),
                    const SizedBox(height: 12),
                    _buildReportButton(context, theme, info.phoneNumber, dangerColor, t),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar(ThemeData theme, AppLocalizations t) {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        bottomLeft: Radius.circular(20),
        bottomRight: Radius.circular(20),
      ),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          decoration: BoxDecoration(
            color: theme.colorScheme.surface.withAlpha(200),
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(20),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(4, 8, 16, 12),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back_rounded),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                const Spacer(),
                Text(
                  t.caller_details_title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                const SizedBox(width: 48),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAnimatedAvatar(Color accentColor, bool isSpam) {
    return AnimatedBuilder(
      animation: _pingAnimation,
      builder: (context, child) {
        return Container(
          width: 120 * _pingAnimation.value,
          height: 120 * _pingAnimation.value,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: accentColor.withAlpha(25),
          ),
          child: Container(
            margin: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: accentColor.withAlpha(40),
            ),
            child: Center(
              child: Icon(
                isSpam ? Icons.phishing : Icons.verified,
                size: 48,
                color: accentColor,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSpamScoreCard(
    ThemeData theme,
    CallerInfoEntity info,
    Color dangerColor,
    Color primaryColor,
    AppLocalizations t,
  ) {
    final score = info.spamScore;
    final confidence = info.confidenceScore;

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                  Text(
                    t.caller_spam_confidence,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                const Spacer(),
                Text(
                  '$score%',
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: dangerColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            AnimatedBuilder(
              animation: _progressAnimation,
              builder: (context, child) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: (score / 100) * _progressAnimation.value,
                    minHeight: 10,
                    color: dangerColor,
                    backgroundColor: theme.colorScheme.surfaceContainerHighest,
                  ),
                );
              },
            ),
            if (confidence > 0) ...[
              const SizedBox(height: 16),
              Row(
                children: [
                  Text(
                    t.caller_trust_level,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '$confidence%',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: primaryColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: confidence / 100,
                  minHeight: 6,
                  color: primaryColor,
                  backgroundColor: theme.colorScheme.surfaceContainerHighest,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons(
    BuildContext context,
    ThemeData theme,
    String phoneNumber,
    Color primaryColor,
    Color dangerColor,
    AppLocalizations t,
  ) {
    return Row(
      children: [
        Expanded(
          child: _buildActionButton(
            label: t.caller_call,
            icon: Icons.call,
            color: primaryColor,
            onTap: () => _launchDialer(phoneNumber),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildActionButton(
            label: t.caller_message,
            icon: Icons.sms,
            color: theme.colorScheme.onSurfaceVariant,
            onTap: () => _launchSms(phoneNumber),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildActionButton(
            label: t.caller_block,
            icon: Icons.block,
            color: dangerColor,
            onTap: () => _blockNumber(context, phoneNumber, t),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required String label,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Material(
      color: color.withAlpha(20),
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Column(
            children: [
              Icon(icon, color: color, size: 22),
              const SizedBox(height: 6),
              Text(
                label,
                style: TextStyle(
                  color: color,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildReportButton(
    BuildContext context,
    ThemeData theme,
    String phoneNumber,
    Color dangerColor,
    AppLocalizations t,
  ) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => ReportScreen(phoneNumber: phoneNumber),
            ),
          );
        },
        icon: const Icon(Icons.flag_outlined, size: 18),
        label: Text(t.caller_report),
        style: OutlinedButton.styleFrom(
          foregroundColor: dangerColor,
          side: BorderSide(color: dangerColor.withAlpha(80)),
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }

  Widget _buildBlocked(ThemeData theme, AppLocalizations t) {
    return SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.block_rounded,
                size: 80,
                color: theme.colorScheme.error,
              ),
              const SizedBox(height: 16),
              Text(
                t.caller_blocked,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                t.caller_blocked,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildError(CallerProviderState state, ThemeData theme, AppLocalizations t) {
    return SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline_rounded,
                size: 64,
                color: theme.colorScheme.error,
              ),
              const SizedBox(height: 16),
              Text(
                t.caller_error,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                state.errorMessage ?? t.caller_error,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: () =>
                    ref.read(callerProvider.notifier).lookup(widget.phoneNumber),
                icon: const Icon(Icons.refresh_rounded),
                label: Text(t.caller_retry),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _blockNumber(BuildContext context, String phoneNumber, AppLocalizations t) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(t.caller_block_number),
        content: Text('${t.caller_block_number}: $phoneNumberØŸ'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(t.caller_cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(t.caller_block),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      ref.read(callerProvider.notifier).block(phoneNumber);
    }
  }

  Future<void> _launchDialer(String phoneNumber) async {
    final uri = Uri.parse('tel:${PhoneValidator.normalize(phoneNumber)}');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Future<void> _launchSms(String phoneNumber) async {
    final uri = Uri.parse('sms:${PhoneValidator.normalize(phoneNumber)}');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }
}
