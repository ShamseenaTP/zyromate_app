import 'package:flutter/material.dart';
import 'package:zyromate_app/core/constants/app_colors.dart';

class CustomButton extends StatelessWidget {
  final Object text;
  final VoidCallback onPressed;
  final bool isBorder;
  final List<Color>? gradientColors;
  final Color backgroundColor;
  final Color textColor;
  final double fontSize;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isBorder = false,
    this.gradientColors,
    this.backgroundColor = AppColors.hintTextGrey,
    this.textColor = Colors.white,
    this.fontSize = 16,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: Container(
        decoration: BoxDecoration(
          gradient: gradientColors != null
              ? LinearGradient(
                  colors: gradientColors!,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          color: gradientColors == null ? backgroundColor : null,
          borderRadius: BorderRadius.circular(25),
          border: isBorder
              ? Border.all(color: AppColors.black, width: 2)
              : null,
          boxShadow: isBorder
              ? []
              : [
                  BoxShadow(
                    color: AppColors.hintTextGrey.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(30),
          child: InkWell(
            borderRadius: BorderRadius.circular(30),
            onTap: onPressed,
            child: Center(
              child: Text(
                text.toString(),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: textColor,
                  fontSize: fontSize,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
