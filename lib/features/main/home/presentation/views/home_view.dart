import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora_provider/core/dependency_injection/injector.dart';
import 'package:taskora_provider/core/extensions/context_extensions.dart';
import 'package:taskora_provider/core/helpers/app_helper.dart';
import 'package:taskora_provider/core/router/routes.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';
import 'package:taskora_provider/features/main/home/data/models/order_model.dart';
import 'package:taskora_provider/features/main/home/presentation/cubits/statistics_cubit.dart';
import 'package:taskora_provider/features/main/home/presentation/cubits/statistics_state.dart';
import 'package:taskora_provider/features/main/home/presentation/widgets/home_with_no_order_widget.dart';
import 'package:taskora_provider/features/main/home/presentation/widgets/order_dialog.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  bool hasOrder = false;
  OrderModel? currentOrder;
  DateTime? selectedDate;
  TextEditingController dateController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Future.delayed(const Duration(seconds: 5), () {
    //   if (mounted) {
    //     _showOrderDialog(
    //       const OrderModel(
    //         customerName: "محمد سالم",
    //         phone: "+966 50 123 4567",
    //         address:
    //             "شارع الروضه، حي الياسمين، الرياض 13525، المملكة العربية السعودية",
    //         distance: 3.5,
    //         time: "10:00 AM",
    //         price: 50,
    //       ),
    //     );
    //   }
    // });
  }

  // void _showOrderDialog(OrderModel order) {
  //   showDialog(
  //     context: context,
  //     barrierDismissible: false,
  //     builder: (context) {
  //       return OrderDialog(
  //         order: order,
  //         onAccept: () {
  //           context.pop(true);
  //           setState(() {
  //             hasOrder = true;
  //             currentOrder = order;
  //           });
  //           context.pushNamed(Routes.orderDetails, arguments: currentOrder);
  //         },
  //         onReject: () {
  //           context.pop(true);
  //           setState(() {
  //             hasOrder = false;
  //             currentOrder = null;
  //           });
  //         },
  //         onSchedule: () {
  //           context.pop(true);
  //           pickDate(
  //             selectedDate: selectedDate ?? DateTime.now(),
  //             context: context,
  //             dateController: dateController,
  //           );
  //         },
  //       );
  //     },
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<StatisticsCubit>()..getStatistics(),
      child: Scaffold(
        body: hasOrder
            ? Center(
                child: Text(
                  "${context.tr.you_have_current_order_with}\t${currentOrder?.customerName ?? ""}",
                  style: CustomTextStyle.kTextStyleF18.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )
            : BlocBuilder<StatisticsCubit, StatisticsState>(
                builder: (context, state) {
                  return const HomeWithNoOrderWidget();
                },
              ),
      ),
    );
  }
}
