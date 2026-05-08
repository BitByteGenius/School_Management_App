import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../models/teacher_model.dart';

class AddEditTeacherController extends GetxController {
  final _db = FirebaseFirestore.instance;

  // ================= LOADING =================
  var isLoading = false.obs;
  var imageFile = Rxn<File>();

  // ================= TEXT CONTROLLERS =================
  final fullNameCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final emailCtrl = TextEditingController();

  // ================= OLD SYSTEM (DO NOT BREAK EXISTING DATA) =================
  var selectedSubjectId = RxnString();
  var assignedClasses = <String>[].obs;
  var isActive = true.obs;

  // ================= NEW SCHEDULE SYSTEM =================
  var selectedClass = ''.obs;
  var selectedPeriod = '1st'.obs;
  var selectedDay = 'Monday'.obs;

  var schedules = <TeacherSchedule>[].obs;

  // ================= SET DATA =================
  void setTeacher(TeacherModel? teacher) {

  if (teacher == null) return;

  fullNameCtrl.text = teacher.fullName;
  phoneCtrl.text = teacher.phone ?? "";
  emailCtrl.text = teacher.email ?? "";

  selectedSubjectId.value =
      teacher.subjectId ?? '';

  assignedClasses.assignAll(
    teacher.assignedClasses,
  );

  schedules.assignAll(
    teacher.schedules,
  );

  isActive.value = teacher.isActive;
}

  /// ================= REMOVE SCHEDULE =================

   void removeSchedule(int index) {
  schedules.removeAt(index);
  }

  // ================= ADD SCHEDULE =================
  void addSchedule() {
    if (selectedClass.value.isEmpty ||
        selectedSubjectId.value == null ||
        selectedSubjectId.value!.isEmpty) {
      Get.snackbar("Error", "Select Class & Subject");
      return;
    }

    schedules.add(
      TeacherSchedule(
        className: selectedClass.value,
        subjectId: selectedSubjectId.value!,
        period: selectedPeriod.value,
        day: selectedDay.value,
      ),
    );
  }

  // ================= SAVE (FULL FIXED) =================
  Future<void> saveTeacher(TeacherModel? old) async {
  try {
    isLoading.value = true;

    final isNew = old == null;

    final docRef = isNew
    ? _db.collection("teachers").doc()
    : _db.collection("teachers").doc(old.id);

    final updatedAssignedClasses = schedules
    .map((e) => e.className)
    .toSet()
    .toList();
    
    final id = docRef.id;

    String? imageUrl = old?.profileImage;

    
      // ================= IMAGE UPLOAD =================
      if (imageFile.value != null) {
        final ref = FirebaseStorage.instance
            .ref()
            .child("teacher_profiles/$id.jpg");

        await ref.putFile(imageFile.value!);
        imageUrl = await ref.getDownloadURL();
      }

      // ================= FINAL DATA =================
      final teacherData = {
        "id": id,
        "fullName": fullNameCtrl.text.trim(),
        "phone": phoneCtrl.text.trim(),
        "email": emailCtrl.text.trim(),

        // OLD SYSTEM (KEEP FOR COMPATIBILITY)
        "subjectId": selectedSubjectId.value ?? "",
        "assignedClasses": updatedAssignedClasses,


        // NEW SYSTEM
        "schedules": schedules.map((e) => e.toMap()).toList(),

        "profileImage": imageUrl,
        "isActive": isActive.value,
      };

      await docRef.set(teacherData);

      Get.back();
      Get.snackbar(
        "Success",
        isNew ? "Teacher Added" : "Teacher Updated",
      );

    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // ================= ATTENDANCE (UNCHANGED) =================
  Future<void> markAttendance({
    required String teacherId,
    required String status,
  }) async {
    try {
      final today =
          DateTime.now().toIso8601String().split('T').first;

      final existing = await FirebaseFirestore.instance
          .collection('Teacher_attendance')
          .where('teacherId', isEqualTo: teacherId)
          .where('date', isEqualTo: today)
          .get();

      if (existing.docs.isNotEmpty) {
        Get.snackbar("Info", "Already marked today");
        return;
      }

      await FirebaseFirestore.instance
          .collection('Teacher_attendance')
          .add({
        "teacherId": teacherId,
        "date": today,
        "status": status,
        "created_at": FieldValue.serverTimestamp(),
      });

      Get.snackbar("Success", "Attendance marked");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }
}