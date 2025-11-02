part of 'about_cubit.dart';

abstract class AboutState {}

class AboutInitial extends AboutState {}

class AboutLoading extends AboutState {}

class AboutLoaded extends AboutState {
  final AboutEntity aboutData;

  AboutLoaded(this.aboutData);
}

class AboutError extends AboutState {
  final String message;

  AboutError(this.message);
}
