import 'package:json_annotation/json_annotation.dart';

part 'statistics_response_model.g.dart';

int? _intFromJson(dynamic value) {
  if (value == null) return null;
  if (value is int) return value;
  if (value is double) return value.toInt();
  if (value is String) return int.tryParse(value);
  return null;
}

String? _stringFromJson(dynamic value) => value?.toString();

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

  /// The backend sends this as a raw number (`"balance": 1050`) - a plain
  /// `as String?` cast throws on that, which previously aborted parsing of
  /// the whole StatisticsData object (including orders/pending/completed
  /// counts) before any of those fields were ever read, so every tile fell
  /// back to zero, not just balance.
  @JsonKey(fromJson: _stringFromJson)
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
  /// The backend sends these as either an int (`total_orders`) or a numeric
  /// string (`pending_orders`, `completed_orders`, `canceled_orders`) - the
  /// strict `int?` typing previously used here threw on the string fields,
  /// which is why the UI always fell back to zeros.
  @JsonKey(name: 'total_orders', fromJson: _intFromJson)
  final int? totalOrders;

  @JsonKey(name: 'pending_orders', fromJson: _intFromJson)
  final int? pendingOrders;

  @JsonKey(name: 'completed_orders', fromJson: _intFromJson)
  final int? completedOrders;

  @JsonKey(name: 'canceled_orders', fromJson: _intFromJson)
  final int? canceledOrders;

  @JsonKey(name: 'available_actions')
  final List<StatisticsAvailableAction>? availableActions;

  @JsonKey(name: 'can_accept')
  final bool? canAccept;

  @JsonKey(name: 'can_start_trip')
  final bool? canStartTrip;

  @JsonKey(name: 'can_set_price')
  final bool? canSetPrice;

  @JsonKey(name: 'can_complete')
  final bool? canComplete;

  @JsonKey(name: 'can_cancel')
  final bool? canCancel;

  @JsonKey(name: 'can_postpone')
  final bool? canPostpone;

  @JsonKey(name: 'status_label_ar')
  final String? statusLabelAr;

  @JsonKey(name: 'status_label_en')
  final String? statusLabelEn;

  OrdersStatistics({
    this.totalOrders,
    this.pendingOrders,
    this.completedOrders,
    this.canceledOrders,
    this.availableActions,
    this.canAccept,
    this.canStartTrip,
    this.canSetPrice,
    this.canComplete,
    this.canCancel,
    this.canPostpone,
    this.statusLabelAr,
    this.statusLabelEn,
  });

  factory OrdersStatistics.fromJson(Map<String, dynamic> json) =>
      _$OrdersStatisticsFromJson(json);

  Map<String, dynamic> toJson() => _$OrdersStatisticsToJson(this);
}

@JsonSerializable()
class StatisticsAvailableAction {
  final String? key;
  final String? status;
  final String? label;

  @JsonKey(name: 'label_en')
  final String? labelEn;

  final String? method;
  final String? endpoint;

  StatisticsAvailableAction({
    this.key,
    this.status,
    this.label,
    this.labelEn,
    this.method,
    this.endpoint,
  });

  factory StatisticsAvailableAction.fromJson(Map<String, dynamic> json) =>
      _$StatisticsAvailableActionFromJson(json);

  Map<String, dynamic> toJson() => _$StatisticsAvailableActionToJson(this);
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
