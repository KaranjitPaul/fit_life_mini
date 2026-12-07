import 'package:fit_life_mini/controllers/auth_controller.dart';
import 'package:fit_life_mini/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  final AuthController controller = Get.put(AuthController());

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsetsGeometry.symmetric(
                vertical: 32,
                horizontal: 24,
              ),
              child: Form(
                key: controller.loginFormKey,
                child: Column(
                  crossAxisAlignment: .stretch,
                  children: [
                    Align(
                      alignment: Alignment.center,
                      child: Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: colors.primaryContainer,
                          borderRadius: BorderRadius.circular(28),
                        ),
                        child: Icon(
                          Icons.fitness_center,
                          size: 52,
                          color: colors.primary,
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    Text(
                      'FitLife Mini',
                      textAlign: .center,
                      style: textTheme.displaySmall!.copyWith(
                        fontWeight: .bold,
                      ),
                    ),

                    const SizedBox(height: 32),

                    TextFormField(
                      controller: controller.emailController,
                      keyboardType: .emailAddress,
                      decoration: InputDecoration(
                        labelText: "Email",
                        hintText: "Enter your email",
                        prefixIcon: Icon(Icons.email_outlined),
                        border: OutlineInputBorder(
                          borderSide: BorderSide(width: 2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Email required";
                        } else if (!value.contains("@") ||
                            !value.contains(".")) {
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
                            onPressed: () =>
                                controller.togglePasswordVisibility(),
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

                    SizedBox(height: 28),

                    SizedBox(
                      height: 56,
                      child: FilledButton(
                        onPressed: controller.login,
                        child: Text("Login"),
                      ),
                    ),

                    SizedBox(height: 24),

                    Row(
                      children: [
                        const Expanded(child: Divider()),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Text(
                            "OR",
                            style: textTheme.labelMedium!.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ),
                        const Expanded(child: Divider()),
                      ],
                    ),

                    SizedBox(height: 24),

                    SizedBox(
                      height: 56,
                      child: OutlinedButton(
                        onPressed: () {
                          Get.snackbar("Feature not added yet", "");
                        },
                        child: Text("Continue as a guest"),
                      ),
                    ),

                    SizedBox(height: 32),

                    Wrap(
                      alignment: WrapAlignment.center,
                      children: [
                        Text(
                          "Don't have an account? ",
                          style: textTheme.bodyMedium,
                        ),
                        GestureDetector(
                          onTap: () {
                            Get.toNamed(AppRoutes.signup);
                          },
                          child: Text(
                            'Sign Up',
                            style: textTheme.bodyMedium?.copyWith(
                              color: colors.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
