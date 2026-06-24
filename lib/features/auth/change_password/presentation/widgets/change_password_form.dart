import 'dart:async';
import 'package:flutter/material.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/shared/widgets/custom_form_field.dart';
import 'package:taskora_provider/core/shared/widgets/gaps.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';
import 'package:taskora_provider/core/utils/dimensions.dart';

class ChangePasswordForm extends StatefulWidget {
  const ChangePasswordForm({
    required this.onFormChanged,
    super.key,
  });

  final Function({
    required String currentPassword,
    required String password,
    required String passwordConfirmation,
    required bool isValid,
  }) onFormChanged;

  @override
  State<ChangePasswordForm> createState() => _ChangePasswordFormState();
}

class _ChangePasswordFormState extends State<ChangePasswordForm> {
  final TextEditingController _currentPasswordController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _passwordConfirmationController = TextEditingController();

  final StreamController<String?> _currentPasswordErrorController =
      StreamController<String?>.broadcast();
  final StreamController<String?> _passwordErrorController =
      StreamController<String?>.broadcast();
  final StreamController<String?> _passwordConfirmationErrorController =
      StreamController<String?>.broadcast();

  bool _isCurrentPasswordObscured = true;
  bool _isPasswordObscured = true;
  bool _isPasswordConfirmationObscured = true;

  @override
  void initState() {
    super.initState();
    _currentPasswordController.addListener(_validateForm);
    _passwordController.addListener(_validateForm);
    _passwordConfirmationController.addListener(_validateForm);
  }

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _passwordController.dispose();
    _passwordConfirmationController.dispose();
    _currentPasswordErrorController.close();
    _passwordErrorController.close();
    _passwordConfirmationErrorController.close();
    super.dispose();
  }

  void _validateForm() {
    final currentPassword = _currentPasswordController.text;
    final password = _passwordController.text;
    final passwordConfirmation = _passwordConfirmationController.text;

    // Validate current password
    if (currentPassword.isEmpty) {
      _currentPasswordErrorController.add('Current password is required');
    } else {
      _currentPasswordErrorController.add(null);
    }

    // Validate new password
    if (password.isEmpty) {
      _passwordErrorController.add('New password is required');
    } else if (password.length < 8) {
      _passwordErrorController.add('Password must be at least 8 characters');
    } else {
      _passwordErrorController.add(null);
    }

    // Validate confirmation
    if (passwordConfirmation.isEmpty) {
      _passwordConfirmationErrorController.add('Confirm your new password');
    } else if (passwordConfirmation != password) {
      _passwordConfirmationErrorController.add('Passwords do not match');
    } else {
      _passwordConfirmationErrorController.add(null);
    }

    final isValid = currentPassword.isNotEmpty &&
        password.isNotEmpty &&
        password.length >= 8 &&
        passwordConfirmation == password;

    widget.onFormChanged(
      currentPassword: currentPassword,
      password: password,
      passwordConfirmation: passwordConfirmation,
      isValid: isValid,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.tr.changePassword,
          style: CustomTextStyle.kTextStyleF16.copyWith(
            fontWeight: Dimensions.w700Bold,
          ),
        ),
        hGap35,
        Text('Current Password'),
        hGap10,
        CustomFormField(
          controller: _currentPasswordController,
          stream: _currentPasswordErrorController.stream,
          onChanged: (value) => _validateForm(),
          label: 'Enter current password',
          isPassword: _isCurrentPasswordObscured,
          keyboardType: TextInputType.visiblePassword,
          nextAction: TextInputAction.next,
          postIcon: IconButton(
            icon: Icon(
              _isCurrentPasswordObscured ? Icons.visibility_off : Icons.visibility,
              color: AppColors.grey,
            ),
            onPressed: () {
              setState(() {
                _isCurrentPasswordObscured = !_isCurrentPasswordObscured;
              });
            },
          ),
        ),
        hGap15,
        Text('New Password'),
        hGap10,
        CustomFormField(
          controller: _passwordController,
          stream: _passwordErrorController.stream,
          onChanged: (value) => _validateForm(),
          label: 'Enter new password',
          isPassword: _isPasswordObscured,
          keyboardType: TextInputType.visiblePassword,
          nextAction: TextInputAction.next,
          postIcon: IconButton(
            icon: Icon(
              _isPasswordObscured ? Icons.visibility_off : Icons.visibility,
              color: AppColors.grey,
            ),
            onPressed: () {
              setState(() {
                _isPasswordObscured = !_isPasswordObscured;
              });
            },
          ),
        ),
        hGap15,
        Text(context.tr.passwordConfirmation),
        hGap10,
        CustomFormField(
          controller: _passwordConfirmationController,
          stream: _passwordConfirmationErrorController.stream,
          onChanged: (value) => _validateForm(),
          label: 'Re-enter new password',
          isPassword: _isPasswordConfirmationObscured,
          keyboardType: TextInputType.visiblePassword,
          nextAction: TextInputAction.done,
          postIcon: IconButton(
            icon: Icon(
              _isPasswordConfirmationObscured ? Icons.visibility_off : Icons.visibility,
              color: AppColors.grey,
            ),
            onPressed: () {
              setState(() {
                _isPasswordConfirmationObscured = !_isPasswordConfirmationObscured;
              });
            },
          ),
        ),
      ],
    );
  }
}
