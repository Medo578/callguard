import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:callguard/core/shared/utils/extensions.dart';
import 'package:callguard/core/shared/utils/phone_validator.dart';
import 'package:callguard/features/authentication/presentation/providers/auth_provider.dart';
import 'package:callguard/l10n/app_localizations.dart';

class PhoneAuthScreen extends ConsumerStatefulWidget {
  final String? phoneNumber;

  const PhoneAuthScreen({
    super.key,
    this.phoneNumber,
  });

  @override
  ConsumerState<PhoneAuthScreen> createState() => _PhoneAuthScreenState();
}

class _PhoneAuthScreenState extends ConsumerState<PhoneAuthScreen>
    with SingleTickerProviderStateMixin {
  static const _codeLength = 6;
  late final List<FocusNode> _focusNodes;
  late final List<TextEditingController> _controllers;
  final _formKey = GlobalKey<FormState>();
  int _resendSeconds = 60;
  Timer? _resendTimer;
  bool _canResend = false;
  double _buttonScale = 1.0;

  String? get _phoneNumber {
    if (widget.phoneNumber != null) return widget.phoneNumber;
    final state = ref.read(authNotifierProvider);
    String? result;
    state.whenOrNull(
      otpSent: (_, phoneNumber) {
        result = phoneNumber;
      },
    );
    return result;
  }

  @override
  void initState() {
    super.initState();
    _focusNodes = List.generate(_codeLength, (_) => FocusNode());
    _controllers = List.generate(_codeLength, (_) => TextEditingController());
    _setupListeners();
    _startResendTimer();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final state = ref.read(authNotifierProvider);
      final phone = _phoneNumber;
      if (phone == null || phone.isEmpty) {
        context.go('/auth');
      }
    });
  }

  void _setupListeners() {
    for (var i = 0; i < _codeLength; i++) {
      _controllers[i].addListener(() => _onDigitChanged(i));
    }
  }

  void _onDigitChanged(int index) {
    final text = _controllers[index].text;
    if (text.length > 1) {
      _controllers[index].text = text.substring(text.length - 1);
      _controllers[index].selection = TextSelection.collapsed(
        offset: _controllers[index].text.length,
      );
    }

    if (text.isNotEmpty) {
      if (index < _codeLength - 1) {
        _focusNodes[index + 1].requestFocus();
      } else {
        _focusNodes[index].unfocus();
        _checkComplete();
      }
    }
  }

  void _checkComplete() {
    final code = _controllers.map((c) => c.text).join();
    if (code.length == _codeLength) {
      _onVerify();
    }
  }

  void _onKeyEvent(int index, String value) {
    if (value.isEmpty && index > 0) {
      _controllers[index].clear();
      _focusNodes[index - 1].requestFocus();
    }
  }

  void _startResendTimer() {
    setState(() {
      _canResend = false;
      _resendSeconds = 60;
    });
    _resendTimer?.cancel();
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_resendSeconds <= 1) {
        timer.cancel();
        if (mounted) setState(() => _canResend = true);
      } else {
        if (mounted) setState(() => _resendSeconds--);
      }
    });
  }

  @override
  void dispose() {
    _resendTimer?.cancel();
    for (final node in _focusNodes) {
      node.dispose();
    }
    for (final controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _onVerify() async {
    final code = _controllers.map((c) => c.text).join();
    if (code.length != _codeLength) return;

    final phoneNumber = _phoneNumber;
    if (phoneNumber == null || phoneNumber.isEmpty) {
      context.showSnackBar('Session expired. Please request a new code.',
          isError: true);
      return;
    }

    await ref.read(authNotifierProvider.notifier).verifyOtp(
          phoneNumber: phoneNumber,
          otp: code,
        );
  }

  Future<void> _onResend() async {
    final phoneNumber = _phoneNumber;
    if (phoneNumber == null) return;

    await ref.read(authNotifierProvider.notifier).signInWithPhone(
          phoneNumber,
        );
    _startResendTimer();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final phoneNumber = _phoneNumber;

    ref.listen(authNotifierProvider, (previous, next) {
      next.whenOrNull(
        authenticated: (user) {
          context.go('/');
        },
        otpSent: (verificationId, phoneNumber) {
          context.showSnackBar('Code resent successfully');
        },
        error: (message) {
          context.showSnackBar(message, isError: true);
        },
      );
    });

    final isLoading = ref.watch(authNotifierProvider).maybeWhen(
          loading: (_) => true,
          orElse: () => false,
        );

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/auth'),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(flex: 2),
              Icon(
                Icons.smartphone_outlined,
                size: 48,
                color: colorScheme.primary,
              ),
              const SizedBox(height: 24),
              Text(
                t.auth_verify_phone,
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text.rich(
                TextSpan(
                  style: textTheme.bodyLarge?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                  children: [
                    TextSpan(text: t.auth_enter_otp),
                    TextSpan(
                      text: phoneNumber != null
                          ? PhoneValidator.formatForDisplay(phoneNumber)
                          : '',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              Form(
                key: _formKey,
                child: Directionality(
                  textDirection: TextDirection.ltr,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: List.generate(_codeLength, (index) {
                      return _OtpDigitBox(
                        controller: _controllers[index],
                        focusNode: _focusNodes[index],
                        colorScheme: colorScheme,
                        onKeyEvent: (value) => _onKeyEvent(index, value),
                        autoFocus: index == 0,
                      );
                    }),
                  ),
                ),
              ),
              const SizedBox(height: 32),
              GestureDetector(
                onTapDown: (_) => setState(() => _buttonScale = 0.97),
                onTapUp: (_) => setState(() => _buttonScale = 1.0),
                onTapCancel: () => setState(() => _buttonScale = 1.0),
                child: AnimatedScale(
                  scale: _buttonScale,
                  duration: const Duration(milliseconds: 100),
                  child: SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: isLoading ? null : _onVerify,
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 2,
                      ),
                      child: isLoading
                          ? SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: colorScheme.onPrimary,
                              ),
                            )
                          : Text(
                              t.auth_verify,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: _canResend
                    ? TextButton(
                        onPressed: _onResend,
                        child: Text(t.auth_resend_code),
                      )
                    : Text(
                        '${t.auth_resend_code} $_resendSeconds',
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
              ),
              const Spacer(flex: 3),
            ],
          ),
        ),
      ),
    );
  }
}

class _OtpDigitBox extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final ColorScheme colorScheme;
  final ValueChanged<String> onKeyEvent;
  final bool autoFocus;

  const _OtpDigitBox({
    required this.controller,
    required this.focusNode,
    required this.colorScheme,
    required this.onKeyEvent,
    required this.autoFocus,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 48,
      height: 56,
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        autofocus: autoFocus,
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        maxLength: 1,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
        ],
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: colorScheme.onSurface,
          letterSpacing: 0,
        ),
        decoration: InputDecoration(
          counterText: '',
          filled: true,
          fillColor: focusNode.hasFocus
              ? colorScheme.primary.withAlpha(26)
              : colorScheme.surfaceContainerHighest,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: colorScheme.outlineVariant,
              width: 1.5,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: colorScheme.primary,
              width: 2,
            ),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 0,
            vertical: 14,
          ),
        ),
        onChanged: (value) {
          if (value.isEmpty) {
            onKeyEvent(value);
          }
        },
      ),
    );
  }
}
