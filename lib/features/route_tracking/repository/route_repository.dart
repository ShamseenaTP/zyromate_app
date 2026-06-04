import 'package:dio/dio.dart';
import '../../../core/network/dio_client.dart';
import '../model/route_model.dart';

class RouteRepository {
  
  // Fetch route data
  Future<List<RouteModel>> getRoutes() async {
    try {
      final response = await DioClient.dio.get("/attendance/route-list");

      final List data = response.data["route_list"];

      return data.map((e) => RouteModel.fromJson(e)).toList();
    } on DioException catch (e) {
      throw Exception(e.response?.data["message"] ?? "Failed to load routes");
    }
  }
}
