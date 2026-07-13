import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:callguard/core/shared/constants/app_constants.dart';
import 'package:callguard/core/shared/utils/extensions.dart';
import 'package:callguard/features/authentication/presentation/providers/auth_provider.dart';
import 'package:callguard/features/authentication/presentation/widgets/phone_input_field.dart';
import 'package:callguard/l10n/app_localizations.dart';

class AuthScreen extends ConsumerWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context)!;
    final authState = ref.watch(authNotifierProvider);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    ref.listen<AuthScreenState>(authNotifierProvider, (previous, next) {
      next.whenOrNull(
        otpSent: (verificationId, phoneNumber) {
          context.go('/auth/phone', extra: {
            'verificationId': verificationId,
            'phoneNumber': phoneNumber,
          });
        },
        authenticated: (user) {
          context.go('/');
        },
        error: (message) {
          context.showSnackBar(message, isError: true);
        },
      );
    });

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 48),
                Container(
                  width: 88,
                  height: 88,
                  decoration: BoxDecoration(
                    color: colorScheme.primary.withAlpha(26),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Icon(
                    Icons.lock_outline,
                    size: 48,
                    color: colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  t.auth_sign_in,
                  style: textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  t.auth_enter_phone,
                  style: textTheme.bodyLarge?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                const _PhoneAuthSection(),
                const SizedBox(height: 16),
                if (AppConstants.enableAnonymousMode)
                  const _GuestSignInButton(),
                const SizedBox(height: 32),
                const _PrivacyPolicyRow(),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PhoneAuthSection extends ConsumerStatefulWidget {
  const _PhoneAuthSection();

  @override
  ConsumerState<_PhoneAuthSection> createState() => _PhoneAuthSectionState();
}

class _PhoneAuthSectionState extends ConsumerState<_PhoneAuthSection> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  String _countryCode = '+1';
  bool _isLoading = false;
  double _buttonScale = 1.0;

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _onContinue() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    final fullPhoneNumber = '$_countryCode${_phoneController.text}';
    await ref.read(authNotifierProvider.notifier).signInWithPhone(
          fullPhoneNumber,
        );
    if (mounted) setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PhoneInputField(
            controller: _phoneController,
            countryCode: _countryCode,
            onCountryCodeChanged: (code) {
              setState(() => _countryCode = code);
            },
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTapDown: (_) => setState(() => _buttonScale = 0.97),
            onTapUp: (_) => setState(() => _buttonScale = 1.0),
            onTapCancel: () => setState(() => _buttonScale = 1.0),
            child: AnimatedScale(
              scale: _buttonScale,
              duration: const Duration(milliseconds: 100),
              child: FilledButton(
                onPressed: _isLoading ? null : _onContinue,
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 2,
                ),
                child: _isLoading
                    ? SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: colorScheme.onPrimary,
                        ),
                      )
                    : Text(
                        t.auth_login,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GuestSignInButton extends ConsumerWidget {
  const _GuestSignInButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context)!;
    final isLoading = ref.watch(authNotifierProvider).maybeWhen(
          loading: (_) => true,
          orElse: () => false,
        );
    final colorScheme = Theme.of(context).colorScheme;

    return TextButton(
      onPressed: isLoading
          ? null
          : () => ref
              .read(authNotifierProvider.notifier)
              .signInAnonymously(),
      child: Text(
        isLoading ? '' : t.auth_continue_as_guest,
        style: TextStyle(
          color: colorScheme.onSurfaceVariant,
          fontSize: 15,
        ),
      ),
    );
  }
}

class _PrivacyPolicyRow extends StatelessWidget {
  const _PrivacyPolicyRow();

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(
            t.auth_privacy_policy,
            style: textTheme.bodySmall?.copyWith(
              color: colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            ' ',
            style: textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          GestureDetector(
            onTap: () {
              // URL launch omitted for simplicity
            },
            child: Text(
              t.auth_terms_of_service,
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
