import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:zyromate_app/core/services/location_service.dart';
import 'package:zyromate_app/core/services/storage_service.dart';

import '../model/dashboard_model.dart';
import '../repository/dashboard_repository.dart';

class DashboardViewModel extends ChangeNotifier {
  final DashboardRepository repository;

  DashboardViewModel(this.repository);

  DashboardModel? dashboardData;

  String userName = "";
  bool isLoading = false;

  bool get canMarkIn => dashboardData?.attendanceStatus == "not_marked_in";
  bool get canMarkOut => dashboardData?.attendanceStatus == "marked_in";
  bool get isDayCompleted => dashboardData?.attendanceStatus == "marked_out";

  // Fetch user data
  Future<void> getUserData() async {
    userName = await LocalStorage.getUserName() ?? "User";
    notifyListeners();
  }

  // Fetch attendance status
  Future<void> getAttendanceStatus() async {
    try {
      isLoading = true;
      notifyListeners();
      await getUserData();
      dashboardData = await repository.getAttendanceStatus();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // Change attendance status
  Future<void> markAttendance({required dynamic attendanceStatus}) async {
    try {
      isLoading = true;
      notifyListeners();
      Position position = await LocationService.getCurrentLocation();
      final success = await repository.markAttendance(
        attendanceStatus: attendanceStatus,
        latitude: position.latitude.toString(),
        longitude: position.longitude.toString(),
      );
      if (success) {
        await getAttendanceStatus();
      }
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
