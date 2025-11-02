import 'package:json_annotation/json_annotation.dart';

part 'statistics_response_model.g.dart';

@JsonSerializable()
class StatisticsResponseModel {
  final bool? success;
  final String? message;
  final StatisticsData? data;

  StatisticsResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory StatisticsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$StatisticsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$StatisticsResponseModelToJson(this);
}

@JsonSerializable()
class StatisticsData {
  final OrdersStatistics? orders;
  final ReviewsStatistics? reviews;
  final String? balance;

  StatisticsData({
    this.orders,
    this.reviews,
    this.balance,
  });

  factory StatisticsData.fromJson(Map<String, dynamic> json) =>
      _$StatisticsDataFromJson(json);

  Map<String, dynamic> toJson() => _$StatisticsDataToJson(this);
}

@JsonSerializable()
class OrdersStatistics {
  @JsonKey(name: 'total_orders')
  final int? totalOrders;

  @JsonKey(name: 'pending_orders')
  final int? pendingOrders;

  @JsonKey(name: 'completed_orders')
  final int? completedOrders;

  @JsonKey(name: 'canceled_orders')
  final int? canceledOrders;

  OrdersStatistics({
    this.totalOrders,
    this.pendingOrders,
    this.completedOrders,
    this.canceledOrders,
  });

  factory OrdersStatistics.fromJson(Map<String, dynamic> json) =>
      _$OrdersStatisticsFromJson(json);

  Map<String, dynamic> toJson() => _$OrdersStatisticsToJson(this);
}

@JsonSerializable()
class ReviewsStatistics {
  @JsonKey(name: 'reviews_count')
  final int? reviewsCount;

  @JsonKey(name: 'average_rating')
  final String? averageRating;

  ReviewsStatistics({
    this.reviewsCount,
    this.averageRating,
  });

  factory ReviewsStatistics.fromJson(Map<String, dynamic> json) =>
      _$ReviewsStatisticsFromJson(json);

  Map<String, dynamic> toJson() => _$ReviewsStatisticsToJson(this);
}
