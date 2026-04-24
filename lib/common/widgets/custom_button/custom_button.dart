import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vikin_codes_machine_test_flutter/common/constants/app_constants.dart';
import 'package:vikin_codes_machine_test_flutter/common/themes/color_constants.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final String? loadingText;
  final VoidCallback? onPressed;

  final double width;
  final double height;
  final double borderRadius;

  final List<Color>? gradientColors;
  final Color? backgroundColor;

  final Widget? icon;
  final bool iconBeforeText;

  final double fontSize;
  final FontWeight fontWeight;
  final Color textColor;

  final bool isLoading;

  const CustomButton({
    super.key,
    required this.text,
    this.loadingText,
    required this.onPressed,
    this.width = double.infinity,
    this.height = 50,
    this.borderRadius = 30,
    this.gradientColors,
    this.backgroundColor,
    this.icon,
    this.iconBeforeText = false,
    this.fontSize = 16,
    this.fontWeight = FontWeight.w500,
    this.textColor = Colors.white,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final hasGradient = gradientColors != null;
    final displayText = isLoading ? (loadingText ?? 'Please wait...') : text;

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: hasGradient ? null : backgroundColor ?? ColorTheme.blue,
        gradient: hasGradient ? LinearGradient(colors: gradientColors!) : null,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: ColorTheme.transparent,
          shadowColor: ColorTheme.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),
        child: isLoading
            ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: AppConstants.width_20,
                    height: AppConstants.height_20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: textColor,
                    ),
                  ),
                  SizedBox(width: AppConstants.width_8),
                  Flexible(
                    child: Text(
                      displayText,
                      style: GoogleFonts.poppins(
                        fontSize: fontSize,
                        fontWeight: fontWeight,
                        color: textColor,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null && iconBeforeText) ...[
                    icon!,
                    SizedBox(width: AppConstants.width_8),
                  ],
                  Flexible(
                    child: Text(
                      displayText,
                      style: GoogleFonts.poppins(
                        fontSize: fontSize,
                        fontWeight: fontWeight,
                        color: textColor,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (icon != null && !iconBeforeText) ...[
                    SizedBox(width: AppConstants.width_8),
                    icon!,
                  ],
                ],
              ),
      ),
    );
  }
}
