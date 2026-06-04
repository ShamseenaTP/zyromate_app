import 'package:flutter/material.dart';
import 'package:zyromate_app/core/constants/app_colors.dart';
import 'package:zyromate_app/features/dashboard/viewmodel/dashboard_viewmodel.dart';

Widget buildActivityList(DashboardViewModel vm) {
  final activities = [
    {"date": "23 Aug 2026", "time": "Marked in at 9:30"},
    {"date": "22 Aug 2026", "time": "Marked in at 9:35"},
    {"date": "21 Aug 2026", "time": "Marked in at 9:40"},
  ];

  return ListView.builder(
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    itemCount: activities.length,
    itemBuilder: (context, index) {
      final item = activities[index];
      return Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: AppColors.hintTextGrey.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 18,
              backgroundColor: AppColors.primary,
              child: Icon(Icons.check_circle, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item["date"]!,
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
                Text(
                  item["time"]!,
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                ),
              ],
            ),
          ],
        ),
      );
    },
  );
}
