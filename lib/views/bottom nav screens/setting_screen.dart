import 'package:fit_life_mini/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingScreen extends StatelessWidget {
  SettingScreen({super.key});
  final AuthController authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            Spacer(),
            SizedBox(
              height: 56,
              child: FilledButton(
                onPressed: authController.logout,
                child: Text("Log out"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
