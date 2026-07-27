import 'package:taskora_provider/features/main/orders/data/models/get_all_orders_response_model.dart';

class AuthArgs {
  AuthArgs({this.email, this.phone});

  final String? email;
  final String? phone;
}

class OrderDetailsArgs {
  OrderDetailsArgs({required this.orderId, this.user});

  final int orderId;
  final OrderUser? user;
}
