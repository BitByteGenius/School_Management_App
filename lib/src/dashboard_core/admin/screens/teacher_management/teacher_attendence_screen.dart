import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:esc/src/dashboard_core/admin/controller/subjects_controller.dart';
import 'package:esc/src/dashboard_core/admin/controller/teacher_controller/teacher_attendence_report_controller.dart';
import 'package:esc/src/dashboard_core/admin/controller/teacher_controller/teacher_attendencescreen_controller.dart';
import 'package:esc/src/dashboard_core/admin/models/subject_modals.dart';
import 'package:esc/src/dashboard_core/admin/models/teacher_model.dart';
import 'package:esc/src/dashboard_core/admin/screens/teacher_management/teacher_attendence_monthly_report.dart';
import 'package:esc/src/dashboard_core/common_widgets/dashboard_back_wrapper.dart';
import 'package:esc/src/dashboard_core/common_widgets/performance_card.dart';
import 'package:esc/src/features/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TeacherAttendenceScreen extends StatelessWidget {
  TeacherAttendenceScreen({super.key});

  final controller = Get.put(TeacherReportController());
  final attendanceController = Get.put(TeacherAttendencescreenController());
  final subjectController = Get.find<SubjectController>();
  final authController = Get.find<AuthController>();


  // ================= SUBJECT HELPER =================
  String getSubjectName(String subjectId) {
    return subjectController.subjects
        .firstWhere(
          (s) => s.id == subjectId,
          orElse: () => SubjectModel(id: '', name: 'No Subject'),
        )
        .name;
  }

  // ================= STREAM =================
  Stream<List<TeacherModel>> getTeachers() {
    return FirebaseFirestore.instance
        .collection("teachers")
        .snapshots()
        .map((snap) => snap.docs
            .map((e) => TeacherModel.fromMap(e.data(), e.id))
            .toList());
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return DashboardBackWrapper(
      child: Scaffold(
        appBar: AppBar(
          title: Center(child: const Text("Teacher Attendance", style: TextStyle(fontWeight: FontWeight.bold),)),
        ),
      
        body: StreamBuilder<List<TeacherModel>>(
          stream: getTeachers(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
      
            final teachers = snapshot.data!;
      
            return ListView(
              padding: EdgeInsets.all(size.width < 600 ? 12 : 16),
              children: [
                ...teachers.map((t) => _attendanceCard(t, size)).toList(),
      
                const SizedBox(height: 20),
      
                PerformanceCard(
                  title: 'Monthly Attendance Report',
                  subtitle:
                      'View detailed attendance insights for all teachers.',
                  onViewPressed: () {
                    Get.to(() => TeacherMonthlyReportScreen());
                  },
                  onDownloadPressed: () async {
                    await controller.fetchMonthlyReport();
                    await controller.exportToPDF();
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  // ================= ATTENDANCE CARD =================
  Widget _attendanceCard(TeacherModel t, Size size) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: EdgeInsets.all(size.width < 600 ? 12 : 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          )
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: Colors.blue.shade100,
                child: Text(
                  t.fullName.isNotEmpty ? t.fullName[0] : "?",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      t.fullName,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 4),

                    /// ✅ FIXED SUBJECT
                    Text(
                     t.subjectId == null || t.subjectId!.isEmpty
                       ? "No Subject"
                       : getSubjectName(t.subjectId!),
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

          /// ================= BUTTONS =================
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
          }),
        ],
      ),
    );
  }

  // ================= ACTION BUTTON =================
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
}