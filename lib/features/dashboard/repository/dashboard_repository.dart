import 'package:dio/dio.dart';
import 'package:zyromate_app/core/network/dio_client.dart';

import '../model/dashboard_model.dart';

class DashboardRepository {
  // Fetch attendance status
  Future<DashboardModel> getAttendanceStatus() async {
    try {
      final response = await DioClient.dio.get("/attendance/status");
      return DashboardModel.fromJson(response.data["attendance"]);
    } on DioException catch (e) {
      throw Exception(
        e.response?.data["message"] ?? "Failed to load dashboard",
      );
    }
  }

  // Add Mark-in Mark-out
  Future<bool> markAttendance({
    required int attendanceStatus,
    required String latitude,
    required String longitude,
  }) async {
    try {
      final response = await DioClient.dio.post(
        "/attendance/mark",
        data: {
          "attendance_status": attendanceStatus,
          "latitude": latitude,
          "longitude": longitude,
        },
      );
      return response.data["status"] == true;
    } on DioException catch (e) {
      throw Exception(
        e.response?.data["message"] ?? "Failed to mark attendance",
      );
    }
  }
}
