// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_orders_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAllOrdersResponseModel _$GetAllOrdersResponseModelFromJson(
  Map<String, dynamic> json,
) => GetAllOrdersResponseModel(
  success: json['success'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : OrdersData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GetAllOrdersResponseModelToJson(
  GetAllOrdersResponseModel instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data,
};

OrdersData _$OrdersDataFromJson(Map<String, dynamic> json) => OrdersData(
  currentPage: (json['current_page'] as num?)?.toInt(),
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => OrdersModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  firstPageUrl: json['first_page_url'] as String?,
  from: (json['from'] as num?)?.toInt(),
  lastPage: (json['last_page'] as num?)?.toInt(),
  lastPageUrl: json['last_page_url'] as String?,
  links: (json['links'] as List<dynamic>?)
      ?.map((e) => PageLink.fromJson(e as Map<String, dynamic>))
      .toList(),
  nextPageUrl: json['next_page_url'] as String?,
  path: json['path'] as String?,
  perPage: (json['per_page'] as num?)?.toInt(),
  prevPageUrl: json['prev_page_url'] as String?,
  to: (json['to'] as num?)?.toInt(),
  total: (json['total'] as num?)?.toInt(),
);

Map<String, dynamic> _$OrdersDataToJson(OrdersData instance) =>
    <String, dynamic>{
      'current_page': instance.currentPage,
      'data': instance.data,
      'first_page_url': instance.firstPageUrl,
      'from': instance.from,
      'last_page': instance.lastPage,
      'last_page_url': instance.lastPageUrl,
      'links': instance.links,
      'next_page_url': instance.nextPageUrl,
      'path': instance.path,
      'per_page': instance.perPage,
      'prev_page_url': instance.prevPageUrl,
      'to': instance.to,
      'total': instance.total,
    };

OrdersModel _$OrdersModelFromJson(Map<String, dynamic> json) => OrdersModel(
  id: (json['id'] as num?)?.toInt(),
  orderNumber: (json['order_number'] as num?)?.toInt(),
  isPaid: (json['is_paid'] as num?)?.toInt(),
  isScheduled: (json['is_scheduled'] as num?)?.toInt(),
  startDate: json['start_date'] as String?,
  endDate: json['end_date'] as String?,
  serviceId: (json['service_id'] as num?)?.toInt(),
  branchId: (json['branch_id'] as num?)?.toInt(),
  technicianId: (json['technician_id'] as num?)?.toInt(),
  userId: (json['user_id'] as num?)?.toInt(),
  status: json['status'] as String?,
  type: json['type'] as String?,
  createdAt: json['created_at'] as String?,
  updatedAt: json['updated_at'] as String?,
  address: json['address'] as String?,
  user: json['user'] == null
      ? null
      : OrderUser.fromJson(json['user'] as Map<String, dynamic>),
  details: json['details'] == null
      ? null
      : OrderDetails.fromJson(json['details'] as Map<String, dynamic>),
  service: json['service'] == null
      ? null
      : OrderService.fromJson(json['service'] as Map<String, dynamic>),
  statusLabelAr: json['status_label_ar'] as String?,
  statusLabelEn: json['status_label_en'] as String?,
);

Map<String, dynamic> _$OrdersModelToJson(OrdersModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'order_number': instance.orderNumber,
      'is_paid': instance.isPaid,
      'is_scheduled': instance.isScheduled,
      'start_date': instance.startDate,
      'end_date': instance.endDate,
      'service_id': instance.serviceId,
      'branch_id': instance.branchId,
      'technician_id': instance.technicianId,
      'user_id': instance.userId,
      'status': instance.status,
      'type': instance.type,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'address': instance.address,
      'user': instance.user,
      'details': instance.details,
      'service': instance.service,
      'status_label_ar': instance.statusLabelAr,
      'status_label_en': instance.statusLabelEn,
    };

OrderUser _$OrderUserFromJson(Map<String, dynamic> json) => OrderUser(
  firstName: json['first_name'] as String?,
  lastName: json['last_name'] as String?,
  phone: json['phone'] as String?,
  avatar: json['avatar'] as String?,
  id: (json['id'] as num?)?.toInt(),
  address: json['address'] as String?,
  name: json['name'] as String?,
  location: json['location'] == null
      ? null
      : OrderUserLocation.fromJson(json['location'] as Map<String, dynamic>),
);

Map<String, dynamic> _$OrderUserToJson(OrderUser instance) => <String, dynamic>{
  'first_name': instance.firstName,
  'last_name': instance.lastName,
  'phone': instance.phone,
  'avatar': instance.avatar,
  'id': instance.id,
  'address': instance.address,
  'name': instance.name,
  'location': instance.location,
};

OrderUserLocation _$OrderUserLocationFromJson(Map<String, dynamic> json) =>
    OrderUserLocation(
      lat: (json['lat'] as num?)?.toDouble(),
      long: (json['long'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$OrderUserLocationToJson(OrderUserLocation instance) =>
    <String, dynamic>{'lat': instance.lat, 'long': instance.long};

OrderDetails _$OrderDetailsFromJson(Map<String, dynamic> json) => OrderDetails(
  id: (json['id'] as num?)?.toInt(),
  packageSubscriptionId: (json['package_subscription_id'] as num?)?.toInt(),
  orderId: (json['order_id'] as num?)?.toInt(),
  itemNumber: (json['item_number'] as num?)?.toInt(),
  pricePerService: json['price_per_service'] as String?,
  subTotalPrice: json['sub_total_price'] as String?,
  totalPrice: json['total_price'] as String?,
);

Map<String, dynamic> _$OrderDetailsToJson(OrderDetails instance) =>
    <String, dynamic>{
      'id': instance.id,
      'package_subscription_id': instance.packageSubscriptionId,
      'order_id': instance.orderId,
      'item_number': instance.itemNumber,
      'price_per_service': instance.pricePerService,
      'sub_total_price': instance.subTotalPrice,
      'total_price': instance.totalPrice,
    };

OrderService _$OrderServiceFromJson(Map<String, dynamic> json) => OrderService(
  nameAr: json['name_ar'] as String?,
  nameEn: json['name_en'] as String?,
  id: (json['id'] as num?)?.toInt(),
);

Map<String, dynamic> _$OrderServiceToJson(OrderService instance) =>
    <String, dynamic>{
      'name_ar': instance.nameAr,
      'name_en': instance.nameEn,
      'id': instance.id,
    };

PageLink _$PageLinkFromJson(Map<String, dynamic> json) => PageLink(
  url: json['url'] as String?,
  label: json['label'] as String?,
  active: json['active'] as bool?,
);

Map<String, dynamic> _$PageLinkToJson(PageLink instance) => <String, dynamic>{
  'url': instance.url,
  'label': instance.label,
  'active': instance.active,
};
