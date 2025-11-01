part of 'validation_bloc.dart';

@immutable
sealed class ValidationState {}

final class ValidationInitial extends ValidationState {
  bool isDark;
  ValidationInitial({this.isDark = false});
}

final class LoadingState extends ValidationState {}

final class FailureState extends ValidationState {
  final String error;
  FailureState({required this.error});
}

final class SuccessLoginState extends ValidationState {
  final String email;
  final String password;
  final String successMessage;
  SuccessLoginState({
    required this.email,
    required this.password,
    required this.successMessage,
  });
}

final class SuccessSignupState extends ValidationState {
  final String name;
  final String phoneNumber;
  final String email;
  final String password;
  final String confirmPassword;
  final String successMessage;
  SuccessSignupState({
    required this.name,
    required this.phoneNumber,
    required this.email,
    required this.password,
    required this.confirmPassword,
    required this.successMessage,
  });
}
