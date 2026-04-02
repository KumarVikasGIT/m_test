import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:m_test/global/auth/auth_bloc.dart';
import 'package:m_test/presentation/navigation/nav_controller.dart';
import 'package:m_test/presentation/navigation/nav_pages.dart';

import '../global/auth/auth_event.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthBloc()..add(const AuthSessionRestored()),
      child: GetMaterialApp(
        initialRoute: NavPages.splash,
        getPages: NavController.pages,
        title: 'Flutter Demo',
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      ),
    );
  }
}
