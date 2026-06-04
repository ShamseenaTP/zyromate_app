import 'package:flutter/material.dart';

import '../model/route_model.dart';
import '../repository/route_repository.dart';

class RouteViewModel extends ChangeNotifier {
  final RouteRepository repository;

  RouteViewModel(this.repository);

  bool isLoading = false;

  List<RouteModel> routes = [];

  // Fetch route data
  Future<void> getRoutes() async {
    try {
      isLoading = true;
      notifyListeners();
      routes = await repository.getRoutes();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
