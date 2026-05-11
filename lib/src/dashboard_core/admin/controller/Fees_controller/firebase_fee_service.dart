import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseFeeService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // ---------------- Fee Structure ----------------
  Future<void> createFeeStructure(Map<String, dynamic> data) async {
    await _db.collection("fee_structures").add(data);
  }

  Future<QuerySnapshot> getFeeStructures() {
    return _db.collection("fee_structures").get();
  }

  // ---------------- Student Fee ----------------
  Future<void> createStudentFee(String id, Map<String, dynamic> data) async {
    await _db.collection("student_fees").doc(id).set(data);
  }

  Future<QuerySnapshot> getStudentFees(String studentId) {
    return _db
        .collection("student_fees")
        .where("studentId", isEqualTo: studentId)
        .get();
  }

  Future<void> updateStudentFee(String feeId, Map<String, dynamic> data) async {
    await _db.collection("student_fees").doc(feeId).update(data);
  }

  // ---------------- Payments ----------------
  Future<void> addPayment(Map<String, dynamic> data) async {
    await _db.collection("fee_payments").add(data);
  }

  Future<QuerySnapshot> getPayments(String studentId) {
    return _db
        .collection("fee_payments")
        .where("studentId", isEqualTo: studentId)
        .get();
  }
}