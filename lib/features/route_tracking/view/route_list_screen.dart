import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zyromate_app/core/constants/app_colors.dart';
import 'package:zyromate_app/features/route_tracking/view/route_detail_screen.dart';
import 'package:zyromate_app/features/route_tracking/viewmodel/route_viewmodel.dart';
import 'package:zyromate_app/widgets/custom_app_bar.dart';
import 'package:zyromate_app/widgets/custom_text.dart';

class RouteListScreen extends StatefulWidget {
  const RouteListScreen({super.key});

  @override
  State<RouteListScreen> createState() => _RouteListScreenState();
}

class _RouteListScreenState extends State<RouteListScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final routeVm = Provider.of<RouteViewModel>(context, listen: false);
      routeVm.getRoutes();
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: CustomAppBar(),
        body: Padding(
          padding: const EdgeInsets.only(left: 10, right: 10),
          child: Column(
            children: [
              CustomText(text: 'My Route', fontSize: 25),
              SizedBox(height: 20),
              // Search Bar
              Container(
                height: 40,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: AppColors.black),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(horizontal: 25),
                    hintText: "Search",
                    hintStyle: TextStyle(
                      fontSize: 14,
                      color: AppColors.hintTextGrey,
                    ),
                    suffixIcon: Icon(Icons.close),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              // List View
              Expanded(
                child: Consumer<RouteViewModel>(
                  builder: (context, routeVm, child) {
                    if (routeVm.isLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (routeVm.routes.isEmpty) {
                      return const Center(
                        child: Text(
                          "No Routes Found",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      );
                    }
                    return ListView.builder(
                      itemCount: routeVm.routes.length,
                      itemBuilder: (context, index) {
                        final item = routeVm.routes[index];
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => RouteMapScreen(route: item),
                              ),
                            );
                          },
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.hintTextGrey.withOpacity(
                                    0.3,
                                  ),
                                  blurRadius: 10,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                Image.asset(
                                  'assets/icons/profile ico.png',
                                  height: 40,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.date,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 5),
                                      Text(
                                        "Marked in at ${item.markInTime} | Marked out at ${item.markOutTime}",
                                        style: TextStyle(fontSize: 12),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
