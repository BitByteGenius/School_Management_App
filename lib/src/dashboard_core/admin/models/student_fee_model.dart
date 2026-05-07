import 'package:cloud_firestore/cloud_firestore.dart';

class StudentFeeModel {
  final String id;
  final String studentId;
  final String studentName;

  final String classId;
  final String className;

  final double tuitionFee;
  final double examFee;
  final double transportFee;

  final double discount;
  final double totalFee;

  final double paidAmount;
  final double dueAmount;

  final String month;
  final int year;

  final String status;

  StudentFeeModel({
    required this.id,
    required this.studentId,
    required this.studentName,
    required this.classId,
    required this.className,
    required this.tuitionFee,
    required this.examFee,
    required this.transportFee,
    required this.discount,
    required this.totalFee,
    required this.paidAmount,
    required this.dueAmount,
    required this.month,
    required this.year,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return {
      "studentId": studentId,
      "studentName": studentName,
      "classId": classId,
      "className": className,
      "tuitionFee": tuitionFee,
      "examFee": examFee,
      "transportFee": transportFee,
      "discount": discount,
      "totalFee": totalFee,
      "paidAmount": paidAmount,
      "dueAmount": dueAmount,
      "month": month,
      "year": year,
      "status": status,
      "createdAt": FieldValue.serverTimestamp(),
    };
  }

  factory StudentFeeModel.fromMap(
    Map<String, dynamic> map,
    String id,
  ) {
    return StudentFeeModel(
      id: id,
      studentId: map['studentId'] ?? '',
      studentName: map['studentName'] ?? '',
      classId: map['classId'] ?? '',
      className: map['className'] ?? '',
      tuitionFee: (map['tuitionFee'] ?? 0).toDouble(),
      examFee: (map['examFee'] ?? 0).toDouble(),
      transportFee: (map['transportFee'] ?? 0).toDouble(),
      discount: (map['discount'] ?? 0).toDouble(),
      totalFee: (map['totalFee'] ?? 0).toDouble(),
      paidAmount: (map['paidAmount'] ?? 0).toDouble(),
      dueAmount: (map['dueAmount'] ?? 0).toDouble(),
      month: map['month'] ?? '',
      year: map['year'] ?? 0,
      status: map['status'] ?? 'unpaid',
    );
  }
}