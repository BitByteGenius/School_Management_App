class StudentFeeModel {
  String? id;
  String studentId;
  String classId;
  double totalFee;
  double paidAmount;
  double dueAmount;
  double fineAmount;
  double discount;
  String paymentStatus;

  StudentFeeModel({
    this.id,
    required this.studentId,
    required this.classId,
    required this.totalFee,
    required this.paidAmount,
    required this.dueAmount,
    required this.fineAmount,
    required this.discount,
    required this.paymentStatus,
  });

  Map<String, dynamic> toMap() {
    return {
      "studentId": studentId,
      "classId": classId,
      "totalFee": totalFee,
      "paidAmount": paidAmount,
      "dueAmount": dueAmount,
      "fineAmount": fineAmount,
      "discount": discount,
      "paymentStatus": paymentStatus,
      "createdAt": DateTime.now(),
    };
  }
}