import 'package:flutter/material.dart';
import 'package:zyromate_app/core/services/storage_service.dart';
import 'package:zyromate_app/features/leave/model/leave_application_model.dart';
import 'package:zyromate_app/features/leave/model/leave_list_model.dart';

import '../repository/leave_repository.dart';

class LeaveViewModel extends ChangeNotifier {
  final LeaveRepository repository;

  LeaveViewModel(this.repository);

  List<LeaveListModel> leaveList = [];

  bool isLoading = false;

  late String selectedMonth = getCurrentMonth();

  // Get current month
  String getCurrentMonth() {
    const months = [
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
    return months[DateTime.now().month - 1];
  }

  // Apply leave
  Future<bool> applyLeave(LeaveApplicationModel model) async {
    try {
      isLoading = true;
      notifyListeners();
      return await repository.applyLeave(model);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // Fetch leaves
  Future<void> getLeaves({String leaveType = "all", String? month}) async {
    isLoading = true;
    notifyListeners();
    try {
      final userId = await LocalStorage.getUserId();
      final selected = month ?? selectedMonth;
      leaveList = await repository.getLeaves(
        userId: userId!,
        leaveType: leaveType,
        month: selected,
      );
    } catch (e) {
      print("-------------ERROR => $e");
    }
    isLoading = false;
    notifyListeners();
  }
}
