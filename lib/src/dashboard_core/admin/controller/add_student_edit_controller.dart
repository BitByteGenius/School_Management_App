import 'package:esc/src/dashboard_core/admin/controller/class_controller.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/admin_student.model.dart';

class AddEditStudentController extends GetxController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
    final classController = Get.find<ClassController>();



  /// Loading
  var isLoading = false.obs;

  /// Form Controllers
  final fullNameCtrl = TextEditingController();
  final rollNumberCtrl = TextEditingController();
  final dobCtrl = TextEditingController();
  final guardianNameCtrl = TextEditingController();
  final guardianPhoneCtrl = TextEditingController();
  final addressCtrl = TextEditingController();

  /// Dropdown values
  var selectedClassId = RxnString();
  var selectedGender = "Male".obs;

  /// INIT DATA (for edit)
  void setStudent(StudentModel? student) {
    if (student == null) return;

    fullNameCtrl.text = student.fullName;    rollNumberCtrl.text = student.rollNumber ?? '';
    dobCtrl.text = student.dateOfBirth?.toIso8601String().split('T').first ?? '';
    guardianNameCtrl.text = student.guardianName ?? '';
    guardianPhoneCtrl.text = student.guardianPhone ?? '';
    addressCtrl.text = student.addressStreet ?? '';

    selectedClassId.value = student.classId;
    selectedGender.value = student.gender ?? "Male";
  }




  /// SAVE
  Future<void> saveStudent(StudentModel? oldStudent) async {
    try {
      isLoading.value = true;
      final selectedClass = classController.classes.firstWhere(
      (c) => c['id'] == selectedClassId.value,
        orElse: () => {},
       );

      final student = {
        "class": selectedClass.isNotEmpty
      ? "${selectedClass['name']}-${selectedClass['section']}"
      : "",
        "fullName": fullNameCtrl.text.trim(),
        "classId": selectedClassId.value,
        "rollNumber": rollNumberCtrl.text.trim(),
        "dateOfBirth": dobCtrl.text.isEmpty ? null : DateTime.parse(dobCtrl.text),
        "gender": selectedGender.value,
        "guardianName": guardianNameCtrl.text,
        "guardianPhone": guardianPhoneCtrl.text,
        "address": addressCtrl.text,
        "created_at": FieldValue.serverTimestamp(),
        
      };

      if (oldStudent == null) {
        await _db.collection("students").add(student);
      } else {
        await _db.collection("students").doc(oldStudent.id).update(student);
      }

      Get.back();
      Get.snackbar("Success", oldStudent == null ? "Student Added" : "Updated");

    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}