import 'package:cybnix_test/core/utils/app_colors.dart';
import 'package:cybnix_test/core/widgets/app_texts.dart';
import 'package:cybnix_test/core/widgets/sized_box.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/profile/presentation/bloc/profile_bloc.dart';
import 'package:cybnix_test/features/Main%20Home%20Holder/profile/presentation/widgets/profile_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        backgroundColor: AppColors.white,
        leading: SizedBox(),
        titleSpacing: -30,
        title: HeeboText(
          "My Profile",
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: BlocBuilder<ProfileBloc, ProfileState>(
          buildWhen: (previous, current) =>
              previous.name != current.name || previous.phone != current.phone,
          builder: (context, state) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ProfileCard(heading: "Name", label: state.name),
                VerticalHeight(25),
                ProfileCard(heading: "Phone", label: state.phone),
              ],
            );
          },
        ),
      ),
    );
  }
}
