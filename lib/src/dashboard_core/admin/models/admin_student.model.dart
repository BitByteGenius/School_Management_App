import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:esc/src/dashboard_core/admin/models/fee%20modals/student_fee_installment_model.dart';

class StudentModel {
  String? id;
  String fullName;
  String? rollNumber;
  String? classId;

  DateTime? dateOfBirth;
  String? gender;

  String? guardianName;
  String? guardianPhone;
  String? addressStreet;

  final String? profileImage;

  bool isActive;

  /// ===== FEES =====
  List<FeeInstallmentModel> installments;

  double totalFee;
  double discount;
  double transportFee;

  bool hasOverdue;

  StudentModel({
    this.id,
    required this.fullName,
    this.rollNumber,
    this.classId,
    this.dateOfBirth,
    this.gender,
    this.guardianName,
    this.guardianPhone,
    this.addressStreet,
    this.profileImage,
    this.isActive = true,

    /// Fees
    this.installments = const [],
    this.totalFee = 0,
    this.discount = 0,
    this.transportFee = 0,
    this.hasOverdue = false,
  });

  /// ================= DISPLAY CLASS =================
  String get displayClass {
    return classId ?? "No Class";
  }

  /// ================= FROM FIREBASE =================
  factory StudentModel.fromMap(
    String id,
    Map<String, dynamic> data,
  ) {
    return StudentModel(
      id: id,

      fullName: data['fullName'] ?? '',

      rollNumber: data['rollNo']?.toString(),

      classId: data['classId'],

      dateOfBirth: data['dateOfBirth'] != null
          ? (data['dateOfBirth'] as Timestamp).toDate()
          : null,

      gender: data['gender'],

      guardianName: data['guardianName'],

      guardianPhone: data['guardianPhone'],

      addressStreet: data['address'],

      profileImage: data['profileImage'],

      isActive: data['isActive'] ?? true,

      /// ===== FEES =====
      totalFee:
          (data['totalFee'] ?? 0).toDouble(),

      discount:
          (data['discount'] ?? 0).toDouble(),

      transportFee:
          (data['transportFee'] ?? 0).toDouble(),

      hasOverdue:
          data['hasOverdue'] ?? false,

      installments:
          (data['installments'] as List? ?? [])
              .map(
                (e) => FeeInstallmentModel.fromMap(e),
              )
              .toList(),
    );
  }

  /// ================= TO FIREBASE =================
  Map<String, dynamic> toMap() {
    return {
      'fullName': fullName,

      'rollNo': rollNumber,

      'classId': classId,

      'dateOfBirth': dateOfBirth != null
          ? Timestamp.fromDate(dateOfBirth!)
          : null,

      'gender': gender,

      'guardianName': guardianName,

      'guardianPhone': guardianPhone,

      'address': addressStreet,

      'profileImage': profileImage,

      'isActive': isActive,

      'created_at':
          FieldValue.serverTimestamp(),

      /// ===== FEES =====
      "totalFee": totalFee,

      "discount": discount,

      "transportFee": transportFee,

      "hasOverdue": hasOverdue,

      "installments":
          installments
              .map((e) => e.toMap())
              .toList(),
    };
  }
}