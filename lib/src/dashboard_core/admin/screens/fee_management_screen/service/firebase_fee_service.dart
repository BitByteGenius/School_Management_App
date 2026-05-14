import 'package:cloud_firestore/cloud_firestore.dart';

class FeeService {
  final FirebaseFirestore _db =
      FirebaseFirestore.instance;

  // ==========================
  // CREATE FEE STRUCTURE
  // ==========================

  Future<void> createFeeStructure({
    required String classId,
    required double tuitionFee,
    required double examFee,
    required double transportFee,
    required double hostelFee,
    required double libraryFee,
    required double admissionFee,
    required String planType,
  }) async {

    await _db
        .collection("fee_structures")
        .doc(classId)
        .set({

      "classId": classId,
      "tuitionFee": tuitionFee,
      "examFee": examFee,
      "transportFee": transportFee,
      "hostelFee": hostelFee,
      "libraryFee": libraryFee,
      "admissionFee": admissionFee,
      "planType": planType,
      "createdAt": DateTime.now(),
    });
  }

  // ==========================
  // GENERATE STUDENT FEES
  // ==========================

  Future<void> generateStudentFee({
    required String studentId,
    required String classId,
  }) async {

    final structure = await _db
        .collection("fee_structures")
        .doc(classId)
        .get();

    final data = structure.data()!;

    double total =
        data['tuitionFee'] +
        data['examFee'] +
        data['transportFee'] +
        data['hostelFee'] +
        data['libraryFee'] +
        data['admissionFee'];

    await _db.collection("student_fees").add({

      "studentId": studentId,
      "classId": classId,
      "totalFee": total,
      "paidAmount": 0,
      "dueAmount": total,
      "fineAmount": 0,
      "discount": 0,
      "paymentStatus": "Pending",
      "dueDate":
          DateTime.now().add(const Duration(days: 30)),
      "createdAt": DateTime.now(),
    });
  }

  // ==========================
  // GET STUDENT FEES
  // ==========================

  Stream<QuerySnapshot> getStudentFees(
      String studentId) {

    return _db
        .collection("student_fees")
        .where("studentId", isEqualTo: studentId)
        .snapshots();
  }

  // ==========================
  // COLLECT FEES
  // ==========================

  Future<void> collectFees({
    required String feeId,
    required double amount,
    required String paymentMode,
  }) async {

    final feeDoc = await _db
        .collection("student_fees")
        .doc(feeId)
        .get();

    final data = feeDoc.data()!;

    double paid = data['paidAmount'];
    double total = data['totalFee'];
    double fine = data['fineAmount'];
    double discount = data['discount'];

    double updatedPaid = paid + amount;

    double due =
        total + fine - discount - updatedPaid;

    String status = "Pending";

    if (due <= 0) {
      status = "Paid";
      due = 0;
    } else if (updatedPaid > 0) {
      status = "Partial";
    }

    // UPDATE FEE
    await _db
        .collection("student_fees")
        .doc(feeId)
        .update({

      "paidAmount": updatedPaid,
      "dueAmount": due,
      "paymentStatus": status,
    });

    // SAVE PAYMENT
    await _db.collection("fee_payments").add({

      "feeId": feeId,
      "studentId": data['studentId'],
      "amount": amount,
      "paymentMode": paymentMode,
      "transactionId":
          DateTime.now().millisecondsSinceEpoch
              .toString(),
      "receiptUrl": "",
      "createdAt": DateTime.now(),
    });
  }

  // ==========================
  // GET PAYMENTS
  // ==========================

 

Stream<QuerySnapshot> getPayments(
    String studentId) {

  return _db
      .collection("fee_payments")
      .where("studentId", isEqualTo: studentId)
      .snapshots();
}
}