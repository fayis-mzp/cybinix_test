import 'package:cybnix_test/core/utils/app_colors.dart';
import 'package:cybnix_test/core/utils/app_images.dart';
import 'package:cybnix_test/core/widgets/app_texts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SearchField extends StatelessWidget {
  final String hintText;
  final TextInputType? keyboardType;
  final void Function(String)? onSubmitted;
  final void Function(String)? onChanged;
  final TextEditingController? controller;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  const SearchField({
    super.key,
    this.hintText = 'Search',
    this.keyboardType,
    this.onSubmitted,
    this.onChanged,
    this.controller,
    this.prefixIcon,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(65),
        boxShadow: [
          BoxShadow(
            color: const Color(
              0xFF747474,
            ).withOpacity(0.1), // #7474741A = 10% opacity
            offset: const Offset(0, 4), // x=0, y=4
            blurRadius: 25,
            spreadRadius: 0,
          ),
        ],
      ),
      child: TextField(
        textCapitalization: TextCapitalization.sentences,
        controller: controller,
        onChanged: onChanged,
        onSubmitted: onSubmitted,
        keyboardType: keyboardType,
        cursorColor: AppColors.black,
        cursorHeight: 20,
        decoration: InputDecoration(
          fillColor: AppColors.white,
          filled: true,
          contentPadding: EdgeInsets.all(15),
          hintStyle: CustomLatoTextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: AppColors.black.withValues(alpha: 0.60),
          ),
          hintText: hintText,
          suffixIcon: SvgPicture.asset(AppImages.searchIcon, fit: BoxFit.none),
          suffixIconConstraints: BoxConstraints(minWidth: 80, minHeight: 20),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(65),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
