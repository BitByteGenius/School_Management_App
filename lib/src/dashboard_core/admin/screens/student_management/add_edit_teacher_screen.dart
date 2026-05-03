import 'package:esc/src/dashboard_core/admin/controller/student_controller/add_edit_teacher_controller.dart';
import 'package:esc/src/dashboard_core/admin/controller/class_controller.dart';
import 'package:esc/src/dashboard_core/admin/controller/subjects_controller.dart';
import 'package:esc/src/dashboard_core/admin/models/teacher_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddEditTeacherScreen extends StatefulWidget {
  final TeacherModel? teacher;

  const AddEditTeacherScreen({super.key, this.teacher});

  @override
  State<AddEditTeacherScreen> createState() => _AddEditTeacherScreenState();
}

class _AddEditTeacherScreenState extends State<AddEditTeacherScreen> {
  final controller = Get.put(AddEditTeacherController());

  final subjectController = Get.put(SubjectController());
  final classController = Get.put(ClassController());


  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.setTeacher(widget.teacher);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            Text(widget.teacher == null ? "Add Teacher" : "Edit Teacher"),
      ),

      body: Obx(() {
        final subjects = subjectController.subjects; // 🔥 from Firebase
          final classes = classController.classes; // ✅ ADD THIS


        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              /// IMAGE
              Obx(() {
                ImageProvider? image;

                if (controller.imageFile.value != null) {
                  image = FileImage(controller.imageFile.value!);
                } else if (widget.teacher?.profileImage != null &&
                    widget.teacher!.profileImage!.isNotEmpty) {
                  image = NetworkImage(widget.teacher!.profileImage!);
                }

                return GestureDetector(
                  onTap: controller.pickImage,
                  child: CircleAvatar(
                    radius: 50,
                    backgroundImage: image,
                    child: image == null
                        ? const Icon(Icons.camera_alt)
                        : null,
                  ),
                );
              }),

              const SizedBox(height: 16),

              TextField(
                controller: controller.fullNameCtrl,
                decoration: const InputDecoration(labelText: "Full Name"),
              ),

              TextField(
                controller: controller.phoneCtrl,
                decoration: const InputDecoration(labelText: "Phone"),
              ),

              TextField(
                controller: controller.emailCtrl,
                decoration: const InputDecoration(labelText: "Email"),
              ),

              const SizedBox(height: 16),

              /// SUBJECT FROM FIREBASE
              DropdownButtonFormField<String>(
                value: controller.selectedSubjectId.value,
                items: subjects.map((s) {
                  return DropdownMenuItem(
                    value: s.id,
                    child: Text(s.name),
                  );
                }).toList(),
                onChanged: (val) =>
                    controller.selectedSubjectId.value = val,
                decoration:
                    const InputDecoration(labelText: "Subject"),
              ),

              const SizedBox(height: 20),

              /// CLASSES (STATIC OR FIREBASE LATER)
              Wrap(
                spacing: 8,
                children: classes.map((c) {

                     final className = "${c.name}-${c.section}";

                    final selected =
                       controller.assignedClasses.contains(className);

                        return ChoiceChip(
                      label: Text(className),
                   selected: selected,
                   onSelected: (v) {
                   if (v) {
                        controller.assignedClasses.add(className);
                  } else {
                  controller.assignedClasses.remove(className);
                  }
                    },
                  );
                  }).toList(),
              ),

              const SizedBox(height: 30),

              Obx(() => SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: controller.isLoading.value
                          ? null
                          : () =>
                              controller.saveTeacher(widget.teacher),
                      child: controller.isLoading.value
                          ? const CircularProgressIndicator()
                          : Text(widget.teacher == null
                              ? "Add Teacher"
                              : "Update Teacher"),
                    ),
                  )),
            ],
          ),
        );
      }),
    );
  }
}