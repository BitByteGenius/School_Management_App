import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:esc/src/dashboard_core/student/controller/update_student_profile_controller.dart';
import 'package:esc/src/dashboard_core/admin/controller/class_controller.dart';
import 'package:esc/src/dashboard_core/constants/app_colors.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StudentProfileEditScreen extends StatefulWidget {
  const StudentProfileEditScreen({super.key});

  @override
  State<StudentProfileEditScreen> createState() =>
      _StudentProfileEditScreenState();
}

class _StudentProfileEditScreenState
    extends State<StudentProfileEditScreen> {
  final controller = Get.put(AddEditStudentController());
  final classController = Get.find<ClassController>();

  @override
  void initState() {
    super.initState();
    loadStudent();
  }

  // ================= LOAD STUDENT =================
  Future<void> loadStudent() async {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    final doc = await FirebaseFirestore.instance
        .collection("students")
        .doc(uid)
        .get();

    if (!doc.exists) return;

    final data = doc.data()!;

    controller.fullNameCtrl.text =
        data["studentName"] ?? data["fullName"] ?? "";

    controller.rollNumberCtrl.text =
        data["rollNo"] ?? data["rollNumber"] ?? "";

    controller.selectedClassId.value = data["classId"];
    controller.selectedGender.value = data["gender"] ?? "Male";

    controller.guardianNameCtrl.text = data["guardianName"] ?? "";
    controller.guardianPhoneCtrl.text = data["guardianPhone"] ?? "";
    controller.addressCtrl.text = data["address"] ?? "";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: const Text("My Profile"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            /// ================= AVATAR (same style) =================
            Obx(() {
              ImageProvider? image;

              if (controller.imageFile.value != null) {
                image = FileImage(controller.imageFile.value!);
              }

              return GestureDetector(
                onTap: controller.pickImage,
                child: CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.grey.shade200,
                  backgroundImage: image,
                  child: image == null
                      ? const Icon(Icons.camera_alt, size: 30)
                      : null,
                ),
              );
            }),

            const SizedBox(height: 30),

            /// NAME
            TextField(
              controller: controller.fullNameCtrl,
              decoration: const InputDecoration(
                labelText: "Full Name",
                prefixIcon: Icon(Icons.person),
              ),
            ),

            const SizedBox(height: 16),

            /// CLASS + ROLL (same UI layout)
            Row(
              children: [

                /// CLASS
                Expanded(
                  child: Obx(() {
  final className = classController.classes
      .firstWhereOrNull(
          (c) => c.id == controller.selectedClassId.value)
      ?.name;

  return InputDecorator(
    decoration: const InputDecoration(
      labelText: "Class",
      prefixIcon: Icon(Icons.school),
    ),
    child: Text(
      className != null ? className : "Not Assigned",
      style: const TextStyle(fontSize: 16),
    ),
  );
}),
                ),

                const SizedBox(width: 10),

                /// ROLL NO
                Expanded(
                  child: TextField(
  controller: controller.rollNumberCtrl,
  readOnly: true,
  enabled: false,
  decoration: const InputDecoration(
    labelText: "Roll No",
    prefixIcon: Icon(Icons.numbers),
  ),
)
                ),
              ],
            ),

            const SizedBox(height: 16),

            /// DOB + GENDER
            Row(
              children: [

                /// DOB
                Expanded(
                  child: TextField(
                    controller: controller.dobCtrl,
                    readOnly: true,
                    decoration: const InputDecoration(
                      labelText: "DOB",
                      prefixIcon: Icon(Icons.calendar_today),
                    ),
                    onTap: () async {
                      final date = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(1990),
                        lastDate: DateTime.now(),
                      );

                      if (date != null) {
                        controller.dobCtrl.text =
                            date.toIso8601String().split('T').first;
                      }
                    },
                  ),
                ),

                const SizedBox(width: 10),

                /// GENDER
                Expanded(
                  child: Obx(
                    () => DropdownButtonFormField(
                      value: controller.selectedGender.value,
                      decoration: const InputDecoration(
                        labelText: "Gender",
                        prefixIcon: Icon(Icons.people),
                      ),
                      items: ["Male", "Female", "Other"]
                          .map((g) => DropdownMenuItem(
                                value: g,
                                child: Text(g),
                              ))
                          .toList(),
                      onChanged: (val) =>
                          controller.selectedGender.value = val!,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// GUARDIAN
            TextField(
              controller: controller.guardianNameCtrl,
              decoration: const InputDecoration(
                labelText: "Guardian Name",
                prefixIcon: Icon(Icons.family_restroom),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: controller.guardianPhoneCtrl,
              decoration: const InputDecoration(
                labelText: "Phone",
                prefixIcon: Icon(Icons.phone),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: controller.addressCtrl,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: "Address",
                prefixIcon: Icon(Icons.home),
              ),
            ),

            const SizedBox(height: 30),

            /// SAVE BUTTON
            Obx(
              () => SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: controller.isLoading.value
                      ? null
                      : () {
                          controller.saveStudent(
                            oldStudent: null,
                            isSelfEdit: true,
                          );
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                  ),
                  child: controller.isLoading.value
                      ? const CircularProgressIndicator(
                          color: Colors.white,
                        )
                      : const Text("Update Profile"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}