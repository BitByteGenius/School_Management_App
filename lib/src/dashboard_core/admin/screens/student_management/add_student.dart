import 'package:esc/src/dashboard_core/admin/controller/student_controller/add_student_edit_controller.dart';
import 'package:esc/src/dashboard_core/admin/controller/class_controller.dart';
import 'package:esc/src/dashboard_core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../models/admin_student.model.dart';

class AddEditStudentScreen extends StatefulWidget {
  final StudentModel? student;
  final List<String> classes;

  const AddEditStudentScreen({
    super.key,
    this.student,
    required this.classes,
  });

  @override
  State<AddEditStudentScreen> createState() =>
      _AddEditStudentScreenState();
}

class _AddEditStudentScreenState
    extends State<AddEditStudentScreen> {
  final controller = Get.put(AddEditStudentController());
  final classController = Get.find<ClassController>();

  @override
  void initState() {
    super.initState();
    controller.setStudent(widget.student); // ✅ correct place
  }

  @override
  Widget build(BuildContext context) {
    final student = widget.student;

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: Text(student == null ? "Add Student" : "Edit Student"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            /// ✅ Avatar (FIXED)
            Obx(() {
              ImageProvider? image;

              if (controller.imageFile.value != null) {
                image = FileImage(controller.imageFile.value!);
              } else if (student?.profileImage != null &&
                  student!.profileImage!.isNotEmpty) {
                image = NetworkImage(student.profileImage!);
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

            /// CLASS + ROLL
            Row(
              children: [
                Expanded(
                  child:Obx(() => DropdownButtonFormField<String>(
                     value: controller.selectedClassId.value,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.school),
                      hintText: 'Class',
                      ),
                       items: classController.classes.map((c) {
                      return DropdownMenuItem(
                          value: c.id, // ✅ FIX
                        child: Text("${c.name} - ${c.section}"), // ✅ FIX
                           );
                         }).toList(),
                        onChanged: (val) {
                        controller.selectedClassId.value = val;
                        },
                      )),       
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
                            .map((g) => DropdownMenuItem(
                                  value: g,
                                  child: Text(g),
                                ))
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
                        ? const CircularProgressIndicator(
                            color: Colors.white)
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