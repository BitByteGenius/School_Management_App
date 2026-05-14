/// =======================================================
/// STUDENT ATTENDANCE CONTROLLER
/// Monthly + Day Wise + Period Wise
/// =======================================================
library;

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class StudentAttendanceController extends GetxController {

  final FirebaseFirestore _db =
      FirebaseFirestore.instance;

  final FirebaseAuth _auth =
      FirebaseAuth.instance;

  var isLoading = false.obs;

  /// ================= MONTH =================

  var currentMonth = DateTime.now().obs;

  /// ================= STUDENT =================

  var studentName = "".obs;

  var className = "".obs;

  /// ================= ATTENDANCE =================

  var attendanceList =
      <Map<String, dynamic>>[].obs;

  /// ================= SUMMARY =================

  var totalPresent = 0.obs;

  var totalAbsent = 0.obs;

  double get attendancePercentage {

    final total =
        totalPresent.value +
            totalAbsent.value;

    if (total == 0) return 0;

    return (totalPresent.value / total) * 100;
  }

  @override
  void onInit() {
    super.onInit();

    loadAttendance();
  }

  /// =======================================================
  /// LOAD ATTENDANCE
  /// =======================================================

  Future<void> loadAttendance() async {
  try {
    isLoading.value = true;

    final uid = _auth.currentUser?.uid;

    if (uid == null) return;

    print("Student UID => $uid");

    final now = currentMonth.value;

    final start = DateTime(
      now.year,
      now.month,
      1,
    );

    final end = DateTime(
      now.year,
      now.month + 1,
      0,
    );

    /// ================= FETCH =================

    final snapshot = await _db
        .collection('student_attendance')
        .where(
          'studentId',
          isEqualTo: uid,
        )
        .where(
          'date',
          isGreaterThanOrEqualTo:
              _format(start),
        )
        .where(
          'date',
          isLessThanOrEqualTo:
              _format(end),
        )
        .get();

    print(
      "Attendance Found => ${snapshot.docs.length}",
    );

    attendanceList.clear();

    int present = 0;

    int absent = 0;

    for (var doc in snapshot.docs) {
      final data = doc.data();

      print(data);

      attendanceList.add({
        "studentId":
            data['studentId'] ?? "",

        "studentName":
            data['studentName'] ?? "",

        "rollNo":
            data['rollNo'] ?? "",

        "classId":
            data['classId'] ?? "",

        "className":
            data['className'] ?? "",

        "teacherName":
            data['teacherName'] ?? "",

        "subject":
            data['subject'] ?? "",

        "period":
            data['period'] ?? "",

        "date":
            data['date'] ?? "",

        "status":
            data['status'] ?? "absent",
      });

      /// ================= STUDENT INFO =================

      studentName.value =
          data['studentName'] ?? "";

      className.value =
          data['className'] ?? "";

      /// ================= COUNT =================

      if (data['status'] == "present") {
        present++;
      } else {
        absent++;
      }
    }

    totalPresent.value = present;

    totalAbsent.value = absent;

  } catch (e) {
    print(
      "Attendance Error : $e",
    );

    Get.snackbar(
      "Error",
      e.toString(),
    );
  } finally {
    isLoading.value = false;
  }
}

  /// =======================================================
  /// MONTH NAVIGATION
  /// =======================================================

  void nextMonth() {

    currentMonth.value = DateTime(
      currentMonth.value.year,
      currentMonth.value.month + 1,
      1,
    );

    loadAttendance();
  }

  void previousMonth() {

    currentMonth.value = DateTime(
      currentMonth.value.year,
      currentMonth.value.month - 1,
      1,
    );

    loadAttendance();
  }

  /// =======================================================
  /// DATE FORMAT
  /// =======================================================

  String _format(DateTime d) {

    return "${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}";
  }

  /// ================= SELECTED DATE =================

var selectedDate = DateTime.now().obs;

/// ======================================================
/// GET STATUS FOR CALENDAR DAY
/// ======================================================

String getAttendanceStatus(DateTime date) {
  final formatted = _format(date);

  final records = attendanceList.where(
    (e) => e['date'] == formatted,
  );

  if (records.isEmpty) {
    return "";
  }

  final absent = records.any(
    (e) => e['status'] == "absent",
  );

  if (absent) {
    return "absent";
  }

  return "present";
}

/// ======================================================
/// SELECT DATE
/// ======================================================

void selectDate(DateTime date) {
  selectedDate.value = date;
}

/// ======================================================
/// SELECTED DATE RECORDS
/// ======================================================

List<Map<String, dynamic>> get selectedDateAttendance {
  final formatted = _format(selectedDate.value);

  return attendanceList.where(
    (e) => e['date'] == formatted,
  ).toList();
}
}