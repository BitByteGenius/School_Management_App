import 'package:esc/src/features/controllers/auth_controller.dart';
import 'package:esc/src/utils/constants/image_string.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RoleSelectionScreen extends StatelessWidget {
  final controller = Get.put(AuthController());

   RoleSelectionScreen({super.key});

  Widget roleTile(String title, String role) {
    return GestureDetector(
      onTap: () {
        controller.selectedRole.value = role;
        Get.toNamed('/login');
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          children: [
            const Icon(Icons.school, size: 30),
            const SizedBox(width: 12),
            Text(title, style: const TextStyle(fontSize: 16)),
            const Spacer(),
            const Icon(Icons.arrow_forward_ios, size: 16)
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
          const SizedBox(height: 80),
            Image.asset(
              TImages.tWelcomeLogo,
           width: 140,
            height: 140,
           fit: BoxFit.cover,
           ),
           const SizedBox(height: 40),
            const Text("Welcome to NEPNI",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),

            const SizedBox(height: 30),

            roleTile("Administrator", "admin"),
            roleTile("Teacher", "teacher"),
            roleTile("Student / Parent", "student"),
          ],
        ),
      ),
    );
  }
}