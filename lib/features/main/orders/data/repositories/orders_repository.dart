import 'package:dio/dio.dart';
import 'package:taskora_provider/core/service/api_client.dart';
import 'package:taskora_provider/features/main/orders/data/models/get_all_orders_response_model.dart';
import 'package:taskora_provider/features/main/orders/data/models/schedule_order_request_model.dart';
import 'package:taskora_provider/features/main/orders/data/models/schedule_order_response_model.dart';

class OrdersRepository {
  const OrdersRepository(this._apiClient, this._dio);

  final ApiClient _apiClient;
  final Dio _dio;

  Future<GetAllOrdersResponseModel> getAllOrders({int? page}) async {
    return _apiClient.getAllOrders(page);
  }

  Future<ScheduleOrderResponseModel> scheduleOrder(
    ScheduleOrderRequestModel request,
  ) async {
    // Create FormData for the API request
    final formData = FormData.fromMap(request.toFormData());
    
    // Make the request directly using Dio since Retrofit doesn't handle dynamic nested form-data well
    final response = await _dio.post(
      'v1/subscriptions/orders/schedule',
      data: formData,
      options: Options(
        contentType: 'multipart/form-data',
      ),
    );
    
    return ScheduleOrderResponseModel.fromJson(response.data);
  }
}
