import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class TeacherDashboardController extends GetxController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  var isLoading = false.obs;

  var teacherName = "".obs;
  var assignedClasses = 0.obs;
  var activeHomeworks = 0.obs;

  var todayClasses = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadDashboardData();
  }

  Future<void> loadDashboardData() async {
    try {
      isLoading.value = true;

      final user = _auth.currentUser;
      if (user == null) return;

      final teacherId = user.uid;

      /// 🔥 FETCH TEACHER DATA
      final teacherDoc =
          await _db.collection('teachers').doc(teacherId).get();

      if (!teacherDoc.exists) {
        print("Teacher not found!");
        return;
      }

      final teacherData = teacherDoc.data()!;

      /// ✅ Teacher Name
      teacherName.value = teacherData['fullName'] ?? "Teacher";

      /// ✅ Assigned Classes ARRAY
      List assigned = teacherData['assignedClasses'] ?? [];

      assignedClasses.value = assigned.length;

      /// 🔥 CONVERT STRING → UI DATA
      todayClasses.value = assigned.map((c) {
        // Example: "Class 4-A"
        final parts = c.toString().split(" ");

        String className = "";
        String section = "";

        if (parts.length > 1 && parts[1].contains("-")) {
          final sub = parts[1].split("-");
          className = sub[0]; // 4
          section = sub[1];   // A
        }

        return {
          "class_name": className,
          "section": section,
          "subject_id": teacherData['subjectId'] ?? "N/A",
        };
      }).toList();

      /// 🔥 HOMEWORK COUNT
      final hwSnap = await _db
          .collection('homeworks')
          .where('teacher_id', isEqualTo: teacherId)
          .where('status', isEqualTo: "active")
          .get();

      activeHomeworks.value = hwSnap.docs.length;

    } catch (e) {
      print("Dashboard Error: $e");
    } finally {
      isLoading.value = false;
    }
  }
}