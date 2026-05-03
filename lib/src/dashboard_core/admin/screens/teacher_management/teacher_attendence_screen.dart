import 'package:esc/src/dashboard_core/admin/controller/teacher_controller/teacher_attendence_report_controller.dart';
import 'package:esc/src/dashboard_core/admin/controller/teacher_controller/teacher_attendencescreen_controller.dart';
import 'package:esc/src/dashboard_core/admin/screens/teacher_management/teacher_attendence_monthly_report.dart';
import 'package:esc/src/dashboard_core/common_widgets/performance_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../models/teacher_model.dart';

class TeacherAttendenceScreen extends StatelessWidget {
  TeacherAttendenceScreen({super.key});

  final controller = Get.put(TeacherReportController());

  final attendanceController = Get.put(TeacherAttendencescreenController());

  Stream<List<TeacherModel>> getTeachers() {
    return FirebaseFirestore.instance.collection("teachers").snapshots().map(
        (snap) => snap.docs
            .map((e) => TeacherModel.fromMap(e.data(), e.id))
            .toList());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Teacher Attendance"),
      ),
      body: StreamBuilder<List<TeacherModel>>(
  stream: getTeachers(),
  builder: (context, snapshot) {
    if (!snapshot.hasData) {
      return const Center(child: CircularProgressIndicator());
    }

    final teachers = snapshot.data!;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [

        /// 🔥 TEACHERS LIST
        ...teachers.map((t) => _attendanceCard(t)).toList(),

        const SizedBox(height: 20),

        /// 🔥 PERFORMANCE CARD (NOW SCROLLABLE ✅)
        PerformanceCard(
          title: 'Monthly Attendance Report',
          subtitle: 'View detailed attendance insights for all teachers.',
          onViewPressed: () {
            Get.to(() => TeacherMonthlyReportScreen());
          },
          onDownloadPressed: () async{
             await controller.fetchMonthlyReport(); // ✅ ensure data is loaded
             await controller.exportToPDF();
          },
        ),
      ],
    );
  },
 ),
 );
  }

  // ================= CARD =================
  Widget _attendanceCard(TeacherModel t) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              /// PROFILE
              CircleAvatar(
                radius: 26,
                backgroundColor: Colors.blue.shade100,
                child: Text(
                  t.fullName.isNotEmpty ? t.fullName[0] : "?",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),

              const SizedBox(width: 12),

              /// NAME + SUBJECT
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      t.fullName,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      t.subjectId ?? "No Subject",
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          /// BUTTONS ROW
          Obx(() {
            final selected = attendanceController.todayStatus[t.id];

            return Row(
              children: [
                Expanded(
                  child: _actionButton(
                    label: "Present",
                    color: Colors.green,
                    isSelected: selected == "present",
                    onTap: () {
                      attendanceController.markAttendance(
                        teacherId: t.id,
                        status: "present",
                      );
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _actionButton(
                    label: "Absent",
                    color: Colors.red,
                    isSelected: selected == "absent",
                    onTap: () {
                      attendanceController.markAttendance(
                        teacherId: t.id,
                        status: "absent",
                      );
                    },
                  ),
                ),
              ],
            );
          })
        ],
      ),
    );
  }
}

// ================= BUTTON =================
Widget _actionButton({
  required String label,
  required Color color,
  required VoidCallback onTap,
  required bool isSelected,
}) {
  return InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(12),
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: isSelected ? color : color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color),
      ),
      child: Center(
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : color,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    ),
  );
}
