import 'package:esc/src/dashboard_core/teachers/controller/teacher_dashboard_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:esc/src/dashboard_core/teachers/controller/home_works_controllers/home_work_controller.dart';
import 'package:esc/src/dashboard_core/teachers/controller/home_works_controllers/homework_file_pick_controller.dart';
import 'package:esc/src/dashboard_core/admin/controller/class_controller.dart';

class AssignHomeworkScreen extends StatelessWidget {
  AssignHomeworkScreen({super.key});

  final teacherController = Get.find<TeacherDashboardController>();
  final HomeworkController controller = Get.put(HomeworkController());
  final HomeworkFileController fileController =
      Get.put(HomeworkFileController());

  final ClassController classController = Get.find<ClassController>();

  final TextEditingController titleCtrl = TextEditingController();
  final TextEditingController descCtrl = TextEditingController();

  final RxnString selectedClass = RxnString();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isTablet = size.width > 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Assign Homework"),
        centerTitle: true,
      ),

      body: Center(
        child: Container(
          width: isTablet ? 600 : double.infinity,
          padding: const EdgeInsets.all(16),

          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                /// ================= TITLE =================
                _sectionTitle("Homework Title"),

                TextField(
                  controller: titleCtrl,
                  decoration: _inputDecoration("Enter title"),
                ),

                const SizedBox(height: 16),

                /// ================= DESCRIPTION =================
                _sectionTitle("Description"),

                TextField(
                  controller: descCtrl,
                  maxLines: 4,
                  decoration: _inputDecoration("Enter description"),
                ),

                const SizedBox(height: 20),

                /// ================= CLASS SELECT =================
                _sectionTitle("Select Class"),

                Obx(() {
                  return DropdownButtonFormField<String>(
                    value: selectedClass.value,
                    decoration: _inputDecoration("Choose Class"),
                    items: classController.classes.map((c) {
                      return DropdownMenuItem(
                        value: c.id,
                        child: Text("${c.name} - ${c.section}"),
                      );
                    }).toList(),
                    onChanged: (val) => selectedClass.value = val,
                  );
                }),

                const SizedBox(height: 20),

                /// ================= FILE UPLOAD =================
                _sectionTitle("Attach File (PDF / Image)"),

                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      ElevatedButton.icon(
                        onPressed: fileController.pickFile,
                        icon: const Icon(Icons.attach_file),
                        label: const Text("Choose File"),
                      ),

                      const SizedBox(width: 10),

                      Expanded(
                        child: Obx(() => Text(
                              fileController.fileName.value.isEmpty
                                  ? "No file selected"
                                  : fileController.fileName.value,
                              overflow: TextOverflow.ellipsis,
                            )),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                /// ================= SUBMIT =================
                Obx(() {
  final isLoading = controller.isLoading.value;

  return SizedBox(
    width: double.infinity,
    height: 50,
    child: ElevatedButton(
      onPressed: isLoading
          ? null
          : () async {
              final id = await controller.assignHomework(
                title: titleCtrl.text,
                description: descCtrl.text,
                classId: selectedClass.value!,
                teacherId: controller.teacherId.value,
                teacherName: controller.teacherName.value,
                dueDate: DateTime.now().add(const Duration(days: 7)),
              );

              if (id != null) {
                Get.snackbar("Done", "Homework Assigned");
                Get.back();
              }
            },
      child: isLoading
          ? const CircularProgressIndicator(color: Colors.white)
          : const Text("Assign Homework"),
    ),
  );
})
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// ================= UI HELPERS =================

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}