// Define the GoRouter instance
import 'package:cybnix_test/core/widgets/splash_screen.dart';
import 'package:cybnix_test/features/Auth/presentation/screens/login_screen.dart';
import 'package:cybnix_test/features/Auth/presentation/screens/otp_screen.dart';
import 'package:cybnix_test/features/Auth/presentation/screens/register_screen.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home_holder.dart/presentation/screens/home_holder_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

final GlobalKey<NavigatorState> globalNavigatorKey =
    GlobalKey<NavigatorState>();

final GoRouter router = GoRouter(
  navigatorKey: globalNavigatorKey,
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => SplashScreen()),

    GoRoute(
      path: LoginScreen.routeName,
      name: LoginScreen.routeName,
      builder: (context, state) {
        return LoginScreen();
      },
    ),
    GoRoute(
      path: OtpScreen.routeName,
      name: OtpScreen.routeName,
      builder: (context, state) {
        final args = state.extra as OtpScreenArgs;
        return OtpScreen(
          otp: args.otp,
          phone: args.phone,
          verificationId: args.verificationId,
        );
      },
    ),
    GoRoute(
      path: RegisterScreen.routeName,
      name: RegisterScreen.routeName,
      builder: (context, state) {
        return RegisterScreen();
      },
    ),
    GoRoute(
      path: HomeHolder.routeName,
      name: HomeHolder.routeName,
      builder: (context, state) {
        return HomeHolder();
      },
    ),
  ],
);
