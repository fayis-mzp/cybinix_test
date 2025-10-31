import 'dart:io';

import 'package:cybnix_test/core/dependency%20container/dependecy_injection.dart';
import 'package:cybnix_test/core/services/routes/routes.dart';
import 'package:cybnix_test/core/utils/app_colors.dart';
import 'package:cybnix_test/features/Auth/presentation/bloc/auth_bloc.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/presentation/bloc/home_bloc.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home_holder.dart/presentation/bloc/home_holder_bloc.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/profile/presentation/bloc/profile_bloc.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/wish%20list/presentation/bloc/wish_list_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  HttpOverrides.global = new MyHttpOverrides();
  await Firebase.initializeApp();
  await initializeDependencies();
  runApp(const MyApp());
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<AuthBloc>()),
        BlocProvider(create: (context) => sl<HomeHolderBloc>()),
        BlocProvider(create: (context) => sl<HomeBloc>()),
        BlocProvider(create: (context) => sl<ProfileBloc>()),
        BlocProvider(create: (context) => sl<WishListBloc>()),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,

        routerConfig: router,
        title: 'Cybinix Test',
        theme: ThemeData(
          scaffoldBackgroundColor: AppColors.white,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        // home: const LoginScreen(),
      ),
    );
  }
}
