import 'package:cybnix_test/core/utils/app_colors.dart';
import 'package:flutter/material.dart';

class OxygenText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextAlign? textAlign;
  const OxygenText(
    this.text, {
    super.key,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.maxLines,
    this.overflow,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textScaler: TextScaler.linear(1.0),
      maxLines: maxLines,
      textAlign: textAlign ?? TextAlign.start,
      style: CustomOxygenTextStyle(
        fontSize: fontSize,
        fontWeight: fontWeight,
        overflow: overflow,
        color: color ?? AppColors.black,
      ),
    );
  }
}

class CustomOxygenTextStyle extends TextStyle {
  const CustomOxygenTextStyle({
    double? fontSize,
    Color? color,
    FontWeight? fontWeight,
    String? fontFamily,
    TextOverflow? overflow,
    TextDecoration? decoration,
  }) : super(
         fontSize: fontSize ?? 14,
         color: color ?? AppColors.black,
         fontWeight: fontWeight ?? FontWeight.w400,
         fontFamily: fontFamily ?? 'Oxygen',
         overflow: overflow,
         decoration: decoration,
       );
}

class HeeboText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextAlign? textAlign;
  final TextDecoration? decoration;
  const HeeboText(
    this.text, {
    super.key,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.maxLines,
    this.overflow,
    this.textAlign,
    this.decoration,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textScaler: TextScaler.linear(1.0),
      maxLines: maxLines,
      textAlign: textAlign ?? TextAlign.start,
      style: CustomHeeboTextStyle(
        fontSize: fontSize,
        fontWeight: fontWeight,
        overflow: overflow,
        color: color ?? AppColors.black,
        decoration: decoration,
      ),
    );
  }
}

class CustomHeeboTextStyle extends TextStyle {
  const CustomHeeboTextStyle({
    double? fontSize,
    Color? color,
    FontWeight? fontWeight,
    String? fontFamily,
    TextOverflow? overflow,
    TextDecoration? decoration,
  }) : super(
         fontSize: fontSize ?? 14,
         color: color ?? AppColors.black,
         fontWeight: fontWeight ?? FontWeight.w400,
         fontFamily: fontFamily ?? 'Heebo',
         overflow: overflow,
         decoration: decoration,
       );
}

class SfProText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextAlign? textAlign;
  const SfProText(
    this.text, {
    super.key,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.maxLines,
    this.overflow,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textScaler: TextScaler.linear(1.0),
      maxLines: maxLines,
      textAlign: textAlign ?? TextAlign.start,
      style: CustomSfProTextStyle(
        fontSize: fontSize,
        fontWeight: fontWeight,
        overflow: overflow,
        color: color ?? AppColors.black,
      ),
    );
  }
}

class CustomSfProTextStyle extends TextStyle {
  const CustomSfProTextStyle({
    double? fontSize,
    Color? color,
    FontWeight? fontWeight,
    String? fontFamily,
    TextOverflow? overflow,
  }) : super(
         fontSize: fontSize ?? 14,
         color: color ?? AppColors.black,
         fontWeight: fontWeight ?? FontWeight.w400,
         fontFamily: fontFamily ?? 'SF Pro Display',
         overflow: overflow,
       );
}

class ManropeText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextAlign? textAlign;
  const ManropeText(
    this.text, {
    super.key,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.maxLines,
    this.overflow,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textScaler: TextScaler.linear(1.0),
      maxLines: maxLines,
      textAlign: textAlign ?? TextAlign.start,
      style: CustomManropeTextStyle(
        fontSize: fontSize,
        fontWeight: fontWeight,
        overflow: overflow,
        color: color ?? AppColors.black,
      ),
    );
  }
}

class CustomManropeTextStyle extends TextStyle {
  const CustomManropeTextStyle({
    double? fontSize,
    Color? color,
    FontWeight? fontWeight,
    String? fontFamily,
    TextOverflow? overflow,
  }) : super(
         fontSize: fontSize ?? 14,
         color: color ?? AppColors.black,
         fontWeight: fontWeight ?? FontWeight.w400,
         fontFamily: fontFamily ?? 'Manrope',
         overflow: overflow,
       );
}

class LatoText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextAlign? textAlign;
  const LatoText(
    this.text, {
    super.key,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.maxLines,
    this.overflow,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textScaler: TextScaler.linear(1.0),
      maxLines: maxLines,
      textAlign: textAlign ?? TextAlign.start,
      style: CustomLatoTextStyle(
        fontSize: fontSize,
        fontWeight: fontWeight,
        overflow: overflow,
        color: color ?? AppColors.black,
      ),
    );
  }
}

class CustomLatoTextStyle extends TextStyle {
  const CustomLatoTextStyle({
    double? fontSize,
    Color? color,
    FontWeight? fontWeight,
    String? fontFamily,
    TextOverflow? overflow,
  }) : super(
         fontSize: fontSize ?? 14,
         color: color ?? AppColors.black,
         fontWeight: fontWeight ?? FontWeight.w400,
         fontFamily: fontFamily ?? 'Lato',
         overflow: overflow,
       );
}
