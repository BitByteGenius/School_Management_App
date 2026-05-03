import 'package:cloud_firestore/cloud_firestore.dart';

class TeacherModel {
  String id;
  String fullName;
  String? phone;
  String? email;
  String? subjectId;
  List<String> assignedClasses;
  String? profileImage;
  bool isActive;

  TeacherModel({
    required this.id,
    required this.fullName,
    this.phone,
    this.email,
    this.subjectId,
    this.assignedClasses = const [],
    this.profileImage,
    this.isActive = true,
  });

  Map<String, dynamic> toMap() {
    return {
      "fullName": fullName,
      "phone": phone,
      "email": email,
      "subjectId": subjectId,
      "assignedClasses": assignedClasses,
      "profileImage": profileImage,
      "isActive": isActive,
      "createdAt": FieldValue.serverTimestamp(),
    };
  }

  factory TeacherModel.fromMap(Map<String, dynamic> map, String docId) {
    return TeacherModel(
      id: docId,
      fullName: map["fullName"] ?? "",
      phone: map["phone"],
      email: map["email"],
      subjectId: map["subjectId"],
      profileImage: map["profileImage"],
      assignedClasses: List<String>.from(map["assignedClasses"] ?? []),
      isActive: map["isActive"] ?? true,
    );
  }
}