import 'package:cloud_firestore/cloud_firestore.dart';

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
    this.isActive = true,
    this.profileImage,
  });

  /// ✅ SIMPLE DISPLAY (for now)
  String get displayClass {
    return classId ?? "No Class";
  }

  /// ✅ FROM FIRESTORE
  factory StudentModel.fromMap(String id, Map<String, dynamic> data) {
    return StudentModel(
      id: id,
      fullName: data['fullName'] ?? '',

      // 🔥 FIXED
      rollNumber: data['rollNo'],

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
    );
  }

  /// ✅ TO FIRESTORE
  Map<String, dynamic> toMap() {
    return {
      'fullName': fullName,

      // 🔥 FIXED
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
      'created_at': FieldValue.serverTimestamp(),
    };
  }
}