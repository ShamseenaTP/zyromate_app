import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:intl/intl.dart';
import 'package:zyromate_app/core/services/location_service.dart';
import 'package:zyromate_app/features/dashboard/viewmodel/dashboard_viewmodel.dart';
import 'package:zyromate_app/widgets/custom_button.dart';

Future<void> showAttendanceBottomSheet({
  required BuildContext context,
  required DashboardViewModel dashboardVm,
  required int attendanceStatus,
}) async {
  final position = await LocationService.getCurrentLocation();

  if (!context.mounted) return;

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              DateFormat("hh:mm:ss a").format(DateTime.now()),
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            Text(DateFormat("dd MMM yyyy").format(DateTime.now())),
            const SizedBox(height: 10),
            Text(
              "Latitude : ${position.latitude}",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              "Longitude : ${position.longitude}",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Container(
              height: 220,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
              ),
              clipBehavior: Clip.hardEdge,
              child: FlutterMap(
                options: MapOptions(
                  initialCenter: LatLng(position.latitude, position.longitude),
                  initialZoom: 16,
                ),
                children: [
                  TileLayer(
                    urlTemplate:
                        'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                    userAgentPackageName: 'com.example.zyromate_app',
                  ),
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: LatLng(position.latitude, position.longitude),
                        width: 50,
                        height: 50,
                        child: const Icon(
                          Icons.location_on,
                          color: Colors.red,
                          size: 40,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: CustomButton(
                text: dashboardVm.dashboardData?.attendanceStatus == "marked_in"
                    ? "Confirm Check Out"
                    : "Confirm Check In",
                fontSize: 14,
                onPressed: () async {
                  await dashboardVm.markAttendance(
                    attendanceStatus:
                        dashboardVm.dashboardData?.attendanceStatus ==
                            "marked_in"
                        ? 2
                        : 1,
                  );
                  if (context.mounted) {
                    Navigator.pop(context);
                  }
                },
                gradientColors: const [
                  Color.fromARGB(255, 18, 47, 34),
                  Color.fromARGB(255, 20, 154, 76),
                ],
              ),
            ),
          ],
        ),
      );
    },
  );
}
