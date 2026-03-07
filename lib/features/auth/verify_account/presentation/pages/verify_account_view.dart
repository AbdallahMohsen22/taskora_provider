import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/router/routes.dart';
import 'package:taskora_provider/core/shared/widgets/custom_button.dart';
import 'package:taskora_provider/core/shared/widgets/gaps.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';
import 'package:taskora_provider/core/utils/dimensions.dart';
import 'package:taskora_provider/generated/l10n.dart';
import 'package:toastification/toastification.dart';
import 'package:taskora_provider/features/auth/verify_account/presentation/cubits/resend_otp_cubit.dart';
import 'package:taskora_provider/features/auth/verify_account/presentation/cubits/resend_otp_state.dart';
import 'package:taskora_provider/features/auth/verify_account/presentation/widget/otp_form.dart';
import 'package:taskora_provider/features/auth/verify_account/presentation/cubits/verify_account_cubit.dart';
import 'package:taskora_provider/features/auth/verify_account/presentation/cubits/verify_account_state.dart';

class VerifyAccountView extends StatefulWidget {
  const VerifyAccountView({
    required this.phoneNumber,
    super.key,
  });

  final String phoneNumber;

  @override
  State<VerifyAccountView> createState() => _VerifyAccountViewState();
}

class _VerifyAccountViewState extends State<VerifyAccountView> {
  String otp = "";

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ResendOtpCubit, ResendOtpState>(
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
        return BlocListener<VerifyAccountCubit, VerifyAccountState>(
          listener: (context, vState) {
            vState.when(
              initial: () {},
              loading: () {},
              success: (message) {
                context
                  ..defaultSnackBar(
                    title: S.of(context).common_success,
                    description: message,
                    type: ToastificationType.success,
                  )
                  ..pushReplacementNamed(Routes.selectLocationView);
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
          child: Scaffold(
            resizeToAvoidBottomInset: false,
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
                    OtpForm(onCodeChanged: (code) {
                      setState(() {
                        otp = code;
                      });
                    }),
                    hGap10,
                    TextButton(
                      onPressed: state.maybeWhen(
                        loading: () => null,
                        orElse: () => () {
                          context.read<ResendOtpCubit>().resendOtp(
                            phoneNumber: widget.phoneNumber,
                          );
                        },
                      ),
                      child: state.maybeWhen(
                        loading: () => const SizedBox(
                          height: 16,
                          width: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              AppColors.black,
                            ),
                          ),
                        ),
                        orElse: () => Text(
                          context.tr.resendOtp,
                          style: CustomTextStyle.kTextStyleF12.copyWith(
                            color: AppColors.black,
                          ),
                        ),
                      ),
                    ),
                    const Spacer(),
                    Builder(
                      builder: (context) {
                        final isLoading = context
                            .select<VerifyAccountCubit, bool>(
                                (c) => c.state.maybeWhen(
                                  loading: () => true,
                                  orElse: () => false,
                                ),
                            );

                        final canVerify =
                            otp.length == 6 &&
                            widget.phoneNumber.isNotEmpty;

                        return CustomBtn(
                          stream: Stream.value(canVerify),
                          condition: canVerify,
                          isLoading: isLoading,
                          label: context.tr.common_next,
                          isUpperCase: true,
                          onPressed: () {
                            if (!canVerify) return;
                            context.read<VerifyAccountCubit>().verifyAccount(
                              phone: widget.phoneNumber,
                              otp: otp,
                            );
                          },
                        );
                      },
                    ),
                    hGap15,
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
