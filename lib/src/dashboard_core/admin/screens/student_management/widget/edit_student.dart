import 'package:esc/src/dashboard_core/admin/controller/student_controller/add_student_edit_controller.dart';
import 'package:esc/src/dashboard_core/admin/controller/class_controller.dart';
import 'package:esc/src/dashboard_core/admin/models/admin_student.model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditStudentScreen extends StatelessWidget {
  final StudentModel student;

  EditStudentScreen({super.key, required this.student});

  final controller = Get.put(AddEditStudentController());
  final classController = Get.find<ClassController>();

  @override
  Widget build(BuildContext context) {
    controller.setStudent(student);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Student"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            /// NAME
            TextField(
              controller: controller.fullNameCtrl,
              decoration: const InputDecoration(labelText: "Full Name"),
            ),

            const SizedBox(height: 12),

            /// CLASS
            Obx(() => DropdownButtonFormField<String>(
                      value: controller.selectedClassId.value,
                          items: classController.classes.map((c) {
                         return DropdownMenuItem(
                         value: c.id, // ✅ FIX
                              child: Text("${c.name} - ${c.section}"), // ✅ FIX
                    );
                          }).toList(),
                          onChanged: (val) {
                    controller.selectedClassId.value = val;
                      },
                        decoration: const InputDecoration(labelText: "Class"),
                  )),
            const SizedBox(height: 12),

            /// ROLL
            TextField(
              controller: controller.rollNumberCtrl,
              decoration: const InputDecoration(labelText: "Roll No"),
            ),

            const SizedBox(height: 12),

            /// GENDER
            Obx(() => DropdownButtonFormField(
              value: controller.selectedGender.value,
              items: ["Male", "Female", "Other"]
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (val) =>
                  controller.selectedGender.value = val.toString(),
              decoration: const InputDecoration(labelText: "Gender"),
            )),

            const SizedBox(height: 12),

            /// GUARDIAN
            TextField(
              controller: controller.guardianNameCtrl,
              decoration: const InputDecoration(labelText: "Guardian Name"),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: controller.guardianPhoneCtrl,
              decoration: const InputDecoration(labelText: "Phone"),
            ),

            const SizedBox(height: 12),

            /// ADDRESS
            TextField(
              controller: controller.addressCtrl,
              decoration: const InputDecoration(labelText: "Address"),
            ),

            const SizedBox(height: 25),

            /// SAVE BUTTON
            Obx(() => SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: controller.isLoading.value
                    ? null
                    : () async {
                        await controller.saveStudent(student);
                        Get.back(); // return to profile
                      },
                child: controller.isLoading.value
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("Update Student"),
              ),
            ))
          ],
        ),
      ),
    );
  }
}