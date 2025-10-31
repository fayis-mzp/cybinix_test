import 'package:cybnix_test/core/utils/app_colors.dart';
import 'package:cybnix_test/core/widgets/app_texts.dart';
import 'package:flutter/material.dart';

class BuildTextfield extends StatelessWidget {
  final String? hintText;
  final Function()? onTap;
  final int? minLines;
  final int? maxLines;
  final TextEditingController? controller;
  final double? fontSize;
  final String? Function(String?)? validator;
  final TextInputType? keyBoardType;
  final Function(String)? onFieldSubmitted;
  final Function(String)? onChanged;
  final FocusNode? focusNode;
  final String? label;
  final Color? labelColor;
  final Widget? suffixIcon;
  final bool readOnly;
  final bool isVAlidate;
  final bool obscureText;
  final double leftBorderRadius;
  final double rightBorderRadius;
  final Widget? prefixIcon;

  const BuildTextfield({
    super.key,
    this.hintText,
    this.onTap,
    this.minLines = 1,
    this.maxLines = 1,
    this.controller,
    this.fontSize,
    this.validator,
    this.keyBoardType,
    this.onFieldSubmitted,
    this.onChanged,
    this.focusNode,
    this.label,
    this.labelColor,
    this.suffixIcon,
    this.readOnly = false,
    this.isVAlidate = false,
    this.obscureText = false,
    this.leftBorderRadius = 10,
    this.rightBorderRadius = 10,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          textCapitalization: TextCapitalization.sentences,
          readOnly: readOnly,
          focusNode: focusNode,
          obscureText: obscureText,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          controller: controller,
          maxLines: maxLines,
          minLines: minLines,
          keyboardType: keyBoardType,
          onTap: onTap,
          style: CustomOxygenTextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: AppColors.grey64,
          ),
          cursorColor: AppColors.black,
          decoration: InputDecoration(
            hintText: hintText ?? "Tap to Enter",
            alignLabelWithHint: true,
            isDense: true,
            contentPadding: const EdgeInsets.only(
              left: 15,
              top: 15,
              bottom: 15,
            ),
            hintStyle: CustomOxygenTextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: AppColors.grey64,
            ),
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(
                color: AppColors.black.withValues(alpha: 0.10),
              ),
            ),
            border: UnderlineInputBorder(
              borderSide: BorderSide(
                color: AppColors.black.withValues(alpha: 0.10),
              ),
            ),
            disabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(
                color: AppColors.black.withValues(alpha: 0.10),
              ),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(
                color: AppColors.black.withValues(alpha: 0.10),
              ),
            ),
          ),
          onFieldSubmitted: onFieldSubmitted,
          onChanged: onChanged,
          validator: validator,
        ),
      ],
    );
  }
}
