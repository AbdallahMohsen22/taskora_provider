import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora_provider/core/dependency_injection/injector.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/helpers/location_provider.dart';
import 'package:taskora_provider/core/shared/widgets/custom_form_field.dart';
import 'package:taskora_provider/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora_provider/core/shared/widgets/gaps.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';
import 'package:taskora_provider/core/utils/dimensions.dart';
import 'package:taskora_provider/features/main/wallet/presentation/cubits/gift_cubit.dart';
import 'package:taskora_provider/features/main/wallet/presentation/views/send_money_dialog.dart';

/// Currently sends a peer-to-peer transfer from the technician's wallet
/// balance to any phone number via `POST /gifts`. Expected to change:
/// technicians shouldn't send directly to a bank here - they should submit
/// a withdrawal *request* that an admin reviews in the control panel and
/// then sends to the bank themselves. Re-scope this screen once a
/// withdrawal-request endpoint exists.
class SendMoneyView extends StatefulWidget {
  const SendMoneyView({super.key});

  @override
  State<SendMoneyView> createState() => _SendMoneyViewState();
}

class _SendMoneyViewState extends State<SendMoneyView> {
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _amountController = TextEditingController();
  final _messageController = TextEditingController();

  // Obtained directly via DI rather than context.read<GiftCubit>(), because
  // this State's own context sits *above* the BlocProvider created in
  // build() (it's an ancestor, not a descendant) - reading it from here
  // throws ProviderNotFoundException. Owning the instance directly avoids
  // that lookup entirely; descendants (SendMoneyDialog) still resolve it
  // normally via the BlocProvider.value below.
  late final GiftCubit _giftCubit = di<GiftCubit>();

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _amountController.dispose();
    _messageController.dispose();
    _giftCubit.close();
    super.dispose();
  }

  void _handleSend() {
    final firstName = _firstNameController.text.trim();
    final lastName = _lastNameController.text.trim();
    final phone = _phoneController.text.trim();
    final amountText = _amountController.text.trim();

    if (firstName.isEmpty ||
        lastName.isEmpty ||
        phone.isEmpty ||
        amountText.isEmpty) {
      context.defaultSnackBar(
        title: context.tr.error,
        description: context.tr.please_fill_all_fields,
      );
      return;
    }

    final amount = double.tryParse(amountText);
    if (amount == null || amount <= 0) {
      context.defaultSnackBar(
        title: context.tr.error,
        description: context.tr.please_enter_valid_amount,
      );
      return;
    }

    showDialog(
      context: context,
      builder: (dialogContext) => BlocProvider.value(
        value: _giftCubit,
        child: SendMoneyDialog(
          firstName: firstName,
          lastName: lastName,
          phone: phone,
          amount: amountText,
          message: _messageController.text.trim().isEmpty
              ? null
              : _messageController.text.trim(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _giftCubit,
      child: Scaffold(
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              CustomSliverAppBar(
                locationFuture: LocationProvider.getLocation(),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: Dimensions.p16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      hGap15,
                      Text(
                        context.tr.send_money,
                        style: CustomTextStyle.kTextStyleF16.copyWith(
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      hGap35,
                      CustomFormField(
                        stream: const Stream.empty(),
                        controller: _firstNameController,
                        onChanged: (value) {},
                        hint: context.tr.firstName,
                      ),
                      hGap15,
                      CustomFormField(
                        stream: const Stream.empty(),
                        controller: _lastNameController,
                        onChanged: (value) {},
                        hint: context.tr.lastName,
                      ),
                      hGap15,
                      CustomFormField(
                        stream: const Stream.empty(),
                        controller: _phoneController,
                        onChanged: (value) {},
                        hint: context.tr.phoneNumber,
                        keyboardType: TextInputType.phone,
                      ),
                      hGap15,
                      CustomFormField(
                        stream: const Stream.empty(),
                        controller: _amountController,
                        onChanged: (value) {},
                        hint: context.tr.amount,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        formatters: [
                          FilteringTextInputFormatter.allow(
                            RegExp(r'^\d+\.?\d{0,2}'),
                          ),
                        ],
                      ),
                      hGap15,
                      CustomFormField(
                        stream: const Stream.empty(),
                        controller: _messageController,
                        onChanged: (value) {},
                        hint: context.tr.reason,
                      ),
                      hGap30,
                      ElevatedButton(
                        onPressed: _handleSend,
                        child: Text(context.tr.send),
                      ),
                      hGap40,
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
