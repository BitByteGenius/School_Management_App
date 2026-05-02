import 'package:esc/src/dashboard_core/admin/controller/add_student_edit_controller.dart';
import 'package:esc/src/dashboard_core/admin/controller/class_controller.dart';
import 'package:esc/src/dashboard_core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../models/admin_student.model.dart';

class AddEditStudentScreen extends StatelessWidget {
  final StudentModel? student;
  final List<String> classes;

  AddEditStudentScreen({
    super.key,
    this.student,
    required this.classes,
  });
  final controller = Get.put(AddEditStudentController());
  final classController = Get.put(ClassController());  
  
   
  @override
  Widget build(BuildContext context) {
    controller.setStudent(student);

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: Text(student == null ? "Add Student" : "Edit Student"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            ///  Avatar
            CircleAvatar(
              radius: 50,
              backgroundColor: AppColors.primaryContainer,
              child: Icon(Icons.person, size: 40, color: AppColors.primary),
            ),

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

            /// CLASS + ROLL
            Row(
              children: [
                Expanded(
                  child: Obx(() => DropdownButtonFormField(
                    decoration: InputDecoration(
                     prefixIcon: Icon(Icons.school),
                     hintText: 'Class',
                     ),
                      value: controller.selectedClassId.value,
                      items: classController.classes.map((c) {
                     return DropdownMenuItem(
                      value: c['id'],
                      child: Text("${c['name']} - ${c['section']}"),
                      );
                      }).toList(),
                       onChanged: (val) {
                       controller.selectedClassId.value = val?.toString() ?? '';
                      },
                   ))
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: TextField(
                    controller: controller.rollNumberCtrl,
                    decoration: const InputDecoration(
                      labelText: "Roll No",
                      prefixIcon: Icon(Icons.numbers),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            /// DOB + GENDER
            Row(
              children: [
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

                Expanded(
                  child: Obx(() => DropdownButtonFormField(
                        value: controller.selectedGender.value,
                        decoration: const InputDecoration(
                          labelText: "Gender",
                          prefixIcon: Icon(Icons.people),
                        ),
                        items: ["Male", "Female", "Other"]
                            .map((g) =>
                                DropdownMenuItem(value: g, child: Text(g)))
                            .toList(),
                        onChanged: (val) =>
                            controller.selectedGender.value = val!,
                      )),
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
            Obx(() => SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: controller.isLoading.value
                        ? null
                        : () => controller.saveStudent(student),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                    ),
                    child: controller.isLoading.value
                        ? const CircularProgressIndicator(color: Colors.white)
                        : Text(
                            student == null
                                ? "Add Student"
                                : "Update Student",
                          ),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}