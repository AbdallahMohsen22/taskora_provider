import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/helpers/spacing.dart';
import 'package:taskora_provider/core/shared/widgets/gaps.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';
import 'package:taskora_provider/core/utils/dimensions.dart';
import 'package:taskora_provider/features/auth/change_password/presentation/cubits/change_password_cubit.dart';
import 'package:taskora_provider/features/auth/change_password/presentation/cubits/change_password_state.dart';
import 'package:taskora_provider/features/auth/change_password/presentation/widgets/change_password_form.dart';
import 'package:taskora_provider/generated/l10n.dart';
import 'package:toastification/toastification.dart';

class ChangePasswordView extends StatefulWidget {
  const ChangePasswordView({super.key});

  @override
  State<ChangePasswordView> createState() => _ChangePasswordViewState();
}

class _ChangePasswordViewState extends State<ChangePasswordView> {
  String _currentPassword = '';
  String _password = '';
  String _passwordConfirmation = '';
  bool _isFormValid = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr.changePassword),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            Dimensions.p16,
            Dimensions.p10,
            Dimensions.p16,
            Dimensions.p34,
          ),
          child: BlocConsumer<ChangePasswordCubit, ChangePasswordState>(
            listener: (context, state) {
              state.when(
                initial: () {},
                loading: () {},
                success: (message) {
                  context.defaultSnackBar(
                    title: S.of(context).common_success,
                    description: message,
                    type: ToastificationType.success,
                  );
                  Navigator.of(context).pop();
                },
                error: (message) {
                  context.defaultSnackBar(
                    title: S.of(context).common_error,
                    description: message,
                    type: ToastificationType.error,
                  );
                },
              );
            },
            builder: (context, state) {
              return Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          verticalSpace(20),
                          ChangePasswordForm(
                            onFormChanged:
                                ({
                                  required String currentPassword,
                                  required String password,
                                  required String passwordConfirmation,
                                  required bool isValid,
                                }) {
                                  setState(() {
                                    _currentPassword = currentPassword;
                                    _password = password;
                                    _passwordConfirmation =
                                        passwordConfirmation;
                                    _isFormValid = isValid;
                                  });
                                },
                          ),
                        ],
                      ),
                    ),
                  ),
                  hGap15,
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed:
                          _isFormValid &&
                              !state.maybeWhen(
                                loading: () => true,
                                orElse: () => false,
                              )
                          ? () {
                              context
                                  .read<ChangePasswordCubit>()
                                  .changePassword(
                                    currentPassword: _currentPassword,
                                    password: _password,
                                    passwordConfirmation: _passwordConfirmation,
                                  );
                            }
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _isFormValid
                            ? AppColors.primaryBlue
                            : AppColors.grey.shade300,
                        foregroundColor: AppColors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: state.maybeWhen(
                        loading: () => const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              AppColors.white,
                            ),
                          ),
                        ),
                        orElse: () => Text(
                          context.tr.confirm.toUpperCase(),
                          style: CustomTextStyle.kBtnTextStyle,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
