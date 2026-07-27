import 'dart:async';
import 'package:flutter/material.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/extensions/string_extensions.dart';
import 'package:taskora_provider/core/shared/widgets/custom_form_field.dart';
import 'package:taskora_provider/core/shared/widgets/gaps.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';
import 'package:taskora_provider/core/utils/dimensions.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({
    required this.onFormChanged,
    super.key,
  });

  final Function({
    required String email,
    required String password,
    required bool isValid,
  })
  onFormChanged;

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final StreamController<String?> _emailErrorController =
      StreamController<String?>.broadcast();
  final StreamController<String?> _passwordErrorController =
      StreamController<String?>.broadcast();

  bool _isPasswordObscured = true;

  @override
  void initState() {
    super.initState();
    _emailController.addListener(_validateForm);
    _passwordController.addListener(_validateForm);
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _emailErrorController.close();
    _passwordErrorController.close();
    super.dispose();
  }

  void _validateForm() {
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    // Validate email
    if (email.isEmpty) {
      _emailErrorController.add('Email is required');
    } else if (!email.isValidEmail()) {
      _emailErrorController.add('Please enter a valid email address');
    } else {
      _emailErrorController.add(null);
    }

    // Validate password
    if (password.isEmpty) {
      _passwordErrorController.add('Password is required');
    } else if (password.length < 6) {
      _passwordErrorController.add('Password must be at least 6 characters');
    } else {
      _passwordErrorController.add(null);
    }

    // Check if form is valid
    final isValid =
        email.isNotEmpty &&
        email.isValidEmail() &&
        password.isNotEmpty &&
        password.length >= 6;

    widget.onFormChanged(
      email: email,
      password: password,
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
        Text(context.tr.email),
        hGap10,
        CustomFormField(
          controller: _emailController,
          stream: _emailErrorController.stream,
          onChanged: (value) => _validateForm(),
          label: "example@gmail.com",
          keyboardType: TextInputType.emailAddress,
          nextAction: TextInputAction.next,
        ),
        hGap15,
        Text(context.tr.password),
        hGap10,
        CustomFormField(
          controller: _passwordController,
          stream: _passwordErrorController.stream,
          onChanged: (value) => _validateForm(),
          label: '********',
          isPassword: _isPasswordObscured,
          keyboardType: TextInputType.visiblePassword,
          nextAction: TextInputAction.done,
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
      ],
    );
  }
}
