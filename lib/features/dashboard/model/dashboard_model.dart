class DashboardModel {
  final String attendanceStatus;
  final String shiftStartTime;
  final String? markInTime;
  final String? markOutTime;

  DashboardModel({
    required this.attendanceStatus,
    required this.shiftStartTime,
    this.markInTime,
    this.markOutTime,
  });

  factory DashboardModel.fromJson(Map<String, dynamic> json) {
    return DashboardModel(
      attendanceStatus: json["attendance_status"] ?? "",
      shiftStartTime: json["shift_start_time"] ?? "",
      markInTime: json["mark_in_time"],
      markOutTime: json["mark_out_time"],
    );
  }
}
