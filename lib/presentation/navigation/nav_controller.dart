import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:m_test/global/auth/auth_bloc.dart';
import 'package:m_test/presentation/navigation/nav_pages.dart';
import 'package:m_test/presentation/screen/home/home_screen.dart';
import 'package:m_test/presentation/screen/login/login_bloc.dart';
import 'package:m_test/presentation/screen/profile_details/profile_details_screen.dart';
import 'package:m_test/presentation/screen/splash/splash_screen.dart';

import '../screen/login/login_screen.dart';

class NavController {
  static List<GetPage> get pages => [
    GetPage(name: NavPages.splash, page: () => const SplashScreen()),

    GetPage(
      name: NavPages.login,
      page: () => BlocProvider(
        create: (context) => LoginBloc(authBloc: context.read<AuthBloc>()),
        child: const LoginScreen(),
      ),
    ),

    GetPage(name: NavPages.home, page: () => const HomeScreen()),
    GetPage(
      name: NavPages.userDetail,
      page: () => ProfileDetailsScreen(userId: Get.parameters["user"]!),
    ),
  ];
}
