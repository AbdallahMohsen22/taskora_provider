import 'package:json_annotation/json_annotation.dart';

part 'order_details_response_model.g.dart';

// The backend sends this as a number on some orders (e.g. `"accept_price": 1`)
// and as a string on others - a plain `as String?` cast throws when it's a
// number, which was aborting parsing of the whole order details response.
String? _stringFromJson(dynamic value) => value?.toString();

@JsonSerializable()
class OrderDetailsResponseModel {
  final bool? success;
  final String? message;
  final OrderDetailsData? data;

  OrderDetailsResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory OrderDetailsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$OrderDetailsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$OrderDetailsResponseModelToJson(this);
}

@JsonSerializable()
class OrderDetailsData {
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
  @JsonKey(name: 'order_details_attributes_value')
  final List<dynamic>? orderDetailsAttributesValue;
  final Service? service;
  @JsonKey(name: 'additional_services')
  final List<OrderDetailsAdditionalService>? additionalServices;
  final Branch? branch;
  final Technician? technician;
  final OrderDetails? details;
  final OrderDetailsUser? user;

  @JsonKey(name: 'postponed_date')
  final String? postponedDate;

  @JsonKey(name: 'postpone_reason')
  final String? postponeReason;

  @JsonKey(name: 'cancellation_reason')
  final String? cancellationReason;

  @JsonKey(name: 'status_label_ar')
  final String? statusLabelAr;

  @JsonKey(name: 'status_label_en')
  final String? statusLabelEn;

  OrderDetailsData({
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
    this.orderDetailsAttributesValue,
    this.service,
    this.additionalServices,
    this.branch,
    this.technician,
    this.details,
    this.user,
    this.postponedDate,
    this.postponeReason,
    this.cancellationReason,
    this.statusLabelAr,
    this.statusLabelEn,
  });

  factory OrderDetailsData.fromJson(Map<String, dynamic> json) =>
      _$OrderDetailsDataFromJson(json);

  Map<String, dynamic> toJson() => _$OrderDetailsDataToJson(this);
}

@JsonSerializable()
class Service {
  @JsonKey(name: 'name_ar')
  final String? nameAr;
  @JsonKey(name: 'name_en')
  final String? nameEn;
  final int? id;

  Service({
    this.nameAr,
    this.nameEn,
    this.id,
  });

  factory Service.fromJson(Map<String, dynamic> json) =>
      _$ServiceFromJson(json);

  Map<String, dynamic> toJson() => _$ServiceToJson(this);
}

@JsonSerializable()
class OrderDetailsAdditionalService {
  @JsonKey(name: 'name_ar')
  final String? nameAr;
  @JsonKey(name: 'name_en')
  final String? nameEn;
  final int? id;
  final OrderDetailsAdditionalServicePivot? pivot;

  OrderDetailsAdditionalService({
    this.nameAr,
    this.nameEn,
    this.id,
    this.pivot,
  });

  factory OrderDetailsAdditionalService.fromJson(Map<String, dynamic> json) =>
      _$OrderDetailsAdditionalServiceFromJson(json);

  Map<String, dynamic> toJson() => _$OrderDetailsAdditionalServiceToJson(this);
}

@JsonSerializable()
class OrderDetailsAdditionalServicePivot {
  @JsonKey(name: 'order_id')
  final int? orderId;
  @JsonKey(name: 'additional_service_id')
  final int? additionalServiceId;
  final int? quantity;
  @JsonKey(name: 'price_per_item', fromJson: _stringFromJson)
  final String? pricePerItem;

  OrderDetailsAdditionalServicePivot({
    this.orderId,
    this.additionalServiceId,
    this.quantity,
    this.pricePerItem,
  });

  factory OrderDetailsAdditionalServicePivot.fromJson(Map<String, dynamic> json) => _$OrderDetailsAdditionalServicePivotFromJson(json);

  Map<String, dynamic> toJson() => _$OrderDetailsAdditionalServicePivotToJson(this);
}

