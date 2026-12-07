import 'package:fit_life_mini/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});

  final AuthController controller = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text("Create an Account")),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24),
          child: Form(
            key: controller.signupFormKey,
            child: Column(
              crossAxisAlignment: .stretch,
              children: [
                Text(
                  "Get Started",
                  style: textTheme.headlineMedium!.copyWith(fontWeight: .bold),
                ),

                SizedBox(height: 8),

                Text(
                  "Create an account to start tracking your fitness journey.",
                  style: textTheme.bodyLarge!.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),

                SizedBox(height: 32),

                TextFormField(
                  controller: controller.nameController,
                  keyboardType: .name,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.person_outline_rounded),
                    labelText: "Name",
                    hintText: "Enter your name",
                    border: OutlineInputBorder(
                      borderSide: BorderSide(width: 2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Name required";
                    } else {
                      return null;
                    }
                  },
                ),

                SizedBox(height: 16),

                TextFormField(
                  controller: controller.emailController,
                  keyboardType: .emailAddress,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.email_outlined),
                    labelText: "Email",
                    hintText: "Enter your email address",
                    border: OutlineInputBorder(
                      borderSide: BorderSide(width: 2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Email required";
                    } else if (!value.contains("@") || !value.contains(".")) {
                      return "Please enter a valid email";
                    } else {
                      return null;
                    }
                  },
                ),

                SizedBox(height: 16),

                Obx(
                  () => TextFormField(
                    controller: controller.passwordController,
                    obscureText: controller.isPasswordVisible.value,
                    decoration: InputDecoration(
                      labelText: "Password",
                      hintText: "Enter your password",
                      prefixIcon: Icon(Icons.lock_outline),
                      suffixIcon: IconButton(
                        onPressed: () => controller.togglePasswordVisibility(),
                        icon: Icon(
                          controller.isPasswordVisible.value
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(width: 2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Password required";
                      } else if (value.length < 6) {
                        return "Password must be longer than 6 character";
                      } else {
                        return null;
                      }
                    },
                  ),
                ),

                SizedBox(height: 16),

                Obx(
                  () => TextFormField(
                    controller: controller.confirmPasswordController,
                    obscureText: controller.isConfirmPasswordVisible.value,
                    decoration: InputDecoration(
                      labelText: "Confirm Password",
                      hintText: "Enter same password",
                      prefixIcon: Icon(Icons.lock_outline),
                      suffixIcon: IconButton(
                        onPressed: () =>
                            controller.toggleConfirmPasswordVisibility(),
                        icon: Icon(
                          controller.isConfirmPasswordVisible.value
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(width: 2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Confirm Password required";
                      } else if (value != controller.passwordController.text) {
                        return "Password must be same";
                      } else {
                        return null;
                      }
                    },
                  ),
                ),

                SizedBox(height: 28),

                SizedBox(
                  height: 56,
                  child: FilledButton(
                    onPressed: controller.signup,
                    child: Text("Sign Up"),
                  ),
                ),

                SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
