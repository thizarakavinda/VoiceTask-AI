import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:voice_task_ai/core/constants/app_colors.dart';

class GoogleButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color? textColor;
  final double? fontSize;
  final double? borderRadius;
  final double? height;
  final double? width;

  const GoogleButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.backgroundColor,
    this.textColor,
    this.fontSize,
    this.borderRadius,
    this.height,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    final bool isTablet = screenWidth >= 600;
    final bool isDesktop = screenWidth >= 1024;

    final double responsiveHeight =
        height ??
        (isDesktop
            ? 68
            : isTablet
            ? 64
            : 56);

    final double responsiveFontSize =
        fontSize ??
        (isDesktop
            ? 22
            : isTablet
            ? 20
            : 18);

    return SizedBox(
      width: width ?? double.infinity,
      height: responsiveHeight,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? AppColors.darkPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 50),
          ),
          elevation: 0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Brand(Brands.google, size: responsiveFontSize + 4),
            const SizedBox(width: 10),
            Text(
              label,
              style: TextStyle(
                color: textColor ?? AppColors.white,
                fontSize: responsiveFontSize,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