// @JsonSerializable()
// class Branch {
//   // Since branch is null in the JSON, we'll keep it minimal
//   final int? id;
//   final String? name;
//   final String? address;
//
//   Branch({
//     this.id,
//     this.name,
//     this.address,
//   });
//
//   factory Branch.fromJson(Map<String, dynamic> json) => _$BranchFromJson(json);
//
//   Map<String, dynamic> toJson() => _$BranchToJson(this);
// }
//
// @JsonSerializable()
// class Technician {
//   // Since technician is null in the JSON, we'll keep it minimal
//   final int? id;
//   final String? name;
//   final String? email;
//
//   Technician({
//     this.id,
//     this.name,
//     this.email,
//   });
//
//   factory Technician.fromJson(Map<String, dynamic> json) =>
//       _$TechnicianFromJson(json);
//
//   Map<String, dynamic> toJson() => _$TechnicianToJson(this);
// }

@JsonSerializable()
class OrderDetails {
  final int? id;
  @JsonKey(name: 'item_number')
  final int? itemNumber;
  @JsonKey(name: 'discount_value')
  final double? discountValue;
  @JsonKey(name: 'added_value')
  final double? addedValue;
  @JsonKey(name: 'price_per_service', fromJson: _stringFromJson)
  final String? pricePerService;
  @JsonKey(name: 'sub_total_price', fromJson: _stringFromJson)
  final String? subTotalPrice;
  @JsonKey(name: 'total_price', fromJson: _stringFromJson)
  final String? totalPrice;
  @JsonKey(name: 'accept_price', fromJson: _stringFromJson)
  final String? acceptPrice;
  @JsonKey(name: 'payment_method')
  final String? paymentMethod;
  @JsonKey(name: 'order_id')
  final int? orderId;

  OrderDetails({
    this.id,
    this.itemNumber,
    this.discountValue,
    this.addedValue,
    this.pricePerService,
    this.subTotalPrice,
    this.totalPrice,
    this.acceptPrice,
    this.paymentMethod,
    this.orderId,
  });

  factory OrderDetails.fromJson(Map<String, dynamic> json) =>
      _$OrderDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$OrderDetailsToJson(this);
}


@JsonSerializable()
class Branch {
  @JsonKey(name: 'name_ar')
  final String? nameAr;
  @JsonKey(name: 'name_en')
  final String? nameEn;
  final int? id;

  Branch({
    this.nameAr,
    this.nameEn,
    this.id,
  });

  factory Branch.fromJson(Map<String, dynamic> json) => _$BranchFromJson(json);

  Map<String, dynamic> toJson() => _$BranchToJson(this);
}

@JsonSerializable()
class Technician {
  @JsonKey(name: 'first_name')
  final String? firstName;
  @JsonKey(name: 'last_name')
  final String? lastName;
  final int? id;

  Technician({
    this.firstName,
    this.lastName,
    this.id,
  });

  factory Technician.fromJson(Map<String, dynamic> json) =>
      _$TechnicianFromJson(json);

  Map<String, dynamic> toJson() => _$TechnicianToJson(this);
}

@JsonSerializable()
class OrderDetailsUser {
  @JsonKey(name: 'first_name')
  final String? firstName;
  @JsonKey(name: 'last_name')
  final String? lastName;
  final String? phone;
  final String? avatar;
  final String? address;
  final OrderDetailsUserLocation? location;
  final int? id;
  final String? name;

  OrderDetailsUser({
    this.firstName,
    this.lastName,
    this.phone,
    this.avatar,
    this.address,
    this.location,
    this.id,
    this.name,
  });

  factory OrderDetailsUser.fromJson(Map<String, dynamic> json) =>
      _$OrderDetailsUserFromJson(json);

  Map<String, dynamic> toJson() => _$OrderDetailsUserToJson(this);
}

@JsonSerializable()
class OrderDetailsUserLocation {
  final double? lat;
  final double? long;

  OrderDetailsUserLocation({
    this.lat,
    this.long,
  });

  factory OrderDetailsUserLocation.fromJson(Map<String, dynamic> json) =>
      _$OrderDetailsUserLocationFromJson(json);

  Map<String, dynamic> toJson() => _$OrderDetailsUserLocationToJson(this);
}
