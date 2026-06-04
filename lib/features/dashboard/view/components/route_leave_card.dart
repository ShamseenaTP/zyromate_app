import 'package:flutter/material.dart';
import 'package:zyromate_app/core/constants/app_colors.dart';

Widget buildRouteAndLeaveCard(
  String text, {
  VoidCallback? onTap,
  bool isRoute = false,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      height: 100,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: AppColors.hintTextGrey.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
        color: isRoute ? null : AppColors.white,
        gradient: isRoute
            ? const LinearGradient(
                colors: [
                  Color.fromARGB(255, 18, 47, 34),
                  Color.fromARGB(255, 20, 154, 76),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : null,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: CircleAvatar(
                backgroundColor: isRoute ? AppColors.white : AppColors.primary,
                child: Center(
                  child: isRoute
                      ? Icon(
                          Icons.route_outlined,
                          size: 20,
                          color: AppColors.primary,
                        )
                      : Icon(
                          Icons.calendar_month,
                          size: 20,
                          color: AppColors.white,
                        ),
                ),
              ),
            ),
            const Spacer(),
            Text(
              text,
              style: TextStyle(
                color: isRoute ? AppColors.white : AppColors.primary,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
