import 'package:dio/dio.dart';
import 'package:zyromate_app/features/leave/model/leave_application_model.dart';
import 'package:zyromate_app/features/leave/model/leave_list_model.dart';

import '../../../core/network/dio_client.dart';

class LeaveRepository {

  // Apply leave
  Future<bool> applyLeave(LeaveApplicationModel model) async {
    try {
      final response = await DioClient.dio.post(
        "/apply-leave",
        data: model.toJson(),
      );
      return response.data["status"] == true;
    } on DioException catch (e) {
      throw Exception(
        e.response?.data["message"] ?? "Leave Application Failed",
      );
    }
  }

  // Fetch leaves
  Future<List<LeaveListModel>> getLeaves({
    required int userId,
    required String leaveType,
    required String month,
  }) async {
    try {
      final response = await DioClient.dio.post(
        "/leaves",
        data: {"employee_id": userId, "leave_type": leaveType, "month": month},
      );
      final List data = response.data["sales_executive_leaves"];
      return data.map((e) => LeaveListModel.fromJson(e)).toList();
    } on DioException catch (e) {
      throw Exception(e.response?.data["message"] ?? "Failed to fetch leaves");
    }
  }
}
