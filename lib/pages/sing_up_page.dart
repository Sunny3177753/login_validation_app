import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_field_form/custom_widgets/custom_widget.dart';
import 'package:login_field_form/pages/home_page.dart';

import '../bloc/validation_bloc.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    final ValidationBloc validationBloc = BlocProvider.of<ValidationBloc>(
      context,
    );
    return Scaffold(
      appBar: AppBar(title: const Text('SignUp Screen'), centerTitle: true),
      body: Center(
        child: BlocConsumer<ValidationBloc, ValidationState>(
          bloc: validationBloc,
          listenWhen: (previous, current) =>
              current is FailureState || current is SuccessSignupState,
          buildWhen: (previous, current) =>
              current is! SuccessSignupState && current is! FailureState,
          listener: (context, state) {
            if (state is FailureState) {
              ScaffoldMessenger.of(context).showSnackBar(
                UIHelper.customSnackBar(message: state.error, isError: true),
              );
            } else if (state is SuccessSignupState) {
              ScaffoldMessenger.of(context).showSnackBar(
                UIHelper.customSnackBar(
                  message: state.successMessage,
                  isError: false,
                ),
              );
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => HomePage()),
              );
            }
          },
          builder: (context, state) {
            if (state is LoadingState) {
              return CircularProgressIndicator();
            }
            return SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  UIHelper.customTextField(
                    controller: nameController,
                    labelText: 'Name*',
                    hintText: 'Enter your name',
                    suffixIcon: const Icon(Icons.person),
                    keyboardType: TextInputType.text,
                    obscureText: false,
                  ),
                  UIHelper.customTextField(
                    controller: phoneNumberController,
                    labelText: 'Phone no.*',
                    hintText: 'Enter phone no.',
                    suffixIcon: const Icon(Icons.phone),
                    keyboardType: TextInputType.phone,
                    obscureText: false,
                  ),
                  UIHelper.customTextField(
                    controller: emailController,
                    labelText: 'Email*',
                    hintText: 'Enter email',
                    suffixIcon: const Icon(Icons.email),
                    keyboardType: TextInputType.emailAddress,
                    obscureText: false,
                  ),
                  UIHelper.customTextField(
                    controller: passwordController,
                    labelText: 'Password*',
                    hintText: 'Enter password',
                    suffixIcon: const Icon(Icons.password),
                    keyboardType: TextInputType.number,
                    obscureText: true,
                  ),
                  UIHelper.customTextField(
                    controller: confirmPasswordController,
                    labelText: 'confirm Password*',
                    hintText: 'Enter password',
                    suffixIcon: const Icon(Icons.password),
                    keyboardType: TextInputType.number,
                    obscureText: true,
                  ),
                  const SizedBox(height: 50),

                  ///Signed up button
                  UIHelper.customElevatedButton(
                    onPressed: () {
                      validationBloc.add(
                        SignUpButtonPressedEvent(
                          name: nameController.text.trim(),
                          phoneNumber: phoneNumberController.text.trim(),
                          email: emailController.text.trim(),
                          password: passwordController.text.trim(),
                          confirmPassword: confirmPasswordController.text
                              .trim(),
                        ),
                      );
                    },
                    buttonName: 'Signup',
                    context: context,
                  ),
                ],
              ),
            );
          },
        ),
      ),
      persistentFooterButtons: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Already have an account! ",
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
            ),

            ///Login Button
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: const Text(
                'Login',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
