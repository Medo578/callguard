import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:callguard/l10n/app_localizations.dart';
import 'package:callguard/core/shared/utils/phone_validator.dart';
import 'package:callguard/features/spam/presentation/providers/spam_provider.dart';
import 'package:callguard/features/spam/presentation/widgets/category_selector.dart';

class ReportScreen extends ConsumerStatefulWidget {
  final String? phoneNumber;

  const ReportScreen({
    super.key,
    this.phoneNumber,
  });

  @override
  ConsumerState<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends ConsumerState<ReportScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _phoneController;
  final _descriptionController = TextEditingController();
  String? _selectedCategory;

  @override
  void initState() {
    super.initState();
    _phoneController = TextEditingController(
      text: widget.phoneNumber ?? '',
    );
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final spamState = ref.watch(spamProvider);
    final theme = Theme.of(context);
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(t.report_title),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.flag_rounded,
                size: 48,
                color: theme.colorScheme.error,
              ),
              const SizedBox(height: 16),
              Text(
                t.report_title,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                t.report_community_help,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 32),
              TextFormField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(15),
                ],
                decoration: InputDecoration(
                  labelText: t.report_number,
                  hintText: '+1 (555) 123-4567',
                  prefixIcon: const Icon(Icons.phone_rounded),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return t.report_enter_number;
                  }
                  final normalized = PhoneValidator.normalize(value);
                  if (!PhoneValidator.isValid(normalized)) {
                    return t.report_valid_number;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 28),
              Text(
                t.report_category,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              CategorySelector(
                t: t,
                categories: const [
                  'spam',
                  'scam',
                  'telemarketing',
                  'fraud',
                  'business',
                  'personal',
                ],
                selectedCategory: _selectedCategory,
                onCategorySelected: (category) {
                  setState(() => _selectedCategory = category);
                },
              ),
              if (_selectedCategory == null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    t.report_category_hint,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.error,
                    ),
                  ),
                ),
              const SizedBox(height: 28),
              TextFormField(
                controller: _descriptionController,
                maxLines: 3,
                maxLength: 500,
                decoration: InputDecoration(
                  labelText: t.report_description_label,
                  hintText: t.report_description_hint,
                  alignLabelWithHint: true,
                ),
              ),
              const SizedBox(height: 12),
              Card(
                color: theme.colorScheme.tertiaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Icon(
                        Icons.info_outline_rounded,
                        size: 20,
                        color: theme.colorScheme.onTertiaryContainer,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          t.report_daily_limit,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onTertiaryContainer,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _selectedCategory != null &&
                          !spamState.reportSubmitted
                      ? () => _submitReport()
                      : null,
                  icon: Icon(
                    spamState.reportSubmitted
                        ? Icons.check_circle_rounded
                        : Icons.send_rounded,
                  ),
                  label: Text(
                    spamState.reportSubmitted
                        ? t.report_submitted
                        : t.report_submit,
                  ),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
              if (spamState.state == SpamProviderState.loading)
                const Padding(
                  padding: EdgeInsets.only(top: 16),
                  child: Center(child: CircularProgressIndicator()),
                ),
              if (spamState.errorMessage != null)
                Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: Card(
                    color: theme.colorScheme.errorContainer,
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          Icon(
                            Icons.error_outline_rounded,
                            color: theme.colorScheme.onErrorContainer,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              spamState.errorMessage!,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onErrorContainer,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _submitReport() {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedCategory == null) return;

    final normalized = PhoneValidator.normalize(_phoneController.text);
    ref.read(spamProvider.notifier).reportNumber(
          normalized,
          _selectedCategory!,
          _descriptionController.text.isNotEmpty
              ? _descriptionController.text
              : null,
        );
  }
}
