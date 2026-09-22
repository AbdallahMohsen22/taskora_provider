import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora_provider/core/dependency_injection/injector.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/shared/widgets/gaps.dart';
import 'package:taskora_provider/core/theme/app_colors.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';
import 'package:taskora_provider/features/main/wallet/presentation/cubits/gift_cubit.dart';
import 'package:taskora_provider/features/main/wallet/presentation/cubits/wallet_cubit.dart';
import 'package:taskora_provider/features/main/wallet/presentation/views/money_sent_to_client_dialog.dart';

class SendMoneyDialog extends StatelessWidget {
  const SendMoneyDialog({
    required this.firstName,
    required this.lastName,
    required this.phone,
    required this.amount,
    this.message,
    super.key,
  });

  final String firstName;
  final String lastName;
  final String phone;
  final String amount;
  final String? message;

  @override
  Widget build(BuildContext context) {
    final screenHeight = ScreenUtil().screenHeight;
    final recipientName = '$firstName $lastName';

    return Dialog(
      insetPadding: EdgeInsets.symmetric(
        vertical: screenHeight * 0.3,
        horizontal: 20.w,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr.do_you_want_send,
                style: CustomTextStyle.kTextStyleF16.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryBlue,
                ),
              ),
              hGap25,
              Text(
                '$amount ر.س',
                textAlign: TextAlign.center,
                style: CustomTextStyle.kTextStyleF14.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryBlue,
                ),
              ),
              hGap15,
              Row(
                children: [
                  Text(
                    context.tr.to,
                    style: CustomTextStyle.kTextStyleF14.copyWith(
                      color: AppColors.grey,
                    ),
                  ),
                  wGap10,
                  Expanded(
                    child: Text(
                      '$recipientName ($phone)',
                      style: CustomTextStyle.kTextStyleF14.copyWith(
                        fontWeight: FontWeight.w500,
                        color: AppColors.grey,
                      ),
                    ),
                  ),
                ],
              ),
              hGap25,
              BlocConsumer<GiftCubit, GiftState>(
                listener: (context, state) {
                  if (state is GiftSuccess) {
                    // di<WalletCubit>() (a DI singleton, not context.read)
                    // because this dialog sits on a pushed route that is a
                    // sibling of the tab shell in the Navigator, not a
                    // descendant of its BlocProvider.
                    di<WalletCubit>().getBalance();

                    // Capture the Navigator (and its own, stable context)
                    // before popping. `context` here belongs to this dialog's
                    // own element, which starts tearing down the moment we
                    // pop it - reusing `context` for the follow-up
                    // showDialog right after is a use-after-pop that can hit
                    // a still-deactivating tree and throw a build error.
                    // The NavigatorState's context stays mounted regardless,
                    // since only this dialog's route is being removed.
                    final navigator = Navigator.of(context);
                    navigator.pop(true);
                    showDialog(
                      context: navigator.context,
                      builder: (context) => MoneySentToClientDialog(
                        amount: amount,
                        recipientName: recipientName,
                      ),
                    );
                  } else if (state is GiftError) {
                    context.defaultSnackBar(
                      title: context.tr.error,
                      description: state.message,
                    );
                  }
                },
                builder: (context, state) {
                  final isLoading = state is GiftLoading;
                  return ElevatedButton(
                    onPressed: isLoading
                        ? null
                        : () {
                            context.read<GiftCubit>().sendGift(
                              firstName: firstName,
                              lastName: lastName,
                              phone: phone,
                              amount: amount,
                              message: message,
                            );
                          },
                    child: isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(context.tr.send),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
