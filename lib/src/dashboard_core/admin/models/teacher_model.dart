import 'package:cloud_firestore/cloud_firestore.dart';

class TeacherModel {
  String id;
  String fullName;
  String? phone;
  String? email;

  String? subjectId;
  String? subjectName;

  List<String> assignedClasses;

  String? profileImage;

  bool isActive;

  TeacherModel({
    required this.id,
    required this.fullName,
    this.phone,
    this.email,
    this.subjectId,
    this.subjectName,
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
      "subjectName": subjectName,

      "assignedClasses": assignedClasses,
      "profileImage": profileImage,
      "isActive": isActive,

      "createdAt": FieldValue.serverTimestamp(),
    };
  }

  factory TeacherModel.fromMap(
      Map<String, dynamic> map,
      String docId,
      ) {
    return TeacherModel(
      id: docId,

      fullName: map["fullName"] ?? "",

      phone: map["phone"],
      email: map["email"],

      subjectId: map["subjectId"],
      subjectName: map["subjectName"],

      profileImage: map["profileImage"],

      assignedClasses:
          List<String>.from(map["assignedClasses"] ?? []),

      isActive: map["isActive"] ?? true,
    );
  }
}

class TeacherSchedule {
  final String classId;
  final String subjectId;
  final int period;
  final String day;

  TeacherSchedule({
    required this.classId,
    required this.subjectId,
    required this.period,
    required this.day,
  });

  Map<String, dynamic> toMap() {
    return {
      "classId": classId,
      "subjectId": subjectId,
      "period": period,
      "day": day,
    };
  }

  factory TeacherSchedule.fromMap(Map<String, dynamic> map) {
    return TeacherSchedule(
      classId: map['classId'] ?? '',
      subjectId: map['subjectId'] ?? '',
      period: map['period'] ?? 0,
      day: map['day'] ?? '',
    );
  }
}