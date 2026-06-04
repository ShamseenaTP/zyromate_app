import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zyromate_app/core/constants/app_colors.dart';
import 'package:zyromate_app/core/services/storage_service.dart';
import 'package:zyromate_app/features/leave/model/leave_list_model.dart';
import 'package:zyromate_app/features/leave/viewmodel/leave_viewmodel.dart';
import 'package:zyromate_app/widgets/custom_app_bar.dart';
import 'package:zyromate_app/widgets/custom_text.dart';

class LeaveListScreen extends StatefulWidget {
  const LeaveListScreen({super.key});

  @override
  State<LeaveListScreen> createState() => _LeaveListScreenState();
}

class _LeaveListScreenState extends State<LeaveListScreen> {
  int selectedTab = 0;

  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      final userId = await LocalStorage.getUserId();
      if (userId != null && mounted) {
        final leaveVm = context.read<LeaveViewModel>();
        leaveVm.selectedMonth = leaveVm.getCurrentMonth();
        await leaveVm.getLeaves();
      }
    });
  }

  String getStatusText(int status) {
    switch (status) {
      case 1:
        return "Approved";
      case 2:
        return "Rejected";
      default:
        return "Pending";
    }
  }

  String getLeaveTypeFromTab() {
    switch (selectedTab) {
      case 1:
        return "pending";
      case 2:
        return "approved";
      case 3:
        return "rejected";
      default:
        return "all";
    }
  }

  final List<String> months = [
    "January",
    "February",
    "March",
    "April",
    "May",
    "June",
    "July",
    "August",
    "September",
    "October",
    "November",
    "December",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(),
      body: Consumer<LeaveViewModel>(
        builder: (context, leaveVm, child) {
          if (leaveVm.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 15),
                child: CustomText(text: 'Leave List', fontSize: 25),
              ),
              SizedBox(height: 20),
              // Status Tab Bar
              buildTopTabs(leaveVm),
              SizedBox(height: 10),
              // Month filter
              buildFilters(leaveVm),
              // Leave List View
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () async {
                    leaveVm.getLeaves(leaveType: getLeaveTypeFromTab());
                  },
                  child: leaveVm.leaveList.isEmpty
                      ? ListView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          children: const [
                            SizedBox(height: 100),
                            Center(
                              child: Text(
                                "No Data Found",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        )
                      : ListView.builder(
                          shrinkWrap: true,
                          padding: const EdgeInsets.all(15),
                          itemCount: leaveVm.leaveList.length,
                          itemBuilder: (context, index) {
                            return buildLeaveCard(leaveVm.leaveList[index]);
                          },
                        ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  // Top Tab bar
  Widget buildTopTabs(LeaveViewModel leaveVm) {
    final tabs = ["All", "Pending", "Approved", "Reject"];
    return Container(
      margin: EdgeInsets.only(left: 15, right: 15),
      height: 42,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        children: List.generate(tabs.length, (index) {
          final selected = selectedTab == index;
          return Expanded(
            child: GestureDetector(
              onTap: () async {
                setState(() {
                  selectedTab = index;
                });
                await leaveVm.getLeaves(
                  leaveType: getLeaveTypeFromTab(),
                  month: leaveVm.selectedMonth,
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  gradient: selected
                      ? const LinearGradient(
                          colors: [Color(0xff0B2D24), Color(0xff149A4C)],
                        )
                      : null,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Center(
                  child: Text(
                    tabs[index],
                    style: TextStyle(
                      color: selected ? Colors.white : Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  // Filter section
  Widget buildFilters(LeaveViewModel leaveVm) {
    return Row(
      children: [
        Expanded(
          child: Container(
            margin: const EdgeInsets.only(left: 15, right: 15),
            height: 38,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.primary),
              borderRadius: BorderRadius.circular(25),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: leaveVm.selectedMonth,
                isExpanded: true,
                icon: const Icon(
                  Icons.arrow_drop_down_circle,
                  color: AppColors.primary,
                ),
                items: months.map((month) {
                  return DropdownMenuItem<String>(
                    value: month,
                    child: Text(
                      month,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  );
                }).toList(),
                onChanged: (value) async {
                  if (value == null) return;
                  setState(() {
                    leaveVm.selectedMonth = value;
                  });
                  await leaveVm.getLeaves(
                    leaveType: getLeaveTypeFromTab(),
                    month: value,
                  );
                },
              ),
            ),
          ),
        ),
        Expanded(
          child: Container(
            height: 38,
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.primary),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Center(
              child: Text(
                "Your Leave : ${leaveVm.leaveList.length}",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Leave view card
  Widget buildLeaveCard(LeaveListModel leaveVm) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            leaveVm.leaveMode == "half_day"
                ? "Half Day Application"
                : "Full Day Application",
            style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
          ),
          Text(
            leaveVm.startDate,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Text(
            leaveVm.leaveType,
            style: const TextStyle(color: Colors.orange, fontSize: 12),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    const Icon(
                      Icons.check_circle,
                      color: AppColors.primary,
                      size: 16,
                    ),
                    const SizedBox(width: 5),
                    const Text(
                      "Created",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Row(
                  children: [
                    const Icon(
                      Icons.check_circle,
                      color: AppColors.primary,
                      size: 16,
                    ),
                    const SizedBox(width: 5),
                    const Text(
                      "Review",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Row(
                  children: [
                    leaveVm.status == 0
                        ? CircleAvatar(
                            radius: 7,
                            backgroundColor: Colors.orange,
                            child: Icon(
                              Icons.horizontal_rule,
                              color: AppColors.white,
                              size: 8,
                              fontWeight: FontWeight.bold,
                            ),
                          )
                        : Icon(
                            Icons.check_circle,
                            color: AppColors.primary,
                            size: 16,
                          ),
                    const SizedBox(width: 5),
                    Text(
                      getStatusText(leaveVm.status),
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
