import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:esc/src/dashboard_core/admin/blindings/teacher_blinding.dart';
import 'package:esc/src/dashboard_core/admin/screens/class_promotion_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void showClassPicker(BuildContext context) {
  final FirebaseFirestore db = FirebaseFirestore.instance;

  Get.dialog(
    AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),

      title: const Text("Select Class"),

      content: SizedBox(
        width: double.maxFinite,

        child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
          stream: db.collection('classes').snapshots(),

          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const SizedBox(
                height: 80,
                child: Center(child: CircularProgressIndicator()),
              );
            }

            if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
              return const Center(
                child: Text("No Classes Found"),
              );
            }

            final classes = snapshot.data!.docs;

            return ListView.builder(
              shrinkWrap: true,
              itemCount: classes.length,

              itemBuilder: (context, index) {
                final doc = classes[index];
                final data = doc.data();

                final classId = data['name']; // ✔ KEEP ONLY THIS LOGIC
                final className =
                    "${data['name']}-${data['section']}";

                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 6),

                  child: ListTile(
                    leading: const Icon(Icons.class_),

                    title: Text(className),

                    onTap: () {
                      Get.back();

                      Get.to(() => StudentListByClassScreen(
                            key: ValueKey(classId),
                            classId: classId,
                            className: className,
                          ),
                          binding: TeacherBinding());
                    },
                  ),
                );
              },
            );
          },
        ),
      ),
    ),
  );
}
