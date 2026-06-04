import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zyromate_app/core/constants/app_colors.dart';
import 'package:zyromate_app/core/routes/app_routes.dart';
import 'package:zyromate_app/core/services/storage_service.dart';
import 'package:zyromate_app/features/dashboard/view/components/activity_list.dart';
import 'package:zyromate_app/features/dashboard/view/components/mark_in_out_card.dart';
import 'package:zyromate_app/features/dashboard/view/components/route_leave_card.dart';
import 'package:zyromate_app/widgets/custom_button.dart';
import '../viewmodel/dashboard_viewmodel.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final dashboardVm = context.read<DashboardViewModel>();
      dashboardVm.getAttendanceStatus();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<DashboardViewModel>(
      builder: (context, dashboardVm, child) => Scaffold(
        backgroundColor: AppColors.background,
        body: dashboardVm.isLoading
            ? const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              )
            : RefreshIndicator(
                onRefresh: () async {
                  await dashboardVm.getAttendanceStatus();
                },
                child: SingleChildScrollView(
                  physics: BouncingScrollPhysics(),
                  child: Padding(
                    padding: const EdgeInsets.only(
                      left: 15,
                      right: 15,
                      top: 80,
                      bottom: 20,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Profile Section
                        Image.asset(
                          'assets/icons/profile ico.png',
                          height: 80,
                          width: 80,
                        ),
                        Text(
                          "Hi ${dashboardVm.userName}",
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "Flutter Developer",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        Text(
                          "Kozhikode",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        const SizedBox(height: 20),
                        buildMarkInOutCard(dashboardVm, context),
                        const SizedBox(height: 30),
                        // Route and Leave card
                        Row(
                          children: [
                            Expanded(
                              child: buildRouteAndLeaveCard(
                                "Route",
                                isRoute: true,
                                onTap: () {
                                  Navigator.pushNamed(
                                    context,
                                    AppRoutes.routeList,
                                  );
                                },
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: buildRouteAndLeaveCard(
                                "Apply Leave",
                                onTap: () {
                                  Navigator.pushNamed(
                                    context,
                                    AppRoutes.applyLeave,
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        // Recent activity
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Recent Activity",
                              style: TextStyle(
                                fontSize: 16,
                                color: AppColors.primary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Row(
                              children: [
                                Text(
                                  "View All ",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Icon(
                                  Icons.arrow_forward_ios_outlined,
                                  color: AppColors.primary,
                                  size: 15,
                                ),
                              ],
                            ),
                          ],
                        ),
                        buildActivityList(dashboardVm),
                        SizedBox(height: 15),
                        // Logout Button
                        CustomButton(
                          text: "Logout",
                          gradientColors: [
                            Color.fromARGB(255, 18, 47, 34),
                            Color.fromARGB(255, 20, 154, 76),
                          ],
                          onPressed: () async {
                            final confirm = await showDialog<bool>(
                              context: context,
                              builder: (_) => AlertDialog(
                                title: const Text(
                                  "Logout",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.black,
                                    fontSize: 18,
                                  ),
                                ),
                                content: const Text(
                                  "Are you sure you want to logout?",
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(context, false);
                                    },
                                    child: const Text(
                                      "Cancel",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.black,
                                      ),
                                    ),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(context, true);
                                    },
                                    child: Text(
                                      "Logout",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.primary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                            if (confirm != true) return;
                            await LocalStorage.logout();
                            if (!mounted) return;
                            Navigator.pushNamedAndRemoveUntil(
                              context,
                              AppRoutes.login,
                              (route) => false,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
      ),
    );
  }
}
