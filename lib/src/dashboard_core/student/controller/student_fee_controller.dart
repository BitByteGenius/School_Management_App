import 'package:esc/src/dashboard_core/admin/controller/Fees_controller/firebase_fee_service.dart';
import 'package:get/get.dart';

class StudentFeeController extends GetxController {
  final FirebaseFeeService _service = FirebaseFeeService();

  var studentFees = [].obs;
  var payments = [].obs;

  Future<void> loadStudentFees(String studentId) async {
    final snapshot = await _service.getStudentFees(studentId);
    studentFees.value = snapshot.docs;
  }

  Future<void> loadPayments(String studentId) async {
    final snapshot = await _service.getPayments(studentId);
    payments.value = snapshot.docs;
  }
}