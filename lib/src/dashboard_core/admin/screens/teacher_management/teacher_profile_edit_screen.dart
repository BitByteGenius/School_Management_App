import 'package:esc/src/dashboard_core/admin/controller/class_controller.dart';
import 'package:esc/src/dashboard_core/admin/controller/subjects_controller.dart';
import 'package:esc/src/dashboard_core/admin/controller/teacher_controller/attendence&profile_teacher_controller.dart';
import 'package:esc/src/dashboard_core/admin/models/teacher_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddEditTeacherScreen extends StatefulWidget {
  final TeacherModel? teacher;

  const AddEditTeacherScreen({super.key, this.teacher});

  @override
  State<AddEditTeacherScreen> createState() => _State();
}

class _State extends State<AddEditTeacherScreen> {
  final controller = Get.put(AddEditTeacherController());
  final subjectController = Get.find<SubjectController>();
  final classController = Get.find<ClassController>();

  @override
  void initState() {
    super.initState();
    controller.setTeacher(widget.teacher);
  }

  @override
Widget build(BuildContext context) {
  final w = MediaQuery.of(context).size.width;
  final isTablet = w > 600;

  return Scaffold(
    backgroundColor: const Color(0xffF5F7FB),

    appBar: AppBar(
      elevation: 0,
      backgroundColor: Colors.white,
      centerTitle: true,
      title: Text(
        widget.teacher == null ? "Add Teacher" : "Edit Teacher",
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
    ),

    body: Obx(() {
      return Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),

          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: isTablet ? 700 : double.infinity,
            ),

            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  )
                ],
              ),

              child: Column(
                children: [

                  // ================= IMAGE =================
                  GestureDetector(
                    onTap: () {},
                    child: Obx(() {
                      return Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.blue.shade200,
                            width: 3,
                          ),
                        ),

                        child: CircleAvatar(
                          radius: isTablet ? 60 : 45,
                          backgroundColor: Colors.grey.shade100,
                          backgroundImage:
                              controller.imageFile.value != null
                                  ? FileImage(controller.imageFile.value!)
                                  : null,

                          child: controller.imageFile.value == null
                              ? const Icon(
                                  Icons.camera_alt,
                                  size: 30,
                                  color: Colors.blue,
                                )
                              : null,
                        ),
                      );
                    }),
                  ),

                  const SizedBox(height: 20),

                  // ================= INPUT FIELDS =================
                  _field(controller.fullNameCtrl, "Full Name"),
                  _field(controller.phoneCtrl, "Phone"),
                  _field(controller.emailCtrl, "Email"),

                  const SizedBox(height: 15),

                  // ================= SUBJECT =================
                  Obx(() {
                    return _dropdown(
                      label: "Subject",
                      value: (controller.selectedSubjectId.value ?? '').isEmpty
                          ? null
                          : controller.selectedSubjectId.value,
                      items: subjectController.subjects.map((s) {
                        return DropdownMenuItem(
                          value: s.id,
                          child: Text(s.name),
                        );
                      }).toList(),
                      onChanged: (v) =>
                          controller.selectedSubjectId.value = v ?? '',
                    );
                  }),

                  const SizedBox(height: 15),

                  // ================= CLASS + PERIOD =================
                  Row(
                    children: [
                      Expanded(
                        child: _dropdown(
                          label: "Class",
                          value: controller.selectedClass.value.isEmpty
                              ? null
                              : controller.selectedClass.value,
                          items: classController.classes.map((c) {
                            final name = "${c.name}-${c.section}";
                            return DropdownMenuItem(
                              value: name,
                              child: Text(name),
                            );
                          }).toList(),
                          onChanged: (v) =>
                              controller.selectedClass.value = v ?? '',
                        ),
                      ),

                      const SizedBox(width: 10),

                      Expanded(
                        child: _dropdown(
                          label: "Period",
                          value: controller.selectedPeriod.value,
                          items: ["1st", "2nd", "3rd", "4th", "5th", "6th"]
                              .map((e) => DropdownMenuItem(
                                    value: e,
                                    child: Text(e),
                                  ))
                              .toList(),
                          onChanged: (v) =>
                              controller.selectedPeriod.value = v ?? '1st',
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  // ================= DAY + ADD =================
                  Row(
                    children: [
                      Expanded(
                        child: _dropdown(
                          label: "Day",
                          value: controller.selectedDay.value,
                          items: [
                            "Monday",
                            "Tuesday",
                            "Wednesday",
                            "Thursday",
                            "Friday",
                            "Saturday",
                          ]
                              .map((e) => DropdownMenuItem(
                                    value: e,
                                    child: Text(e),
                                  ))
                              .toList(),
                          onChanged: (v) =>
                              controller.selectedDay.value = v ?? 'Monday',
                        ),
                      ),

                      const SizedBox(width: 10),

                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 14,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: controller.addSchedule,
                        child: const Text("+ ADD"),
                      )
                    ],
                  ),

                  const SizedBox(height: 20),

                  // ================= SCHEDULE LIST =================
                  /// ================= SCHEDULE LIST =================
Obx(() {
  return Column(
    children: List.generate(
      controller.schedules.length,
      (index) {
        final s = controller.schedules[index];

        final subjectName = subjectController.subjects
            .firstWhere(
              (e) => e.id == s.subjectId,
              orElse: () =>
                  subjectController.subjects.first,
            )
            .name;

        return Dismissible(
          key: Key(
            "${s.className}-${s.period}-${s.day}-$index",
          ),

          direction: DismissDirection.endToStart,

          background: Container(
            margin: const EdgeInsets.only(bottom: 10),

            padding: const EdgeInsets.symmetric(
              horizontal: 20,
            ),

            alignment: Alignment.centerRight,

            decoration: BoxDecoration(
              color: Colors.red.shade400,

              borderRadius: BorderRadius.circular(14),
            ),

            child: const Row(
              mainAxisAlignment: MainAxisAlignment.end,

              children: [
                Icon(
                  Icons.delete,
                  color: Colors.white,
                ),

                SizedBox(width: 8),

                Text(
                  "Remove",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          onDismissed: (_) {
            controller.removeSchedule(index);

            Get.snackbar(
              "Removed",
              "Schedule removed",
              snackPosition: SnackPosition.BOTTOM,
            );
          },

          child: Container(
            margin: const EdgeInsets.only(bottom: 10),

            padding: const EdgeInsets.all(14),

            decoration: BoxDecoration(
              color: Colors.grey.shade100,

              borderRadius: BorderRadius.circular(14),

              border: Border.all(
                color: Colors.grey.shade300,
              ),
            ),

            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [
                Text(
                  "Class: ${s.className}",
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 4),

                Text("Period: ${s.period}"),

                Text("Subject: $subjectName"),

                Text("Day: ${s.day}"),
              ],
            ),
          ),
        );
      },
    ),
  );
}),

                  const SizedBox(height: 20),

                  // ================= SAVE BUTTON =================
                  Obx(() {
                    return SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        onPressed: controller.isLoading.value
                            ? null
                            : () =>
                                controller.saveTeacher(widget.teacher),
                        child: controller.isLoading.value
                            ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                            : const Text("Save Teacher"),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ),
      );
    }),
  );
}
}

Widget _field(TextEditingController c, String label) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: TextField(
      controller: c,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.grey.shade50,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
  );
}

Widget _dropdown({
  required String label,
  required String? value,
  required List<DropdownMenuItem<String>> items,
  required Function(String?) onChanged,
}) {
  return DropdownButtonFormField<String>(
    initialValue: value,
    items: items,
    onChanged: onChanged,
    decoration: InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Colors.grey.shade50,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  );
}