import 'dart:io';

class UpdateProfileRequestModel {
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? phone;
  final File? avatar;

  UpdateProfileRequestModel({
    this.firstName,
    this.lastName,
    this.email,
    this.phone,
    this.avatar,
  });

  /// Creates a FormData map from the model for API submission
  /// Based on Postman form-data structure:
  /// - first_name, last_name, email, phone (text fields)
  /// - avatar (file)
  /// - _method = "put" (method override)
  Map<String, dynamic> toFormData() {
    final formData = <String, dynamic>{
      '_method': 'put', // Method override for PUT via POST
    };

    if (firstName != null && firstName!.isNotEmpty) {
      formData['first_name'] = firstName!;
    }

    if (lastName != null && lastName!.isNotEmpty) {
      formData['last_name'] = lastName!;
    }

    if (email != null && email!.isNotEmpty) {
      formData['email'] = email!;
    }

    if (phone != null && phone!.isNotEmpty) {
      formData['phone'] = phone!;
    }

    // Note: avatar file will be added separately in the repository
    return formData;
  }
}


