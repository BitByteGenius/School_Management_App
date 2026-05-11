import 'package:esc/src/dashboard_core/admin/controller/Fees_controller/firebase_fee_service.dart';
import 'package:get/get.dart';

class AdminFeeController extends GetxController {
  final FirebaseFeeService _service = FirebaseFeeService();

  var isLoading = false.obs;

  var feeStructures = [].obs;
  var studentFees = [].obs;

  // ---------------- Create Fee Structure ----------------
  Future<void> createFeeStructure(Map<String, dynamic> data) async {
    isLoading.value = true;
    await _service.createFeeStructure(data);
    isLoading.value = false;
  }

  // ---------------- Load Structures ----------------
  Future<void> loadFeeStructures() async {
    isLoading.value = true;
    final snapshot = await _service.getFeeStructures();
    feeStructures.value = snapshot.docs;
    isLoading.value = false;
  }

  // ---------------- Collect Fee ----------------
  Future<void> collectFee(String id, Map<String, dynamic> data) async {
    await _service.updateStudentFee(id, data);
  }

  // ---------------- Add Payment ----------------
  Future<void> addPayment(Map<String, dynamic> data) async {
    await _service.addPayment(data);
  }
}