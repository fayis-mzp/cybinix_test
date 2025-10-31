import 'dart:io';

import 'package:cybnix_test/core/dependency%20container/dependecy_injection.dart';
import 'package:cybnix_test/core/utils/app_images.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home/presentation/screens/home_screen.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home_holder.dart/presentation/bloc/home_holder_bloc.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/home_holder.dart/presentation/widgets/animated_container.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/profile/presentation/screens/profile_screen.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/wish%20list/presentation/screens/wish_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';

class HomeHolder extends StatefulWidget {
  const HomeHolder({Key? key}) : super(key: key);
  static const String routeName = '/homeHolder';
  @override
  State<HomeHolder> createState() => _HomeHolderState();
}

class _HomeHolderState extends State<HomeHolder> {
  DateTime? _lastQuitTime;

  Widget callPage(currentIndex) {
    switch (currentIndex) {
      case 0:
        return HomeScreen();
      case 1:
        return WishListScreen();
      case 2:
        return ProfileScreen();

      default:
        return HomeScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    bool exitApp = false;

    return SafeArea(
      top: false,
      child: Scaffold(
        body: PopScope(
          canPop: exitApp,
          onPopInvokedWithResult: (bool didPop, _) {
            if (_lastQuitTime == null ||
                DateTime.now().difference(_lastQuitTime!).inSeconds > 2) {
              Fluttertoast.showToast(msg: 'Press Back Button Again to Exit');
              _lastQuitTime = DateTime.now();
              exitApp = false;
            } else {
              print('Exited');
              exit(0);
            }
          },
          child: BlocBuilder<HomeHolderBloc, HomeHolderState>(
            builder: (context, state) {
              return Stack(children: [callPage(state.index)]);
            },
          ),
        ),
        bottomNavigationBar: BlocConsumer<HomeHolderBloc, HomeHolderState>(
          listener: (context, state) {},
          builder: (context, state) {
            return Container(
              margin: EdgeInsets.only(left: 16, right: 16, bottom: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(70),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey[200]!,
                    blurRadius: 8.0,
                    offset: Offset(3.0, 0),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(70),
                child: BottomAppBar(
                  elevation: 0,
                  height: 70,
                  color: Colors.white,

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          sl<HomeHolderBloc>().add(IndexChangeEvent(index: 0));
                        },
                        child: AnimatedSelectedBar(
                          image: AppImages.homeIcon,
                          label: "Home",
                          index: 0,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          sl<HomeHolderBloc>().add(IndexChangeEvent(index: 1));
                        },
                        child: AnimatedSelectedBar(
                          image: AppImages.wishListIcon,
                          label: "Wish List",
                          index: 1,
                        ),
                      ),

                      GestureDetector(
                        onTap: () {
                          sl<HomeHolderBloc>().add(IndexChangeEvent(index: 2));
                        },
                        child: AnimatedSelectedBar(
                          image: AppImages.profileIcon,
                          label: "Profile",
                          index: 2,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
