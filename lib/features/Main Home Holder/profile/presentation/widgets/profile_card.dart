import 'package:cybnix_test/core/utils/app_colors.dart';
import 'package:cybnix_test/core/widgets/app_texts.dart';
import 'package:cybnix_test/core/widgets/sized_box.dart';
import 'package:flutter/material.dart';

class ProfileCard extends StatelessWidget {
  final String? heading;
  final String? label;
  const ProfileCard({super.key, this.heading, this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        OxygenText(
          heading ?? "",
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: AppColors.grey92,
        ),
        VerticalHeight(15),
        OxygenText(label ?? '', fontSize: 18, fontWeight: FontWeight.w700),
      ],
    );
  }
}
