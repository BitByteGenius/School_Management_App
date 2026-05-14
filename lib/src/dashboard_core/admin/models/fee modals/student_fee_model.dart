class FeePaymentModel {
  String? id;
  String studentId;
  String feeId;
  double amount;
  String paymentMode;
  String transactionId;
  String receiptUrl;
  String status;
  DateTime createdAt;

  FeePaymentModel({
    this.id,
    required this.studentId,
    required this.feeId,
    required this.amount,
    required this.paymentMode,
    required this.transactionId,
    required this.receiptUrl,
    required this.status,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      "studentId": studentId,
      "feeId": feeId,
      "amount": amount,
      "paymentMode": paymentMode,
      "transactionId": transactionId,
      "receiptUrl": receiptUrl,
      "status": status,
      "createdAt": createdAt,
    };
  }

  factory FeePaymentModel.fromMap(Map<String, dynamic> map, String id) {
    return FeePaymentModel(
      id: id,
      studentId: map['studentId'],
      feeId: map['feeId'],
      amount: map['amount'].toDouble(),
      paymentMode: map['paymentMode'],
      transactionId: map['transactionId'],
      receiptUrl: map['receiptUrl'],
      status: map['status'],
      createdAt: map['createdAt'].toDate(),
    );
  }
}