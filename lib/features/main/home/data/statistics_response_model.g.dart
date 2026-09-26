// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'statistics_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StatisticsResponseModel _$StatisticsResponseModelFromJson(
  Map<String, dynamic> json,
) => StatisticsResponseModel(
  success: json['success'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : StatisticsData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$StatisticsResponseModelToJson(
  StatisticsResponseModel instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data,
};

StatisticsData _$StatisticsDataFromJson(Map<String, dynamic> json) =>
    StatisticsData(
      orders: json['orders'] == null
          ? null
          : OrdersStatistics.fromJson(json['orders'] as Map<String, dynamic>),
      reviews: json['reviews'] == null
          ? null
          : ReviewsStatistics.fromJson(json['reviews'] as Map<String, dynamic>),
      balance: _stringFromJson(json['balance']),
    );

Map<String, dynamic> _$StatisticsDataToJson(StatisticsData instance) =>
    <String, dynamic>{
      'orders': instance.orders,
      'reviews': instance.reviews,
      'balance': instance.balance,
    };

OrdersStatistics _$OrdersStatisticsFromJson(Map<String, dynamic> json) =>
    OrdersStatistics(
      totalOrders: _intFromJson(json['total_orders']),
      pendingOrders: _intFromJson(json['pending_orders']),
      completedOrders: _intFromJson(json['completed_orders']),
      canceledOrders: _intFromJson(json['canceled_orders']),
      availableActions: (json['available_actions'] as List<dynamic>?)
          ?.map(
            (e) =>
                StatisticsAvailableAction.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      canAccept: json['can_accept'] as bool?,
      canStartTrip: json['can_start_trip'] as bool?,
      canSetPrice: json['can_set_price'] as bool?,
      canComplete: json['can_complete'] as bool?,
      canCancel: json['can_cancel'] as bool?,
      canPostpone: json['can_postpone'] as bool?,
      statusLabelAr: json['status_label_ar'] as String?,
      statusLabelEn: json['status_label_en'] as String?,
    );

Map<String, dynamic> _$OrdersStatisticsToJson(OrdersStatistics instance) =>
    <String, dynamic>{
      'total_orders': instance.totalOrders,
      'pending_orders': instance.pendingOrders,
      'completed_orders': instance.completedOrders,
      'canceled_orders': instance.canceledOrders,
      'available_actions': instance.availableActions,
      'can_accept': instance.canAccept,
      'can_start_trip': instance.canStartTrip,
      'can_set_price': instance.canSetPrice,
      'can_complete': instance.canComplete,
      'can_cancel': instance.canCancel,
      'can_postpone': instance.canPostpone,
      'status_label_ar': instance.statusLabelAr,
      'status_label_en': instance.statusLabelEn,
    };

StatisticsAvailableAction _$StatisticsAvailableActionFromJson(
  Map<String, dynamic> json,
) => StatisticsAvailableAction(
  key: json['key'] as String?,
  status: json['status'] as String?,
  label: json['label'] as String?,
  labelEn: json['label_en'] as String?,
  method: json['method'] as String?,
  endpoint: json['endpoint'] as String?,
);

Map<String, dynamic> _$StatisticsAvailableActionToJson(
  StatisticsAvailableAction instance,
) => <String, dynamic>{
  'key': instance.key,
  'status': instance.status,
  'label': instance.label,
  'label_en': instance.labelEn,
  'method': instance.method,
  'endpoint': instance.endpoint,
};

ReviewsStatistics _$ReviewsStatisticsFromJson(Map<String, dynamic> json) =>
    ReviewsStatistics(
      reviewsCount: (json['reviews_count'] as num?)?.toInt(),
      averageRating: json['average_rating'] as String?,
    );

Map<String, dynamic> _$ReviewsStatisticsToJson(ReviewsStatistics instance) =>
    <String, dynamic>{
      'reviews_count': instance.reviewsCount,
      'average_rating': instance.averageRating,
    };
