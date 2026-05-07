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

  List<TeacherSchedule> schedules;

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
    this.schedules = const [],
  });

  // ================= TO MAP =================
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

      "schedules": schedules.map((e) => e.toMap()).toList(),

      "createdAt": FieldValue.serverTimestamp(),
    };
  }

  // ================= FROM MAP =================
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
      isActive: map["isActive"] ?? true,

      assignedClasses: List<String>.from(
        map["assignedClasses"] ?? [],
      ),

      schedules: (map["schedules"] as List? ?? [])
          .map((e) => TeacherSchedule.fromMap(
                Map<String, dynamic>.from(e),
              ))
          .toList(),
    );
  }
}

class TeacherSchedule {
  final String className;
  final String subjectId;
  final String period;
  final String day;

  TeacherSchedule({
    required this.className,
    required this.subjectId,
    required this.period,
    required this.day,
  });

  Map<String, dynamic> toMap() {
    return {
      "className": className,
      "subjectId": subjectId,
      "period": period,
      "day": day,
    };
  }

  factory TeacherSchedule.fromMap(Map<String, dynamic> map) {
    return TeacherSchedule(
      className: map["className"] ?? "",
      subjectId: map["subjectId"] ?? "",
      period: map["period"] ?? "",
      day: map["day"] ?? "",
    );
  }
}