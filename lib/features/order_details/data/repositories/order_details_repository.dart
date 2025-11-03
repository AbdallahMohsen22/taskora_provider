import 'package:taskora_provider/core/service/api_client.dart';
import 'package:taskora_provider/features/order_details/data/models/order_details_response_model.dart';

class OrderDetailsRepository {
  const OrderDetailsRepository(this._apiClient);

  final ApiClient _apiClient;

  Future<OrderDetailsResponseModel> getOrderDetails(int orderId) async {
    return _apiClient.orderDetails(orderId);
  }
}
