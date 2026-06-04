import 'package:flutter/material.dart';
import 'package:zyromate_app/core/constants/app_colors.dart';

class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    this.color = AppColors.black,
    this.fontSize = 14,
    this.fontWeight = FontWeight.bold,
    required this.text,
    this.maxLines,
  });

  final String text;
  final Color color;
  final double fontSize;
  final FontWeight fontWeight;
  final int? maxLines;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(width: 10),
        Text(
          text,
          style: TextStyle(
            color: color,
            fontSize: fontSize,
            fontWeight: fontWeight,
          ),
          maxLines: maxLines,
        ),
      ],
    );
  }
}
