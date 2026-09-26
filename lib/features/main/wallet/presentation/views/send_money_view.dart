import 'package:country_code_picker/country_code_picker.dart';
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
import 'package:taskora_provider/features/main/wallet/presentation/cubits/transfer_money_cubit.dart';
import 'package:taskora_provider/features/main/wallet/presentation/views/send_money_dialog.dart';

/// Submits a withdrawal/transfer request from the technician's wallet
/// balance to a bank account number via `POST /wallets/transfer`. This is a
/// *request* only - it lands with an admin in the control panel, who is the
/// one that sends the money to the bank; the technician never transfers
/// directly.
class SendMoneyView extends StatefulWidget {
  const SendMoneyView({super.key});

  @override
  State<SendMoneyView> createState() => _SendMoneyViewState();
}

class _SendMoneyViewState extends State<SendMoneyView> {
  final _accountNumberController = TextEditingController();
  final _amountController = TextEditingController();
  final _notesController = TextEditingController();
  String _selectedCountryCode = '+966';

  // Obtained directly via DI rather than context.read<TransferMoneyCubit>(),
  // because this State's own context sits *above* the BlocProvider created
  // in build() (it's an ancestor, not a descendant) - reading it from here
  // throws ProviderNotFoundException. Owning the instance directly avoids
  // that lookup entirely; descendants (SendMoneyDialog) still resolve it
  // normally via the BlocProvider.value below.
  late final TransferMoneyCubit _transferMoneyCubit = di<TransferMoneyCubit>();

  @override
  void dispose() {
    _accountNumberController.dispose();
    _amountController.dispose();
    _notesController.dispose();
    _transferMoneyCubit.close();
    super.dispose();
  }

  void _handleSend() {
    final accountNumberDigits = _accountNumberController.text.trim();
    final amountText = _amountController.text.trim();

    if (accountNumberDigits.isEmpty || amountText.isEmpty) {
      context.defaultSnackBar(
        title: context.tr.error,
        description: context.tr.please_fill_all_fields,
      );
      return;
    }

    final amount = num.tryParse(amountText);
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
        value: _transferMoneyCubit,
        child: SendMoneyDialog(
          accountNumber: '$_selectedCountryCode$accountNumberDigits',
          amount: amount,
          notes: _notesController.text.trim().isEmpty
              ? null
              : _notesController.text.trim(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _transferMoneyCubit,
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
                        controller: _accountNumberController,
                        onChanged: (value) {},
                        hint: context.tr.account_number,
                        keyboardType: TextInputType.phone,
                        postIcon: CountryCodePicker(
                          initialSelection: 'SA',
                          headerTextStyle: CustomTextStyle.kTextStyleF16
                              .copyWith(fontWeight: FontWeight.bold),
                          favorite: const ['966', 'SA'],
                          onChanged: (code) {
                            setState(() {
                              _selectedCountryCode = code.dialCode ?? '+966';
                            });
                          },
                          onInit: (code) {
                            _selectedCountryCode = code?.dialCode ?? '+966';
                          },
                          textStyle: CustomTextStyle.kTextStyleF10,
                        ),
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
                        controller: _notesController,
                        onChanged: (value) {},
                        hint: context.tr.notes,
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
