import 'package:esc/src/features/authentication/screens/forget_Password/forgot_phone_screen.dart';
import 'package:esc/src/features/authentication/screens/signup/signup_screen.dart';
import 'package:esc/src/features/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final controller = Get.put(AuthController());

  final email = TextEditingController();
  final password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Obx(() {
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [

                const SizedBox(height: 60),

                // 🔷 LOGO / TITLE
                const Icon(Icons.school, size: 80, color: Colors.blue),
                const SizedBox(height: 10),

                const Text(
                  "Welcome Back",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                const Text(
                  "Login to continue",
                  style: TextStyle(color: Colors.grey),
                ),

                const SizedBox(height: 40),

                // 🔷 CARD UI
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 10,
                        color: Colors.black12,
                      )
                    ],
                  ),
                  child: Column(
                    children: [

                      // 🔷 ROLE DROPDOWN
                      DropdownButtonFormField<String>(
                        value: controller.selectedRole.value,
                        decoration: const InputDecoration(
                          labelText: "Login As",
                          prefixIcon: Icon(Icons.person_outline),
                        ),
                        items: ['admin', 'teacher', 'student'].map((e) {
                          return DropdownMenuItem(
                            value: e,
                            child: Text(e.toUpperCase()),
                          );
                        }).toList(),
                        onChanged: (val) =>
                            controller.selectedRole.value = val!,
                      ),

                      const SizedBox(height: 16),

                      // 🔷 EMAIL
                      TextField(
                        controller: email,
                        decoration: const InputDecoration(
                          labelText: "Email",
                          prefixIcon: Icon(Icons.email),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // 🔷 PASSWORD
                      TextField(
                        controller: password,
                        obscureText: true,
                        decoration: const InputDecoration(
                          labelText: "Password",
                          prefixIcon: Icon(Icons.lock),
                        ),
                      ),

                      const SizedBox(height: 24),

                      // 🔷 LOGIN BUTTON
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: controller.isLoading.value
                              ? null
                              : () {
                                  controller.login(
                                    email.text.trim(),
                                    password.text.trim(),
                                  );
                                },
                          child: controller.isLoading.value
                              ? const CircularProgressIndicator(
                                  color: Colors.white,
                                )
                              : const Text("Login"),
                        ),
                      ),
                    ],
                  ),
                ),
               
                const SizedBox(height: 15),

                // 🔥 CONDITIONAL SIGNUP (HIDE FOR ADMIN)
                if (controller.selectedRole.value != 'admin')

                // 🔷 FORGOT PASSWORD===============
                Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Get.to(() => ForgotPhoneScreen());
                  },
                  child: Text("Forgot Password?"),
                ),
              ),
              
                 if (controller.selectedRole.value != 'admin')
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Don't have an account? "),
                      TextButton(
                        onPressed: () =>
                            Get.to(() => SignupScreen()),
                        child: const Text("Create Account"),
                      ),
                    ],
                  ),

                const SizedBox(height: 20),
              ],
            ),
          );
        }),
      ),
    );
  }
}