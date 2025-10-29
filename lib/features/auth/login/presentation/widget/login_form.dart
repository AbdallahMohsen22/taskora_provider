import 'dart:async';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/extensions/string_extensions.dart';
import 'package:taskora_provider/core/shared/widgets/custom_form_field.dart';
import 'package:taskora_provider/core/shared/widgets/gaps.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';
import 'package:taskora_provider/core/utils/dimensions.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({
    required this.onFormChanged, super.key,
  });

  final Function({
    required String phone,
    required bool isValid,
  })
  onFormChanged;

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final TextEditingController _phoneController = TextEditingController();
  final StreamController<String?> _phoneErrorController =
      StreamController<String?>.broadcast();

  String _selectedCountryCode = '+966';

  @override
  void initState() {
    super.initState();
    _phoneController.addListener(_validateForm);
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _phoneErrorController.close();
    super.dispose();
  }

  void _validateForm() {
    final phone = _phoneController.text.trim();

    // Validate phone
    if (phone.isEmpty) {
      _phoneErrorController.add('Phone number is required');
    } else if (!phone.isValidPhone()) {
      _phoneErrorController.add('Please enter a valid phone number');
    } else {
      _phoneErrorController.add(null);
    }

    // Check if form is valid
    final isValid = phone.isNotEmpty && phone.isValidPhone();

    widget.onFormChanged(
      phone: '$_selectedCountryCode$phone',
      isValid: isValid,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.tr.login,
          style: CustomTextStyle.kTextStyleF16.copyWith(
            fontWeight: Dimensions.w700Bold,
          ),
        ),
        hGap35,
        Text(context.tr.phoneNumber),
        hGap10,
        CustomFormField(
          controller: _phoneController,
          stream: _phoneErrorController.stream,
          onChanged: (value) => _validateForm(),
          label: context.tr.pleaseEnterYourMobileNumberToReceiveActivationCode,
          postIcon: CountryCodePicker(
            headerTextStyle: CustomTextStyle.kTextStyleF20,
            initialSelection: 'SA',
            favorite: const ['966', 'SA'],
            onChanged: (code) {
              _selectedCountryCode = code.dialCode ?? '+966';
              _validateForm();
            },
            onInit: (code) {
              _selectedCountryCode = code?.dialCode ?? '+966';
            },
            textStyle: CustomTextStyle.kTextStyleF10,
          ),
          keyboardType: TextInputType.phone,
          nextAction: TextInputAction.done,
        ),
      ],
    );
  }
}
