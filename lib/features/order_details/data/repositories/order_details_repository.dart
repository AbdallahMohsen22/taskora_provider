import 'package:dio/dio.dart';
import 'package:taskora_provider/core/constants/api_constants.dart';
import 'package:taskora_provider/core/service/api_client.dart';
import 'package:taskora_provider/features/order_details/data/models/cancel_order_request_model.dart';
import 'package:taskora_provider/features/order_details/data/models/change_status_response_model.dart';
import 'package:taskora_provider/features/order_details/data/models/order_details_response_model.dart';
import 'package:taskora_provider/features/order_details/data/models/postpone_order_request_model.dart';
import 'package:taskora_provider/features/order_details/data/models/set_price_request_model.dart';
import 'package:taskora_provider/features/order_details/data/models/set_price_response_model.dart';

class OrderDetailsRepository {
  const OrderDetailsRepository(this._apiClient, this._dio);

  final ApiClient _apiClient;
  final Dio _dio;

  Future<OrderDetailsResponseModel> getOrderDetails(int orderId) async {
    return _apiClient.orderDetails(orderId);
  }

  /// orderStatus >>> accepted, on_the_way, completed
  Future<ChangeStatusResponseModel> changeStatus(
    int orderId,
    String orderStatus,
  ) async {
    return _apiClient.changeStatus(orderId, orderStatus);
  }

  Future<ChangeStatusResponseModel> postponeOrder(
    int orderId, {
    required String postponedDate,
    required String reason,
  }) async {
    return _apiClient.postponeOrder(
      orderId,
      PostponeOrderRequestModel(postponedDate: postponedDate, reason: reason),
    );
  }

  Future<ChangeStatusResponseModel> cancelOrder(
    int orderId, {
    required String reason,
  }) async {
    return _apiClient.cancelOrder(
      orderId,
      CancelOrderRequestModel(reason: reason),
    );
  }

  Future<SetPriceResponseModel> setPrice(
    int orderId,
    SetPriceRequestModel requestModel,
  ) async {
    // Create FormData for multipart/form-data request
    final formDataMap = requestModel.toFormData();
    final formData = FormData.fromMap(formDataMap);

    // Make the request directly using Dio since we need multipart/form-data
    final endpoint = ApiConstants.setPriceEndPoint.replaceAll(
      '{orderId}',
      orderId.toString(),
    );
    final response = await _dio.post(
      endpoint,
      data: formData,
      options: Options(
        contentType: 'multipart/form-data',
      ),
    );

    return SetPriceResponseModel.fromJson(response.data);
  }
}
