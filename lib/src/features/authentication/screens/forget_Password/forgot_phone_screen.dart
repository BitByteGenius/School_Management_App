import 'package:esc/src/features/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ForgotPhoneScreen extends StatelessWidget {
  ForgotPhoneScreen({super.key});

  final controller = Get.find<AuthController>();
  final phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(title: const Text("Reset Password")),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            const SizedBox(height: 30),

            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: "Phone Number",
                prefixText: "+91 ",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 30),

            Obx(() => ElevatedButton(
              onPressed: controller.isLoading.value
                  ? null
                  : () {
                      if (phoneController.text.length != 10) {
                        Get.snackbar("Error", "Enter valid phone");
                        return;
                      }

                      controller.sendOtpFirebase(phoneController.text);
                    },
              child: controller.isLoading.value
                  ? CircularProgressIndicator()
                  : const Text("Send OTP"),
            )),
          ],
        ),
      ),
    );
  }
}