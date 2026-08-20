import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:gmsflutter/dashboard/screens/dashboard_placeholder_screen.dart';
import 'package:gmsflutter/dashboard/screens/dashboard_screen.dart';
import 'package:go_router/go_router.dart';

import '../../auth/screens/login_screen.dart';
import '../../core/storage/storage_service.dart';

final _storageService = StorageService(
  const FlutterSecureStorage(),
);

final GoRouter appRouter = GoRouter(
  initialLocation: '/login',

  redirect: (context, state) async {

    final isLoggedIn = await _storageService.isLoggedIn();

    final isLoginPage = state.matchedLocation == '/login';

    // Logged in কিন্তু login page-এ যেতে চাইলে
    if (isLoggedIn && isLoginPage) {
      return '/dashboard';
    }

    // Logged in না থাকলে login page-এ পাঠাবে
    if (!isLoggedIn && !isLoginPage) {
      return '/login';
    }

    return null;
  },

  routes: [

    GoRoute(
      path: '/login',
      builder: (context, state) {
        return const LoginScreen();
      },
    ),

    GoRoute(
      path: '/dashboard',
      builder: (context, state) {
        return const DashboardScreen();
      },
    ),
  ],
);