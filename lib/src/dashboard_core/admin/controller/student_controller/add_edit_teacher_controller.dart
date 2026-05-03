import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import '../../models/teacher_model.dart';

class AddEditTeacherController extends GetxController {

  var isLoading = false.obs;
  var imageFile = Rxn<File>();

  final fullNameCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final emailCtrl = TextEditingController();

  var selectedSubjectId = RxnString();
  var assignedClasses = <String>[].obs;
  var isActive = true.obs;

  final _db = FirebaseFirestore.instance;

  // ================= SET DATA =================
  void setTeacher(TeacherModel? teacher) {
    if (teacher == null) return;

    fullNameCtrl.text = teacher.fullName;
    phoneCtrl.text = teacher.phone ?? "";
    emailCtrl.text = teacher.email ?? "";

    selectedSubjectId.value = teacher.subjectId;
    assignedClasses.assignAll(teacher.assignedClasses);
    isActive.value = teacher.isActive;
  }

  // ================= SAVE =================
  Future<void> saveTeacher(TeacherModel? old) async {
    try {
      isLoading.value = true;

      final isNew = old == null;

      // ✅ FIX: proper doc handling
      final docRef = isNew
          ? _db.collection("teachers").doc()
          : _db.collection("teachers").doc(old.id);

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

      // ================= MODEL =================
      final teacher = TeacherModel(
        id: id,
        fullName: fullNameCtrl.text.trim(),
        phone: phoneCtrl.text.trim(),
        email: emailCtrl.text.trim(),
        subjectId: selectedSubjectId.value,
        assignedClasses: List<String>.from(assignedClasses),
        profileImage: imageUrl,
        isActive: isActive.value,
      );

      // ================= FIREBASE SAVE =================
      await docRef.set(teacher.toMap());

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

  // ================= PICK IMAGE =================
  Future<void> pickImage() async {
    try {
      final picker = ImagePicker();

      final source = await Get.bottomSheet<ImageSource>(
        Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text("Camera"),
                onTap: () => Get.back(result: ImageSource.camera),
              ),
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text("Gallery"),
                onTap: () => Get.back(result: ImageSource.gallery),
              ),
            ],
          ),
        ),
      );

      if (source == null) return;

      final pickedFile = await picker.pickImage(source: source);
      if (pickedFile == null) return;

      await cropImage(File(pickedFile.path));

    } catch (e) {
      Get.snackbar("Error", "Image selection failed");
    }
  }

  // ================= CROP IMAGE =================
  Future<void> cropImage(File file) async {
    final cropped = await ImageCropper().cropImage(
      sourcePath: file.path,
      compressQuality: 80,
    );

    if (cropped != null) {
      imageFile.value = File(cropped.path);
    }
  }

  //==================Mark Attendence===================
  Future<void> markAttendance({
  required String teacherId,
  required String status, // present / absent
}) async {
  try {
    final today = DateTime.now().toIso8601String().split('T').first;

    // ✅ prevent duplicate entry for same day
    final existing = await FirebaseFirestore.instance
        .collection('Teacher_attendance')
        .where('teacherId', isEqualTo: teacherId)
        .where('date', isEqualTo: today)
        .get();

    if (existing.docs.isNotEmpty) {
      Get.snackbar("Info", "Attendance already marked today");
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