import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class TeacherDashboardController extends GetxController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  var isLoading = false.obs;

  var teacherName = "".obs;
  var activeHomeworks = 0.obs;

  var assignedClassesCount = 0.obs;

  /// ASSIGNED CLASSES
  var assignedClasses = <String>[].obs;

  /// SCHEDULES
  var schedules = <Map<String, dynamic>>[].obs;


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

      /// ASSIGNED CLASSES
      List classes = teacherData['assignedClasses'] ?? [];

      assignedClasses.value =
          classes.map((e) => e.toString()).toList();

      assignedClassesCount.value = assignedClasses.length;

      /// ================= SCHEDULES =================

List scheduleList = teacherData['schedules'] ?? [];

schedules.value = scheduleList.map((schedule) {
  return {
    "className": schedule['className'] ?? "",
    "subjectId": schedule['subjectId'] ?? "",
    "period": schedule['period'] ?? "",
    "day": schedule['day'] ?? "",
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