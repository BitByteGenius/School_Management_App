import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:esc/src/dashboard_core/admin/screens/fee_management_screen/service/firebase_fee_service.dart';
import 'package:get/get.dart';


class StudentFeeController extends GetxController {

  final FeeService _service = FeeService();

  Stream<QuerySnapshot> getStudentFees(
      String studentId) {

    return _service.getStudentFees(studentId);
  }

  Stream<QuerySnapshot> getPayments(
      String studentId) {

    return _service.getPayments(studentId);
  }
}