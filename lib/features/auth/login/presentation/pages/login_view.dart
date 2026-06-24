import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora_provider/core/dependency_injection/injector.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/extensions/theme_extensions.dart';
import 'package:taskora_provider/core/helpers/spacing.dart';
import 'package:taskora_provider/core/router/routes.dart';
import 'package:taskora_provider/core/shared/widgets/gaps.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';
import 'package:taskora_provider/core/utils/dimensions.dart';
import 'package:taskora_provider/generated/l10n.dart';
import 'package:toastification/toastification.dart';

import 'package:taskora_provider/features/auth/login/presentation/cubits/login_cubit.dart';
import 'package:taskora_provider/features/auth/login/presentation/cubits/login_state.dart';
import 'package:taskora_provider/features/auth/login/presentation/widget/login_form.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  String _email = '';
  String _password = '';
  bool _isFormValid = false;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<LoginCubit>(),
      child: BlocConsumer<LoginCubit, LoginState>(
        listener: (context, state) {
          state.when(
            initial: () {},
            loading: () {},
            success: (message) {
              context
                ..defaultSnackBar(
                  title: S.of(context).common_success,
                  description: message,
                  type: ToastificationType.success,
                )
                ..pushNamedAndRemoveUntil(
                  Routes.navBar,
                  predicate: (route) => false,
                );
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
          return Scaffold(
            resizeToAvoidBottomInset: true,
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(
                  Dimensions.p16,
                  Dimensions.p34,
                  Dimensions.p16,
                  Dimensions.p34,
                ),
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            verticalSpace(35),

                            LoginForm(
                              onFormChanged:
                                  ({
                                    required String email,
                                    required String password,
                                    required bool isValid,
                                  }) {
                                    setState(() {
                                      _email = email;
                                      _password = password;
                                      _isFormValid = isValid;
                                    });
                                  },
                            ),
                            hGap10,
                            Align(
                              alignment: AlignmentDirectional.centerEnd,
                              child: TextButton(
                                onPressed: () => context.pushNamed(Routes.changePass),
                                child: Text(
                                  context.tr.forgetPass,
                                  style: CustomTextStyle.kTextStyleF13.copyWith(
                                    color: AppColors.primaryBlue,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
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
                                context.read<LoginCubit>().login(
                                  email: _email,
                                  password: _password,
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
                            context.tr.login.toUpperCase(),
                            style: CustomTextStyle.kBtnTextStyle,
                          ),
                        ),
                      ),
                    ),
                    hGap15,

                    /*Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          context.tr.noAccount,
                          style: CustomTextStyle.kTextStyleF13.copyWith(
                            color: context.customColors.secondaryBlack.shade500,
                            fontWeight: Dimensions.w400Regular,
                          ),
                        ),
                        Flexible(
                          child: TextButton(
                            onPressed: () => context.pushNamed(Routes.register),
                            child: Text(
                              context.tr.createNewAccount,
                              overflow: TextOverflow.ellipsis,
                              style: CustomTextStyle.kTextStyleF13.copyWith(
                                color: AppColors.black,
                                fontWeight: FontWeight.bold,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),*/
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
