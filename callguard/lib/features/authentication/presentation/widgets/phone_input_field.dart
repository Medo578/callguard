import 'package:flutter/material.dart';
import 'package:callguard/l10n/app_localizations.dart';
import 'package:callguard/core/shared/utils/validators.dart';

class PhoneInputField extends StatefulWidget {
  final TextEditingController controller;
  final String countryCode;
  final ValueChanged<String> onCountryCodeChanged;

  static const _countryCodes = [
    ('+1', 'US'),
    ('+44', 'UK'),
    ('+91', 'IN'),
    ('+61', 'AU'),
    ('+86', 'CN'),
    ('+49', 'DE'),
    ('+33', 'FR'),
    ('+81', 'JP'),
    ('+7', 'RU'),
    ('+55', 'BR'),
    ('+52', 'MX'),
    ('+82', 'KR'),
    ('+39', 'IT'),
    ('+34', 'ES'),
    ('+971', 'AE'),
    ('+966', 'SA'),
    ('+92', 'PK'),
    ('+880', 'BD'),
    ('+62', 'ID'),
    ('+63', 'PH'),
    ('+84', 'VN'),
    ('+90', 'TR'),
    ('+20', 'EG'),
    ('+27', 'ZA'),
    ('+234', 'NG'),
    ('+254', 'KE'),
  ];

  const PhoneInputField({
    super.key,
    required this.controller,
    required this.countryCode,
    required this.onCountryCodeChanged,
  });

  @override
  State<PhoneInputField> createState() => _PhoneInputFieldState();
}

class _PhoneInputFieldState extends State<PhoneInputField> {
  final _focusNode = FocusNode();
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() => _isFocused = _focusNode.hasFocus);
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: _isFocused ? colorScheme.primary : colorScheme.outlineVariant,
          width: _isFocused ? 2 : 1.5,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: DropdownButtonFormField<String>(
              value: widget.countryCode,
              decoration: const InputDecoration(
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 14,
                ),
              ),
              items: PhoneInputField._countryCodes.map((code) {
                return DropdownMenuItem(
                  value: code.$1,
                  child: Text(
                    '${code.$1} ${code.$2}',
                    style: const TextStyle(fontSize: 14),
                  ),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  widget.onCountryCodeChanged(value);
                }
              },
              isExpanded: true,
            ),
          ),
          Container(
            width: 1,
            height: 48,
            color: colorScheme.outlineVariant,
          ),
          Expanded(
            child: TextFormField(
              controller: widget.controller,
              keyboardType: TextInputType.phone,
              textDirection: TextDirection.ltr,
              focusNode: _focusNode,
              decoration: InputDecoration(
                hintText: AppLocalizations.of(context)!.auth_phone_number_hint,
                prefixText: '${widget.countryCode} ',
                prefixStyle: TextStyle(
                  color: colorScheme.onSurface,
                  fontWeight: FontWeight.w500,
                ),
                suffixIcon: Icon(
                  Icons.call_outlined,
                  color: colorScheme.primary,
                  size: 22,
                ),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 14,
                ),
              ),
              validator: Validators.phone,
            ),
          ),
        ],
      ),
    );
  }
}
