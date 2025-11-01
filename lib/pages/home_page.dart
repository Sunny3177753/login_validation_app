import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_field_form/custom_widgets/custom_widget.dart';
import 'package:login_field_form/pages/login_page.dart';

import '../bloc/validation_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final validationBloc = BlocProvider.of<ValidationBloc>(context);
    return Scaffold(
      appBar: AppBar(title: const Text("HomePage"), centerTitle: true),
      body: BlocConsumer<ValidationBloc, ValidationState>(
        bloc: validationBloc,
        listener: (context, state) {
          if (state is ValidationInitial) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => LoginPage()),
            );
          }
        },
        builder: (context, state) {
          if (state is LoadingState) {
            return Center(child: CircularProgressIndicator());
          }
          if (state is SuccessLoginState) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Email: ${state.email}"),
                  Text("Password: ${state.password}"),
                  const SizedBox(height: 50),
                  UIHelper.customElevatedButton(
                    onPressed: () {
                      validationBloc.add(LogoutButtonPressedEvent());
                    },
                    buttonName: 'Log out',
                    context: context,
                  ),
                ],
              ),
            );
          } else if (state is SuccessSignupState) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Name: ${state.name}",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  Text(
                    "Phone No.: ${state.phoneNumber}",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  Text(
                    "Email: ${state.email}",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  Text(
                    "Password: ${state.password}",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 50),
                  UIHelper.customElevatedButton(
                    onPressed: () {
                      validationBloc.add(LogoutButtonPressedEvent());
                    },
                    buttonName: 'Log out',
                    context: context,
                  ),
                ],
              ),
            );
          }
          return SizedBox(child: Center(child: Text("Something went wrong")));
        },
      ),
    );
  }
}
