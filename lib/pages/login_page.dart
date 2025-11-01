import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_field_form/bloc/validation_bloc.dart';
import 'package:login_field_form/custom_widgets/custom_widget.dart';
import 'package:login_field_form/pages/home_page.dart';
import 'package:login_field_form/pages/sing_up_page.dart';
import 'package:login_field_form/toggle_cubit/toggle_cubit.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final ValidationBloc validationBloc = BlocProvider.of<ValidationBloc>(
      context,
    );
    final ToggleCubit toggleCubit = BlocProvider.of<ToggleCubit>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login Screen'),
        centerTitle: true,
        actions: [
          BlocBuilder<ToggleCubit, ToggleState>(
            bloc: toggleCubit,
            builder: (context, state) {
              return IconButton(
                onPressed: toggleCubit.toggleTheme,
                icon: Icon(
                  state.isDark ? Icons.light_mode_rounded : Icons.dark_mode,
                ),
              );
            },
          ),
        ],
      ),
      body: BlocConsumer<ValidationBloc, ValidationState>(
        bloc: validationBloc,
        listener: (context, state) {
          if (state is FailureState) {
            ScaffoldMessenger.of(context).showSnackBar(
              UIHelper.customSnackBar(message: state.error, isError: true),
            );
          }
          if (state is SuccessLoginState) {
            ScaffoldMessenger.of(context).showSnackBar(
              UIHelper.customSnackBar(
                message: state.successMessage,
                isError: false,
              ),
            );
            Navigator.of(
              context,
            ).pushReplacement(MaterialPageRoute(builder: (_) => HomePage()));
          }
        },
        builder: (context, state) {
          if (state is LoadingState) {
            return Center(child: CircularProgressIndicator());
          }
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                UIHelper.customTextField(
                  obscureText: false,
                  controller: emailController,
                  labelText: 'email',
                  hintText: 'Enter your email',
                  suffixIcon: const Icon(Icons.email),
                  keyboardType: TextInputType.text,
                ),
                BlocBuilder<ToggleCubit, ToggleState>(
                  bloc: BlocProvider.of<ToggleCubit>(context),
                  builder: (context, state) {
                    return UIHelper.customTextField(
                      obscureText: state.toggleButton,
                      controller: passwordController,
                      labelText: 'password',
                      hintText: "Enter your password",
                      suffixIcon: IconButton(
                        onPressed: toggleCubit.togglePasswordButtonPressed,
                        icon: Icon(
                          state.toggleButton
                              ? Icons.visibility
                              : Icons.visibility_off_sharp,
                        ),
                      ),
                      keyboardType: TextInputType.number,
                    );
                  },
                ),
                UIHelper.customElevatedButton(
                  onPressed: () {
                    validationBloc.add(
                      LoginButtonPressedEvent(
                        email: emailController.text.trim(),
                        password: passwordController.text.trim(),
                      ),
                    );
                  },
                  context: context,
                  buttonName: 'Login',
                ),
                const SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Do not have an account! -> ',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const SignUpPage()),
                        );
                      },
                      child: const Text(
                        'Sign up',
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
            ),
          );
        },
      ),
    );
  }
}
