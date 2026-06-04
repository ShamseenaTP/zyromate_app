import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:zyromate_app/features/auth/repository/auth_repository.dart';
import 'package:zyromate_app/features/auth/viewmodel/auth_viewmodel.dart';
import 'package:zyromate_app/features/dashboard/repository/dashboard_repository.dart';
import 'package:zyromate_app/features/dashboard/viewmodel/dashboard_viewmodel.dart';
import 'package:zyromate_app/features/leave/repository/leave_repository.dart';
import 'package:zyromate_app/features/leave/viewmodel/leave_viewmodel.dart';
import 'package:zyromate_app/features/route_tracking/repository/route_repository.dart';
import 'package:zyromate_app/features/route_tracking/viewmodel/route_viewmodel.dart';

final List<SingleChildWidget> providers = [
  ChangeNotifierProvider<AuthViewModel>(
    create: (context) => AuthViewModel(AuthRepository()),
  ),
  ChangeNotifierProvider<DashboardViewModel>(
    create: (context) => DashboardViewModel(DashboardRepository()),
  ),
  ChangeNotifierProvider(
    create: (context) => LeaveViewModel(LeaveRepository()),
  ),
  ChangeNotifierProvider(create: (_) => RouteViewModel(RouteRepository())),
];
