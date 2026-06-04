class RouteModel {
  final String date;
  final String markIn;
  final String markOut;
  final double markInLat;
  final double markInLng;
  final double markOutLat;
  final double markOutLng;

  RouteModel({
    required this.date,
    required this.markIn,
    required this.markOut,
    required this.markInLat,
    required this.markInLng,
    required this.markOutLat,
    required this.markOutLng,
  });

  factory RouteModel.fromJson(Map<String, dynamic> json) {
    return RouteModel(
      date: json["date"] ?? "",
      markIn: json["mark_in"] ?? "",
      markOut: json["mark_out"] ?? "",
      markInLat: double.parse(json["mark_in_location"]["latitude"].toString()),
      markInLng: double.parse(json["mark_in_location"]["longitude"].toString()),
      markOutLat: double.parse(
        json["mark_out_location"]["latitude"].toString(),
      ),
      markOutLng: double.parse(
        json["mark_out_location"]["longitude"].toString(),
      ),
    );
  }
  String get markInTime => markIn.split(' ').first;
  String get markOutTime => markOut.split(' ').first;
}
