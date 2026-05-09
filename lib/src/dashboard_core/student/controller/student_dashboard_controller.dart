import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class StudentDashboardController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  var isLoading = false.obs;

  /// Attendance map for calendar
  var attendanceMap = <String, String>{}.obs;

  /// Student Info
  var studentName = "".obs;
  var studentClass = "".obs;
  var studentRollNumber = "".obs;

  /// Stats
  var attendance = 0.0.obs;
  var pendingHomework = 0.obs;
  var feesDue = 0.obs;
  var grade = "A+".obs;
  var rank = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadDashboard();
  }

  //================ LOAD DASHBOARD =================
  Future<void> loadDashboard() async {
    try {
      isLoading.value = true;

      final user = _auth.currentUser;

      if (user == null) return;

      final userId = user.uid;

      /// ================= STUDENT =================

      final studentDoc =
          await _firestore.collection('students').doc(userId).get();

      if (studentDoc.exists) {
        final data = studentDoc.data()!;

        studentName.value = data['fullName'] ?? '';

        studentClass.value = data['classId'] ?? '';

        studentRollNumber.value = data['rollNo']?.toString() ?? '';
      }

      /// ================= ATTENDANCE =================

      final attendanceSnap = await _firestore
          .collection(
            'student_attendance',
          )
          .where(
            'studentId',
            isEqualTo: userId,
          )
          .get();

      int present = 0;

      for (var doc in attendanceSnap.docs) {
        if (doc['status'] == "present") {
          present++;
        }
      }

      attendance.value = attendanceSnap.docs.isEmpty
          ? 0
          : (present / attendanceSnap.docs.length) * 100;

      /// ================= HOMEWORK =================

      final hwSnap = await _firestore
          .collection(
            'homeworks',
          )
          .where(
            'classId',
            isEqualTo: studentClass.value,
          )
          .get();

      pendingHomework.value = hwSnap.docs.length;

      /// ================= FEES =================

      final feesSnap = await _firestore.collection('fees').doc(userId).get();

      if (feesSnap.exists) {
        feesDue.value = feesSnap['due_amount'] ?? 0;
      } else {
        feesDue.value = 0;
      }

      grade.value = "A+";

      rank.value = 3;
    } catch (e) {
      print(
        "Dashboard Error: $e",
      );
    } finally {
      isLoading.value = false;
    }
  }
}
