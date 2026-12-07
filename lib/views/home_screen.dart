import 'package:fit_life_mini/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  final authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    final user = authController.currentUser.value;
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text("Home Screen"),
            Obx(() {
              return Text("Hello, ${user?['name'] ?? "user"}");
            }),
            ElevatedButton(
              onPressed: () {
                authController.logout();
              },
              child: const Text('Logout, '),
            ),
          ],
        ),
      ),
    );
  }
}
