import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:esc/src/dashboard_core/admin/controller/subjects_controller.dart';
import 'package:esc/src/dashboard_core/admin/controller/teacher_controller/teacher_attendence_percentage_controller.dart';
import 'package:esc/src/dashboard_core/admin/models/subject_modals.dart';
import 'package:esc/src/dashboard_core/admin/models/teacher_model.dart';
import 'package:esc/src/dashboard_core/admin/screens/teacher_management/teacher_profile_edit_screen.dart';
import 'package:esc/src/dashboard_core/admin/screens/teacher_management/widget/teacher_profile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TeacherManagementScreen extends StatelessWidget {
  TeacherManagementScreen({super.key});

  final attendanceController = Get.find<AttendanceController>();
  final subjectController = Get.find<SubjectController>();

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
    return Scaffold(
      backgroundColor: const Color(0xfff5f6fa),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: Center( 
          child: const Text(
            "Teachers",
            style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),
          ),
        ),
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
              Text(
                "${teachers.length} Teachers",
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff1e2a78),
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                "Manage faculty and performance tracking",
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 20),

              /// ADD BUTTON
              /*Container(
                height: 55,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  gradient: const LinearGradient(
                    colors: [Color(0xff1e2a78), Color(0xff3c4fe0)],
                  ),
                ),
                child: InkWell(
                  borderRadius: BorderRadius.circular(30),
                  onTap: () {
                    Get.to(() => AddEditTeacherScreen());
                  },
                  child: const Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.person_add, color: Colors.white),
                        SizedBox(width: 8),
                        Text(
                          "Add New Teacher",
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),
              ),*/

              const SizedBox(height: 20),

              ...teachers.map((t) => _teacherCard(context, t)),
            ],
          );
        },
      ),
    );
  }

  // ================= TEACHER CARD =================
  Widget _teacherCard(BuildContext context, TeacherModel t) {

    final subjectName = subjectController.subjects
        .firstWhere(
          (s) => s.id == t.subjectId,
          orElse: () => SubjectModel(id: '', name: ''),
        )
        .name;

    final firstLetter =
        (t.fullName.isNotEmpty) ? t.fullName[0].toUpperCase() : "?";

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),

      child: Column(
        children: [
          Row(
            children: [

              /// PROFILE
              CircleAvatar(
                radius: 26,
                backgroundImage: (t.profileImage != null &&
                        t.profileImage!.isNotEmpty)
                    ? NetworkImage(t.profileImage!)
                    : null,
                child: (t.profileImage == null ||
                        t.profileImage!.isEmpty)
                    ? Text(firstLetter)
                    : null,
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

                    if (subjectName.isNotEmpty)
                      Text(
                        subjectName,
                        style: const TextStyle(color: Colors.grey),
                      ),
                  ],
                ),
              ),

              /// CLASS COUNT
              // if (t.assignedClasses.isNotEmpty)
              InkWell(
                  borderRadius: BorderRadius.circular(25),
                 onTap: () {

                  //print(t.assignedClasses);

                  _showClassesSheet(
                      context,
                   t.assignedClasses,
                 );
                   },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.teal.shade50,
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(
                        color: Colors.teal.shade200,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.class_,
                          size: 16,
                          color: Colors.teal.shade700,
                        ),
                        const SizedBox(width: 6),
              
                        Text(
                          "${t.assignedClasses.isEmpty ? 0 : t.assignedClasses.length}",
                          style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: Colors.teal.shade800,
                          ),
                        ),
              
                        const SizedBox(width: 4),
              
                        Text(
                          "Classes",
                          style: TextStyle(
              fontSize: 12,
              color: Colors.teal.shade700,
                          ),
                        ),
              
                        const SizedBox(width: 4),
              
                        Icon(
                          Icons.arrow_drop_down,
                          size: 18,
                          color: Colors.teal.shade700,
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),

          const SizedBox(height: 16),

          /// STATS ROW
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _statBox("STUDENTS", "45"),

              FutureBuilder<double>(
                future: attendanceController.getAttendancePercentage(t.id),
                builder: (context, snapshot) {
                  return _statBox(
                    "ATTENDANCE",
                    snapshot.hasData
                        ? "${snapshot.data!.toStringAsFixed(0)}%"
                        : "...",
                  );
                },
              ),

              _statBox("RATING", "4.5 ⭐"),
            ],
          ),

          const SizedBox(height: 14),

          /// BUTTONS
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    Get.to(() => AddEditTeacherScreen(teacher: t));
                  },
                  child: const Text("Edit"),
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Get.to(() => TeacherProfileScreen(teacher: t));
                  },
                  child: const Text("View Profile"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// ================= STAT BOX =================
class _statBox extends StatelessWidget {
  final String title;
  final String value;

  const _statBox(this.title, this.value);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 90,
      padding: const EdgeInsets.all(10),

      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),

      child: Column(
        children: [
          Text(title, style: const TextStyle(fontSize: 10)),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

/// ================= CLASS BOTTOM SHEET =================
void _showClassesSheet(BuildContext context, List<String> classes) {
  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Assigned Classes",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            ...classes.map(
              (c) => Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.teal.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(c),
              ),
            ),
          ],
        ),
      );
    },
  );
}