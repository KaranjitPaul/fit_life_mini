import 'package:fit_life_mini/controllers/navigation_controller.dart';
import 'package:fit_life_mini/views/bottom_nav_screens/dashboard_screen.dart';
import 'package:fit_life_mini/views/bottom_nav_screens/reminder_screen.dart';
import 'package:fit_life_mini/views/bottom_nav_screens/setting_screen.dart';
import 'package:fit_life_mini/views/bottom_nav_screens/workout_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  final NavigationController controller = Get.put(NavigationController());

  final List<Widget> screens = [
    DashboardScreen(),
    WorkoutsScreen(),
    RemindersScreen(),
    SettingScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: IndexedStack(
          index: controller.selectedIndex.value,
          children: screens,
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: controller.selectedIndex.value,
          onDestinationSelected: controller.changeTab,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.dashboard_outlined),
              selectedIcon: Icon(Icons.dashboard_rounded),
              label: "Dashboard",
            ),
            NavigationDestination(
              icon: Icon(Icons.fitness_center_outlined),
              selectedIcon: Icon(Icons.fitness_center_rounded),
              label: "Workouts",
            ),
            NavigationDestination(
              icon: Icon(Icons.notifications_outlined),
              selectedIcon: Icon(Icons.notifications_rounded),
              label: "Reminders",
            ),
            NavigationDestination(
              icon: Icon(Icons.settings_outlined),
              selectedIcon: Icon(Icons.settings_rounded),
              label: "Settings",
            ),
          ],
        ),
      ),
    );
  }
}
