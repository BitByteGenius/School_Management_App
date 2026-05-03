import 'package:cloud_firestore/cloud_firestore.dart';

class StudentModel {
  String? id;
  String fullName;
  String? rollNumber;
  String? classId;
  String? displayClass;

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
    this.displayClass,
    this.dateOfBirth,
    this.gender,
    this.guardianName,
    this.guardianPhone,
    this.addressStreet,
    this.isActive = true,
    this.profileImage,
  });

  // ✅ FROM FIRESTORE
  factory StudentModel.fromMap(String id, Map<String, dynamic> data) {
    return StudentModel(
      id: id,
      fullName: data['fullName'] ?? '',
      rollNumber: data['rollNumber'],
      classId: data['classId'],
      displayClass: data['class']?.toString(),

      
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

  // ✅ TO FIRESTORE
  Map<String, dynamic> toMap() {
    return {
      'fullName': fullName,
      'rollNumber': rollNumber,
      'classId': classId,
      'class': displayClass,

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