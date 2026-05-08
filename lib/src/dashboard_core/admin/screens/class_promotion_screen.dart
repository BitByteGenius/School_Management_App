import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:esc/src/dashboard_core/admin/controller/class_promotion_controller.dart';
import 'package:esc/src/dashboard_core/admin/models/admin_student.model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StudentListByClassScreen extends StatelessWidget {
  final String classId;
  final String className;

  const StudentListByClassScreen({
    super.key,
    required this.classId,
    required this.className,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ClassPromotionController>();

    return Scaffold(
      appBar: AppBar(
        title: Text("Students - $className"),
        actions: [
          Obx(() {
            if (controller.selectedStudents.isEmpty) {
              return const SizedBox();
            }
            return IconButton(
              icon: const Icon(Icons.clear),
              onPressed: controller.clearSelection,
            );
          })
        ],
      ),

      body: Column(
        children: [

          /// ================= STUDENT LIST =================
          Expanded(
            child: StreamBuilder<List<StudentModel>>(
              stream: controller.getStudentsByClassId(classId),

              builder: (context, snapshot) {
                if (snapshot.connectionState ==
                    ConnectionState.waiting) {
                  return const Center(
                      child: CircularProgressIndicator());
                }

                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(
                    child: Text("No Students Found"),
                  );
                }

                final students = snapshot.data!;

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: students.length,

                  itemBuilder: (context, index) {
                    final s = students[index];

                    /// 🔥 FIXED: Obx ONLY around reactive part
                    return Obx(() {
                      final isSelected =
                          controller.selectedStudents.contains(s.id);

                      return GestureDetector(
                        onTap: () {
                          controller.toggleSelection(s.id!);
                        },

                        child: Container(
                          margin: const EdgeInsets.only(bottom: 12),

                          decoration: BoxDecoration(
                            color: isSelected
                                ? Colors.blue.shade50
                                : Colors.white,

                            borderRadius: BorderRadius.circular(16),

                            border: Border.all(
                              color: isSelected
                                  ? Colors.blue
                                  : Colors.transparent,
                            ),

                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 10,
                              )
                            ],
                          ),

                          child: ListTile(
                            leading: CircleAvatar(
                              child: Text(
                                s.rollNumber?.toString() ?? "-",
                              ),
                            ),

                            title: Text(s.fullName),

                            subtitle:
                                Text("Class: ${s.displayClass}"),

                            trailing: Icon(
                              isSelected
                                  ? Icons.check_circle
                                  : Icons.circle_outlined,
                              color: isSelected
                                  ? Colors.blue
                                  : Colors.grey,
                            ),
                          ),
                        ),
                      );
                    });
                  },
                );
              },
            ),
          ),

          /// ================= ACTION BAR =================
          Obx(() {
            if (controller.selectedStudents.isEmpty) {
              return const SizedBox();
            }

            return Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                  )
                ],
              ),

              child: Row(
                children: [
                  Text(
                    "${controller.selectedStudents.length} selected",
                    style: const TextStyle(
                        fontWeight: FontWeight.bold),
                  ),

                  const Spacer(),

                  ElevatedButton.icon(
                    onPressed: () {
                      _showPromoteDialog(context, controller);
                    },
                    icon: const Icon(Icons.upgrade),
                    label: const Text("Promote"),
                  ),

                  const SizedBox(width: 10),

                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                    ),
                    onPressed: controller.deleteSelected,
                    icon: const Icon(Icons.delete),
                    label: const Text("Delete"),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  /// ================= PROMOTE DIALOG =================
  void _showPromoteDialog(
      BuildContext context,
      ClassPromotionController controller,
  ) {
    String? nextClass;

    Get.dialog(
      AlertDialog(
        title: const Text("Select Next Class"),

        content: StreamBuilder(
          stream: FirebaseFirestore.instance
              .collection('classes')
              .snapshots(),

          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const CircularProgressIndicator();
            }

            final classes = snapshot.data!.docs;

            return DropdownButton<String>(
              value: nextClass,
              isExpanded: true,

              items: classes
                  .map<DropdownMenuItem<String>>((doc) {
                final data = doc.data();

                final String name = data['name'] ?? '';

                return DropdownMenuItem<String>(
                  value: name,
                  child: Text(name),
                );
              }).toList(),

              onChanged: (v) => nextClass = v,
            );
          },
        ),

        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text("Cancel"),
          ),

          ElevatedButton(
            onPressed: () {
              if (nextClass != null) {
                Get.back();
                controller.promoteSelected(nextClass!);
              }
            },
            child: const Text("Promote"),
          ),
        ],
      ),
    );
  }
}