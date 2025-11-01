part of 'validation_bloc.dart';

@immutable
sealed class ValidationEvent {}

final class LoginButtonPressedEvent extends ValidationEvent {
  final String email;
  final String password;
  LoginButtonPressedEvent({required this.email, required this.password});
}

final class LogoutButtonPressedEvent extends ValidationEvent {}

final class SignUpButtonPressedEvent extends ValidationEvent {
  final String name;
  final String phoneNumber;
  final String email;
  final String password;
  final String confirmPassword;
  SignUpButtonPressedEvent({
    required this.name,
    required this.phoneNumber,
    required this.email,
    required this.password,
    required this.confirmPassword,
  });
}
