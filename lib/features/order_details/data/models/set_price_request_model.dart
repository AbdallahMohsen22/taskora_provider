import 'dart:io';

class SetPriceRequestModel {
  final String? servicePrice;


  SetPriceRequestModel({
    this.servicePrice,

  });

  /// Creates a FormData map from the model for API submission
  /// Based on Postman form-data structure:
  /// - service_price
  /// - _method = "patch" (method override)
  Map<String, dynamic> toFormData() {
    final formData = <String, dynamic>{
      '_method': 'patch', // Method override for patch via POST
    };

    if (servicePrice != null && servicePrice!.isNotEmpty) {
      formData['service_price'] = servicePrice!;
    }


    // Note: avatar file will be added separately in the repository
    return formData;
  }
}
