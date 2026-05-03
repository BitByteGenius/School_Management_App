import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class TeacherAttendencescreenController extends GetxController {
    var todayStatus = <String, String>{}.obs; 

  Future<void> markAttendance({
    required String teacherId,
    required String status,
  }) async {
    try {
      final today = DateTime.now().toIso8601String().split('T').first;

      final existing = await FirebaseFirestore.instance
          .collection('Teacher_attendance')
          .where('teacherId', isEqualTo: teacherId)
          .where('date', isEqualTo: today)
          .get();

      if (existing.docs.isNotEmpty) {
        Get.snackbar("Info", "Already marked today");
        return;
      }

      await FirebaseFirestore.instance
          .collection('Teacher_attendance')
          .add({
        "teacherId": teacherId,
        "date": today,
        "status": status,
        "created_at": FieldValue.serverTimestamp(),
      });

      todayStatus[teacherId] = status;

    Get.snackbar("Success", "Attendance marked");
  } catch (e) {
    Get.snackbar("Error", e.toString());
  }
}
  }
