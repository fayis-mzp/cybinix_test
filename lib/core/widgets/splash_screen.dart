import 'package:cybnix_test/core/dependency%20container/dependecy_injection.dart';
import 'package:cybnix_test/core/utils/app_images.dart';
import 'package:cybnix_test/features/Auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    sl<AuthBloc>().add(TryAutoLoginEvent());
    return Scaffold(body: Center(child: SvgPicture.asset(AppImages.logo)));
  }
}
