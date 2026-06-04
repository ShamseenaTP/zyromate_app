import 'package:flutter/material.dart';
import 'package:zyromate_app/features/auth/view/splash_screen.dart';
import 'package:zyromate_app/features/leave/view/apply_leave_screen.dart';
import 'package:zyromate_app/features/leave/view/leave_list_screen.dart';
import 'package:zyromate_app/features/route_tracking/view/route_list_screen.dart';
import '../../features/auth/view/login_screen.dart';
import '../../features/auth/view/create_account_screen.dart';
import '../../features/dashboard/view/dashboard_screen.dart';

class AppRoutes {
  static const splash = "/splash";
  static const login = '/login';
  static const createAccount = '/create-account';
  static const dashboard = '/dashboard';
  static const applyLeave = "/apply-leave";
  static const leaveList = "/leave-list";
  static const routeList = "/route-list";

  static Map<String, WidgetBuilder> routes = {
    AppRoutes.splash: (_) => const SplashScreen(),
    login: (_) => const LoginScreen(),
    createAccount: (_) => const CreateAccountScreen(),
    dashboard: (_) => const DashboardScreen(),
    applyLeave: (_) => const LeaveApplyScreen(),
    leaveList: (_) => const LeaveListScreen(),
    routeList: (_) => const RouteListScreen(),
  };
}
