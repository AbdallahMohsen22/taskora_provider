// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'statistics_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StatisticsResponseModel _$StatisticsResponseModelFromJson(
        Map<String, dynamic> json) =>
    StatisticsResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : StatisticsData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$StatisticsResponseModelToJson(
        StatisticsResponseModel instance) =>
    <String, dynamic>{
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
      balance: json['balance'] as String?,
    );

Map<String, dynamic> _$StatisticsDataToJson(StatisticsData instance) =>
    <String, dynamic>{
      'orders': instance.orders,
      'reviews': instance.reviews,
      'balance': instance.balance,
    };

OrdersStatistics _$OrdersStatisticsFromJson(Map<String, dynamic> json) =>
    OrdersStatistics(
      totalOrders: (json['total_orders'] as num?)?.toInt(),
      pendingOrders: (json['pending_orders'] as num?)?.toInt(),
      completedOrders: (json['completed_orders'] as num?)?.toInt(),
      canceledOrders: (json['canceled_orders'] as num?)?.toInt(),
    );

Map<String, dynamic> _$OrdersStatisticsToJson(OrdersStatistics instance) =>
    <String, dynamic>{
      'total_orders': instance.totalOrders,
      'pending_orders': instance.pendingOrders,
      'completed_orders': instance.completedOrders,
      'canceled_orders': instance.canceledOrders,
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
