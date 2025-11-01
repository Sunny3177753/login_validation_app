import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_field_form/bloc/validation_bloc.dart';
import 'package:login_field_form/toggle_cubit/toggle_cubit.dart';

import 'pages/login_page.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ValidationBloc()),
        BlocProvider(create: (_) => ToggleCubit()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ToggleCubit, ToggleState>(
      bloc: BlocProvider.of<ToggleCubit>(context),
      builder: (context, state) {
        return MaterialApp(
          theme: ThemeData(
            brightness: Brightness.light,
            scaffoldBackgroundColor: Colors.white,
            appBarTheme: AppBarTheme(backgroundColor: Colors.white),
            textTheme: TextTheme(
              bodySmall: TextStyle(color: Colors.black),
              bodyLarge: TextStyle(color: Colors.black),
              titleSmall: TextStyle(color: Colors.black),
            ),
          ),
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            scaffoldBackgroundColor: Colors.black,
            appBarTheme: AppBarTheme(backgroundColor: Colors.black),
            textTheme: TextTheme(
              bodySmall: TextStyle(color: Colors.white),
              bodyLarge: TextStyle(color: Colors.white),
              titleSmall: TextStyle(color: Colors.white),
            ),
          ),
          themeMode: state.isDark ? ThemeMode.dark : ThemeMode.light,
          themeAnimationDuration: Duration(milliseconds: 500),
          home: const LoginPage(),
        );
      },
    );
  }
}
