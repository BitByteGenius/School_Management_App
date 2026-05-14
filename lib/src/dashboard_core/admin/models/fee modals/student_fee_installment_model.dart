class FeeInstallmentModel {
  final int installmentNo;
  final double amount;
  final String dueDate;

  final double paidAmount;

  final String status;

  FeeInstallmentModel({
    required this.installmentNo,
    required this.amount,
    required this.dueDate,
    this.paidAmount = 0,
    this.status = "pending",
  });

  Map<String, dynamic> toMap() {
    return {
      "installmentNo": installmentNo,
      "amount": amount,
      "dueDate": dueDate,
      "paidAmount": paidAmount,
      "status": status,
    };
  }

  factory FeeInstallmentModel.fromMap(
    Map<String, dynamic> map,
  ) {
    return FeeInstallmentModel(
      installmentNo: map['installmentNo'] ?? 0,
      amount: (map['amount'] ?? 0).toDouble(),
      dueDate: map['dueDate'] ?? '',
      paidAmount:
          (map['paidAmount'] ?? 0).toDouble(),
      status: map['status'] ?? 'pending',
    );
  }
}