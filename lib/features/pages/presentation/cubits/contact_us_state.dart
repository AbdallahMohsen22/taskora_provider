part of 'contact_us_cubit.dart';

abstract class ContactUsState {}

class ContactUsInitial extends ContactUsState {}

class ContactUsLoading extends ContactUsState {}

class ContactUsLoaded extends ContactUsState {
  final ContactUsEntity contactUsData;

  ContactUsLoaded(this.contactUsData);
}

class ContactUsError extends ContactUsState {
  final String message;

  ContactUsError(this.message);
}
