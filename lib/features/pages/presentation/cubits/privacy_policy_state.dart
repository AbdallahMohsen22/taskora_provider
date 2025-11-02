part of 'privacy_policy_cubit.dart';

abstract class PrivacyPolicyState {}

class PrivacyPolicyInitial extends PrivacyPolicyState {}

class PrivacyPolicyLoading extends PrivacyPolicyState {}

class PrivacyPolicyLoaded extends PrivacyPolicyState {
  final PrivacyPolicyEntity privacyPolicyData;

  PrivacyPolicyLoaded(this.privacyPolicyData);
}

class PrivacyPolicyError extends PrivacyPolicyState {
  final String message;

  PrivacyPolicyError(this.message);
}
