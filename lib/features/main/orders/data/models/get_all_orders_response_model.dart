import 'package:json_annotation/json_annotation.dart';

part 'get_all_orders_response_model.g.dart';

@JsonSerializable()
class GetAllOrdersResponseModel {
  final bool? success;
  final String? message;
  final OrdersData? data;

  GetAllOrdersResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory GetAllOrdersResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GetAllOrdersResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllOrdersResponseModelToJson(this);
}

@JsonSerializable()
class OrdersData {
  @JsonKey(name: 'current_page')
  final int? currentPage;

  final List<OrdersModel>? data;

  @JsonKey(name: 'first_page_url')
  final String? firstPageUrl;

  final int? from;

  @JsonKey(name: 'last_page')
  final int? lastPage;

  @JsonKey(name: 'last_page_url')
  final String? lastPageUrl;

  final List<PageLink>? links;

  @JsonKey(name: 'next_page_url')
  final String? nextPageUrl;

  final String? path;

  @JsonKey(name: 'per_page')
  final int? perPage;

  @JsonKey(name: 'prev_page_url')
  final String? prevPageUrl;

  final int? to;
  final int? total;

  OrdersData({
    this.currentPage,
    this.data,
    this.firstPageUrl,
    this.from,
    this.lastPage,
    this.lastPageUrl,
    this.links,
    this.nextPageUrl,
    this.path,
    this.perPage,
    this.prevPageUrl,
    this.to,
    this.total,
  });

  factory OrdersData.fromJson(Map<String, dynamic> json) =>
      _$OrdersDataFromJson(json);

  Map<String, dynamic> toJson() => _$OrdersDataToJson(this);
}

@JsonSerializable()
class OrdersModel {
  final int? id;

  @JsonKey(name: 'order_number')
  final int? orderNumber;

  @JsonKey(name: 'is_paid')
  final int? isPaid;

  @JsonKey(name: 'is_scheduled')
  final int? isScheduled;

  @JsonKey(name: 'start_date')
  final String? startDate;

  @JsonKey(name: 'end_date')
  final String? endDate;

  @JsonKey(name: 'service_id')
  final int? serviceId;

  @JsonKey(name: 'branch_id')
  final int? branchId;

  @JsonKey(name: 'technician_id')
  final int? technicianId;

  @JsonKey(name: 'user_id')
  final int? userId;

  final String? status;
  final String? type;

  @JsonKey(name: 'created_at')
  final String? createdAt;

  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  final String? address;

  final OrderUser? user;
  final OrderDetails? details;
  final OrderService? service;

  @JsonKey(name: 'status_label_ar')
  final String? statusLabelAr;

  @JsonKey(name: 'status_label_en')
  final String? statusLabelEn;

  OrdersModel({
    this.id,
    this.orderNumber,
    this.isPaid,
    this.isScheduled,
    this.startDate,
    this.endDate,
    this.serviceId,
    this.branchId,
    this.technicianId,
    this.userId,
    this.status,
    this.type,
    this.createdAt,
    this.updatedAt,
    this.address,
    this.user,
    this.details,
    this.service,
    this.statusLabelAr,
    this.statusLabelEn,
  });

  factory OrdersModel.fromJson(Map<String, dynamic> json) =>
      _$OrdersModelFromJson(json);

  Map<String, dynamic> toJson() => _$OrdersModelToJson(this);
}

@JsonSerializable()
class OrderUser {
  @JsonKey(name: 'first_name')
  final String? firstName;

  @JsonKey(name: 'last_name')
  final String? lastName;

  final String? phone;
  final String? avatar;
  final int? id;
  final String? address;
  final String? name;
  final OrderUserLocation? location;

  OrderUser({
    this.firstName,
    this.lastName,
    this.phone,
    this.avatar,
    this.id,
    this.address,
    this.name,
    this.location,
  });

  factory OrderUser.fromJson(Map<String, dynamic> json) =>
      _$OrderUserFromJson(json);

  Map<String, dynamic> toJson() => _$OrderUserToJson(this);
}

@JsonSerializable()
class OrderUserLocation {
  final double? lat;
  final double? long;

  OrderUserLocation({
    this.lat,
    this.long,
  });

  factory OrderUserLocation.fromJson(Map<String, dynamic> json) =>
      _$OrderUserLocationFromJson(json);

  Map<String, dynamic> toJson() => _$OrderUserLocationToJson(this);
}

@JsonSerializable()
class OrderDetails {
  final int? id;

  @JsonKey(name: 'package_subscription_id')
  final int? packageSubscriptionId;

  @JsonKey(name: 'order_id')
  final int? orderId;

  @JsonKey(name: 'item_number')
  final int? itemNumber;

  @JsonKey(name: 'price_per_service')
  final String? pricePerService;

  @JsonKey(name: 'sub_total_price')
  final String? subTotalPrice;

  @JsonKey(name: 'total_price')
  final String? totalPrice;

  OrderDetails({
    this.id,
    this.packageSubscriptionId,
    this.orderId,
    this.itemNumber,
    this.pricePerService,
    this.subTotalPrice,
    this.totalPrice,
  });

  factory OrderDetails.fromJson(Map<String, dynamic> json) =>
      _$OrderDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$OrderDetailsToJson(this);
}

@JsonSerializable()
class OrderService {
  @JsonKey(name: 'name_ar')
  final String? nameAr;

  @JsonKey(name: 'name_en')
  final String? nameEn;

  final int? id;

  OrderService({
    this.nameAr,
    this.nameEn,
    this.id,
  });

  factory OrderService.fromJson(Map<String, dynamic> json) =>
      _$OrderServiceFromJson(json);

  Map<String, dynamic> toJson() => _$OrderServiceToJson(this);
}

@JsonSerializable()
class PageLink {
  final String? url;
  final String? label;
  final bool? active;

  PageLink({
    this.url,
    this.label,
    this.active,
  });

  factory PageLink.fromJson(Map<String, dynamic> json) =>
      _$PageLinkFromJson(json);

  Map<String, dynamic> toJson() => _$PageLinkToJson(this);
}
