import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

import '../../../global/auth/auth_bloc.dart';
import '../../../global/auth/auth_state.dart';
import '../../navigation/nav_pages.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Future<void> _navigateToHome() async {
    await Future.delayed(const Duration(milliseconds: 2000), () {});
    Get.offAllNamed(NavPages.login);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state.isUnauthenticated) {
          _navigateToHome();
        }
        if (state.isAuthenticated) {
          Get.offAllNamed(NavPages.home);
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: SizedBox(
            height: 30,
            width: 30,
            child: CircularProgressIndicator(),
          ),
        ),
      ),
    );
  }
}
