import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'validation_event.dart';
part 'validation_state.dart';

class ValidationBloc extends Bloc<ValidationEvent, ValidationState> {
  ValidationBloc() : super(ValidationInitial()) {
    on<LoginButtonPressedEvent>(loginButtonPressedEvent);
    on<LogoutButtonPressedEvent>(logoutButtonPressedEvent);
    on<SignUpButtonPressedEvent>(signUpButtonPressedEvent);
  }

  FutureOr<void> loginButtonPressedEvent(
    LoginButtonPressedEvent event,
    Emitter<ValidationState> emit,
  ) async {
    if (event.email.isEmpty || event.password.length < 6) {
      return emit(FailureState(error: 'Invalid Credential'));
    }
    emit(LoadingState());
    await Future.delayed(Duration(seconds: 2));
    emit(
      SuccessLoginState(
        email: event.email,
        password: event.password,
        successMessage: "Login Successful",
      ),
    );
  }

  FutureOr<void> signUpButtonPressedEvent(
    SignUpButtonPressedEvent event,
    Emitter<ValidationState> emit,
  ) async {
    if (event.name.isEmpty ||
        event.phoneNumber.isEmpty ||
        event.email.isEmpty ||
        event.password.isEmpty ||
        event.confirmPassword.isEmpty) {
      return emit(FailureState(error: "All fields are required"));
    } else if (event.phoneNumber.length != 10) {
      return emit(FailureState(error: "Enter a valid mobile no."));
    } else if (event.password.length < 6 || event.confirmPassword.length < 6) {
      return emit(FailureState(error: "Password must contain 6 characters"));
    } else if (event.password != event.confirmPassword) {
      return emit(FailureState(error: "Password does not match"));
    }
    emit(LoadingState());
    await Future.delayed(Duration(seconds: 2));
    emit(
      SuccessSignupState(
        name: event.name,
        phoneNumber: event.phoneNumber,
        email: event.email,
        password: event.password,
        confirmPassword: event.confirmPassword,
        successMessage: "Sign up Successfully",
      ),
    );
  }

  FutureOr<void> logoutButtonPressedEvent(
    LogoutButtonPressedEvent event,
    Emitter<ValidationState> emit,
  ) async {
    emit(LoadingState());
    await Future.delayed(Duration(seconds: 2));
    emit(ValidationInitial());
  }

  @override
  void onChange(Change<ValidationState> change) {
    // TODO: implement onChange
    super.onChange(change);
    // print("change - $change");
  }
}
