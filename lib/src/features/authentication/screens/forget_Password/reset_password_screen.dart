import 'package:esc/src/features/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ResetPasswordScreen extends StatelessWidget {
  ResetPasswordScreen({super.key});

  final controller = Get.find<AuthController>();
  final passController = TextEditingController();
  final confirmController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Set New Password")),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            TextField(
              controller: passController,
              obscureText: true,
              decoration: InputDecoration(labelText: "New Password"),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: confirmController,
              obscureText: true,
              decoration: InputDecoration(labelText: "Confirm Password"),
            ),

            const SizedBox(height: 30),

            Obx(() => ElevatedButton(
              onPressed: controller.isLoading.value
                  ? null
                  : () {
                      if (passController.text != confirmController.text) {
                        Get.snackbar("Error", "Passwords do not match");
                        return;
                      }

                      controller.updateNewPassword(passController.text);
                    },
              child: controller.isLoading.value
                  ? CircularProgressIndicator()
                  : const Text("Update Password"),
            )),
          ],
        ),
      ),
    );
  }
}