import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class StudentAttendanceController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  var isLoading = false.obs;
    // 📅 Current month (for header display)
  var currentMonth = DateTime.now().obs;

  /// 📅 Calendar map
  var attendanceMap = <String, String>{}.obs;

  /// 📊 %
  var attendancePercentage = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    loadAttendance();
  }

  Future<void> loadAttendance() async {
    try {
      isLoading.value = true;

      final user = _auth.currentUser;
      if (user == null) return;

      final userId = user.uid;

      final now = currentMonth.value;
      final start = DateTime(now.year, now.month, 1);
      final end = DateTime(now.year, now.month + 1, 0);

      final snapshot = await _firestore
          .collection('student_attendance')
          .where('student_id', isEqualTo: userId)
          .where('date', isGreaterThanOrEqualTo: _formatDate(start))
          .where('date', isLessThanOrEqualTo: _formatDate(end))
          .get();

      Map<String, String> temp = {};
      int present = 0;

      for (var doc in snapshot.docs) {
        final data = doc.data();

        final date = data['date'];
        final status = data['status'];

        if (date != null && status != null) {
          temp[date] = status;
          if (status == "present") present++;
        }
      }

      attendanceMap.value = temp;

      attendancePercentage.value =
          snapshot.docs.isEmpty ? 0 : (present / snapshot.docs.length) * 100;

    } catch (e) {
      print("Attendance Error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  //==== Month Navigation ====
  void nextMonth() {
  currentMonth.value =
      DateTime(currentMonth.value.year, currentMonth.value.month + 1, 1);
  loadAttendance();
}

void previousMonth() {
  currentMonth.value =
      DateTime(currentMonth.value.year, currentMonth.value.month - 1, 1);
  loadAttendance();
}

  String _formatDate(DateTime d) =>
      "${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}";
}