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

      if (user == null) {
        print("User not logged in");
        return;
      }

      final userId = user.uid;

      /// 👤 Student Info
      final studentDoc =
          await _firestore.collection('students').doc(userId).get();

      if (studentDoc.exists) {
        final data = studentDoc.data()!;

        studentName.value = data['name'] ?? '';
        studentClass.value = data['class'] ?? '';
        studentRollNumber.value = data['roll_no']?.toString() ?? '';
      }


      /// 📚 Homework
      final hwSnap = await _firestore
          .collection('homework')
          .where('student_id', isEqualTo: userId)
          .where('due_date', isGreaterThan: Timestamp.now())
          .get();

      pendingHomework.value = hwSnap.docs.length;

      /// 💰 Fees
      final feesSnap = await _firestore.collection('fees').doc(userId).get();

      if (feesSnap.exists) {
        feesDue.value = feesSnap['due_amount'] ?? 0;
      } else {
        feesDue.value = 0;
      }

      /// 🏆 Static (can be dynamic later)
      grade.value = "A+";
      rank.value = 3;
    } catch (e) {
      print("Dashboard Error: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
