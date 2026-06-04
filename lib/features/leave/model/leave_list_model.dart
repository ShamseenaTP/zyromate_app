class LeaveListModel {
  final int id;
  final int userId;
  final String leaveMode;
  final String leaveType;
  final String startDate;
  final String endDate;
  final String reason;
  final int status;

  LeaveListModel({
    required this.id,
    required this.userId,
    required this.leaveMode,
    required this.leaveType,
    required this.startDate,
    required this.endDate,
    required this.reason,
    required this.status,
  });

  factory LeaveListModel.fromJson(Map<String, dynamic> json) {
    return LeaveListModel(
      id: json["id"],
      userId: json["user_id"],
      leaveMode: json["leave_mode"] ?? "",
      leaveType: json["leave_type"] ?? "",
      startDate: json["start_date"] ?? "",
      endDate: json["end_date"] ?? "",
      reason: json["reason"] ?? "",
      status: json["status"] ?? 0,
    );
  }
}
