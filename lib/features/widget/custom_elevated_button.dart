import 'package:e_commerce_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomElevatedButton extends StatelessWidget {
  CustomElevatedButton({
    super.key,
    required this.onPressed,
    this.backgroundColor,
    this.borderSideColor,
    this.textStyle,
    required this.buttonContent,
  });

  VoidCallback? onPressed;
  Color? backgroundColor;
  Color? borderSideColor;
  TextStyle? textStyle;
  Widget buttonContent;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        textStyle: textStyle,
        padding: EdgeInsets.symmetric(vertical: 20.h),
        backgroundColor: backgroundColor ?? AppColors.primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
          side: BorderSide(color: borderSideColor ?? AppColors.primaryColor, width: 1.5),
        ),
      ),
      child: buttonContent,
    );
  }
}
