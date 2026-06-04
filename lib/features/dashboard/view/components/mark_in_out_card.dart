import 'package:flutter/material.dart';
import 'package:zyromate_app/core/constants/app_colors.dart';
import 'package:zyromate_app/features/dashboard/view/components/show_attendance_bottom_sheet.dart';
import 'package:zyromate_app/features/dashboard/viewmodel/dashboard_viewmodel.dart';

Container buildMarkInOutCard(
  DashboardViewModel dashboardVm,
  BuildContext context,
) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
    decoration: BoxDecoration(
      gradient: const LinearGradient(
        colors: [
          Color.fromARGB(255, 18, 47, 34),
          Color.fromARGB(255, 20, 154, 76),
        ],
      ),
      borderRadius: BorderRadius.circular(30),
    ),
    child: Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: dashboardVm.isDayCompleted
                ? CrossAxisAlignment.center
                : CrossAxisAlignment.start,
            children: [
              Text(
                dashboardVm.canMarkIn
                    ? "Start Your Day!"
                    : dashboardVm.canMarkOut
                    ? "Your Work Started"
                    : "Your Day Completed",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                dashboardVm.canMarkIn
                    ? "Your shift starts at ${dashboardVm.dashboardData?.shiftStartTime ?? '-'}"
                    : dashboardVm.canMarkOut
                    ? "Checked in at ${dashboardVm.dashboardData?.markInTime ?? '-'}"
                    : "Ended at ${dashboardVm.dashboardData?.markOutTime ?? '-'}",
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.white, fontSize: 12),
              ),
            ],
          ),
        ),
        if (!dashboardVm.isDayCompleted)
          InkWell(
            onTap: () async {
              try {
                await showAttendanceBottomSheet(
                  context: context,
                  dashboardVm: dashboardVm,
                  attendanceStatus: dashboardVm.canMarkIn ? 1 : 2,
                );
              } catch (e) {
                if (context.mounted) {
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text("Location Required"),
                      content: Text(e.toString()),
                    ),
                  );
                }
              }
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.exit_to_app,
                    size: 18,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    dashboardVm.canMarkIn ? "Mark In" : "Mark Out",
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    ),
  );
}
