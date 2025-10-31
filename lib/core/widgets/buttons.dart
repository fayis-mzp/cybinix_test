import 'package:cybnix_test/core/utils/app_colors.dart';
import 'package:cybnix_test/core/widgets/app_texts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class CustomElevatedButton extends StatelessWidget {
  final String label;
  final Function()? onTap;
  final bool isLoading;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color labelColor;
  final double borderRadius;
  final Color? loaderColor;
  final double height;
  final WidgetStateProperty<double?>? elevation;
  final double? width;
  const CustomElevatedButton({
    Key? key,
    required this.label,
    this.onTap,
    this.isLoading = false,
    this.backgroundColor = AppColors.blue5E,
    this.borderColor = AppColors.blue5E,
    this.labelColor = Colors.white,
    this.borderRadius = 10,
    this.loaderColor,
    this.height = 50,
    this.elevation,
    this.width,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ButtonStyle(
        elevation: elevation ?? WidgetStateProperty.all<double?>(2.0),
        backgroundColor: WidgetStateProperty.all(backgroundColor),
        foregroundColor: WidgetStateProperty.all(AppColors.white),
        minimumSize: WidgetStateProperty.all(
          Size(width ?? MediaQuery.of(context).size.width, height),
        ),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(
            side: BorderSide(color: borderColor!),
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),
        textStyle: WidgetStateProperty.all(
          CustomOxygenTextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
      ),
      onPressed: isLoading ? () {} : onTap,
      child: isLoading
          ? SizedBox(
              height: height,
              child: SpinKitThreeBounce(size: 18, color: AppColors.white),
            )
          : OxygenText(
              label,
              textAlign: TextAlign.center,
              fontWeight: FontWeight.w700,
              fontSize: 16,
              color: labelColor,
            ),
    );
  }
}
