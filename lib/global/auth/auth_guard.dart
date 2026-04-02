import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

import '../../presentation/navigation/nav_pages.dart';
import 'auth_bloc.dart';
import 'auth_state.dart';

// ═══════════════════════════════════════════════════════════════
// AuthGuard — GetX route middleware
//
// Apply to any protected GetPage:
//   GetPage(
//     name: NavPages.galleryDetail,
//     middlewares: [AuthGuard()],
//     page: () => ...,
//   )
//
// Allow:    authenticated | freshUser | loading | submitting
// Intercept: unauthenticated | failure
//   → Get.back()
//   → redirect to login
//
// NEVER add to onboarding screens — causes infinite redirect loop
// ═══════════════════════════════════════════════════════════════

class AuthGuard extends GetMiddleware {
  @override
  int? get priority => 1;

  @override
  RouteSettings? redirect(String? route) {
    final context = Get.context;
    if (context == null) return null;

    final status = context.read<AuthBloc>().state.status;

    switch (status) {
      case AuthStatus.authenticated:
      case AuthStatus.freshUser:
      case AuthStatus.loading:
      case AuthStatus.submitting:
      case AuthStatus.guest:
        return null; // allow through

      case AuthStatus.unauthenticated:
      case AuthStatus.failure:
        return const RouteSettings(name: NavPages.login);
    }
  }
}
