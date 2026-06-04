import 'package:flutter/material.dart';
import 'package:zyromate_app/core/constants/app_colors.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final double radius;
  final int? maxLines;
  final bool readOnly;
  final bool obscureText;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.hint,
    this.radius = 10,
    this.maxLines = 1,
    this.readOnly = false,
    this.obscureText = false,
    this.suffixIcon,
    this.validator,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      style: const TextStyle(fontSize: 14),
      validator: validator,
      obscureText: obscureText,
      keyboardType: keyboardType,
      readOnly: readOnly,
      maxLines: obscureText ? 1 : maxLines,
      decoration: InputDecoration(
        errorMaxLines: 3,
        suffixIcon: suffixIcon,
        hintText: hint,
        hintStyle: const TextStyle(fontSize: 14, color: AppColors.hintTextGrey),
        contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: BorderSide(
            color: AppColors.hintTextGrey.withOpacity(0.6),
            width: 1.2,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: BorderSide(
            color: AppColors.hintTextGrey.withOpacity(0.6),
            width: 1.2,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: const BorderSide(color: Colors.green),
        ),
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }
}

Widget customReadOnlyField(String text, {IconData? icon, bool? isSelect}) {
  return Container(
    height: 50,
    width: double.infinity,
    padding: const EdgeInsets.all(8.0),
    decoration: BoxDecoration(
      border: Border.all(
        color: AppColors.hintTextGrey.withOpacity(0.6),
        width: 1.2,
      ),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Row(
      children: [
        SizedBox(width: 8),
        Text(
          text,
          style: TextStyle(
            fontSize: 14,
            color: isSelect! ? AppColors.black : AppColors.hintTextGrey,
          ),
        ),
        const Spacer(),
        Icon(Icons.calendar_today, color: Colors.grey, size: 20),
      ],
    ),
  );
}
