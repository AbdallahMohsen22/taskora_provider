import 'package:json_annotation/json_annotation.dart';

part 'notifications_response_model.g.dart';

@JsonSerializable()
class NotificationsResponseModel {
  final bool? success;
  final String? message;
  final NotificationsData? data;

  NotificationsResponseModel({this.success, this.message, this.data});

  factory NotificationsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationsResponseModelToJson(this);
}

/// Laravel's standard paginated wrapper.
@JsonSerializable()
class NotificationsData {
  @JsonKey(name: 'current_page')
  final int? currentPage;

  final List<NotificationItem>? data;

  @JsonKey(name: 'next_page_url')
  final String? nextPageUrl;

  NotificationsData({this.currentPage, this.data, this.nextPageUrl});

  factory NotificationsData.fromJson(Map<String, dynamic> json) =>
      _$NotificationsDataFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationsDataToJson(this);
}

/// A Laravel DatabaseNotification row. The user-facing title/body and the
/// related order (if any) live inside the nested `data` payload, not at the
/// top level - `type` here is the PHP notification class name.
@JsonSerializable()
class NotificationItem {
  final String? id;
  final String? type;

  @JsonKey(name: 'read_at')
  final String? readAt;

  @JsonKey(name: 'created_at')
  final String? createdAt;

  final NotificationPayload? data;

  String get title => data?.title ?? '';

  String get displayBody => data?.message ?? '';

  int? get orderId => data?.orderId;

  NotificationItem({
    this.id,
    this.type,
    this.readAt,
    this.createdAt,
    this.data,
  });

  factory NotificationItem.fromJson(Map<String, dynamic> json) =>
      _$NotificationItemFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationItemToJson(this);
}

@JsonSerializable()
class NotificationPayload {
  @JsonKey(name: 'order_id')
  final int? orderId;

  @JsonKey(name: 'order_number')
  final int? orderNumber;

  final String? title;
  final String? message;
  final String? role;

  /// A short machine type, e.g. "order_created" (distinct from the PHP
  /// class name on the enclosing NotificationItem).
  final String? type;

  NotificationPayload({
    this.orderId,
    this.orderNumber,
    this.title,
    this.message,
    this.role,
    this.type,
  });

  factory NotificationPayload.fromJson(Map<String, dynamic> json) =>
      _$NotificationPayloadFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationPayloadToJson(this);
}
