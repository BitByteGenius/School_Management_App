import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class AttendanceController extends GetxController {

  Future<double> getAttendancePercentage(String teacherId) async {
    final snapshot = await FirebaseFirestore.instance
        .collection('Teacher_attendance')
        .where('teacherId', isEqualTo: teacherId)
        .get();

    if (snapshot.docs.isEmpty) return 0;

    int presentCount = snapshot.docs
        .where((doc) => doc['status'] == 'present')
        .length;

    return (presentCount / snapshot.docs.length) * 100;
  }
}