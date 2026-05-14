import 'package:esc/src/features/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});

  final controller = Get.put(AuthController());

  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final phone = TextEditingController();

  final rollNo = TextEditingController();
  final guardian = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Create Account")),
      body: SafeArea(
        child: Obx(() {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [

                // 🔷 NAME
                TextField(
                  controller: name,
                  decoration: const InputDecoration(
                    labelText: "Full Name",
                    prefixIcon: Icon(Icons.person),
                  ),
                ),

                const SizedBox(height: 12),

                // 🔷 EMAIL
                TextField(
                  controller: email,
                  decoration: const InputDecoration(
                    labelText: "Email",
                    prefixIcon: Icon(Icons.email),
                  ),
                ),

                const SizedBox(height: 12),

                // 🔷 PHONE
                TextField(
                  controller: phone,
                  decoration: const InputDecoration(
                    labelText: "Phone Number",
                    prefixIcon: Icon(Icons.phone),
                  ),
                ),

                const SizedBox(height: 12),

                // 🔷 PASSWORD
                TextField(
                  controller: password,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: "Password",
                    prefixIcon: Icon(Icons.lock),
                  ),
                ),

                const SizedBox(height: 16),

                // 🔷 ROLE DROPDOWN
                DropdownButtonFormField<String>(
                  initialValue: controller.selectedRole.value,
                  decoration: const InputDecoration(
                    labelText: "Select Role",
                    prefixIcon: Icon(Icons.work),
                  ),
                  items: ['student', 'teacher'].map((e) {
                    return DropdownMenuItem(
                      value: e,
                      child: Text(e.toUpperCase()),
                    );
                  }).toList(),
                  onChanged: (val) =>
                      controller.selectedRole.value = val!,
                ),

                const SizedBox(height: 16),

                // 🔥 STUDENT FIELDS
                if (controller.selectedRole.value == 'student') ...[

                  // CLASS DROPDOWN (FROM FIREBASE)
                  DropdownButtonFormField<String>(
                    initialValue: controller.selectedClass.value,
                    decoration: const InputDecoration(
                      labelText: "Select Class",
                      prefixIcon: Icon(Icons.class_),
                    ),
                    items: controller.classList.map((c) {
                      return DropdownMenuItem(
                        value: c,
                        child: Text(c),
                      );
                    }).toList(),
                    onChanged: (val) =>
                        controller.selectedClass.value = val,
                  ),

                  const SizedBox(height: 12),

                  // ROLL NO
                  TextField(
                    controller: rollNo,
                    decoration: const InputDecoration(
                      labelText: "Roll Number",
                      prefixIcon: Icon(Icons.confirmation_number),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // GUARDIAN
                  TextField(
                    controller: guardian,
                    decoration: const InputDecoration(
                      labelText: "Guardian Name",
                      prefixIcon: Icon(Icons.family_restroom),
                    ),
                  ),
                ],

                const SizedBox(height: 24),

                // 🔷 BUTTON
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: controller.isLoading.value
                        ? null
                        : () {
                            controller.signup(
                              name: name.text,
                              email: email.text.trim(),
                              password: password.text.trim(),
                              role: controller.selectedRole.value,
                              classId: controller.selectedClass.value,
                              rollNo: rollNo.text,
                              guardianName: guardian.text,
                              phone: phone.text.trim(),
                            );
                          },
                    child: controller.isLoading.value
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text("Create Account"),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}