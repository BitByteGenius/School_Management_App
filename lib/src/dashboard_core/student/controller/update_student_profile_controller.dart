import 'dart:io';
import 'package:esc/src/dashboard_core/admin/controller/class_controller.dart';
import 'package:esc/src/dashboard_core/admin/models/admin_student.model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart';

class AddEditStudentController extends GetxController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final classController = Get.find<ClassController>();

  var isLoading = false.obs;

  final ImagePicker _picker = ImagePicker();
  var imageFile = Rxn<File>();

  final fullNameCtrl = TextEditingController();
  final rollNumberCtrl = TextEditingController();
  final dobCtrl = TextEditingController();
  final guardianNameCtrl = TextEditingController();
  final guardianPhoneCtrl = TextEditingController();
  final addressCtrl = TextEditingController();

  var selectedClassId = RxnString();
  var selectedGender = "Male".obs;

  // ================= INIT =================
  void setStudent(StudentModel? student) {
    if (student == null) return;

    fullNameCtrl.text = student.fullName;
    rollNumberCtrl.text = student.rollNumber ?? '';
    dobCtrl.text =
        student.dateOfBirth?.toIso8601String().split('T').first ?? '';
    guardianNameCtrl.text = student.guardianName ?? '';
    guardianPhoneCtrl.text = student.guardianPhone ?? '';
    addressCtrl.text = student.addressStreet ?? '';

    selectedClassId.value = student.classId;
    selectedGender.value = student.gender ?? "Male";
  }

  // ================= IMAGE PICK =================
  Future<void> pickImage() async {
    final source = await Get.bottomSheet<ImageSource>(
      Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text("Camera"),
              onTap: () => Get.back(result: ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo),
              title: const Text("Gallery"),
              onTap: () => Get.back(result: ImageSource.gallery),
            ),
          ],
        ),
      ),
    );

    if (source == null) return;

    final picked = await _picker.pickImage(
      source: source,
      imageQuality: 85,
    );

    if (picked == null) return;

    await cropImage(File(picked.path));
  }

  Future<void> cropImage(File file) async {
    final cropped = await ImageCropper().cropImage(
      sourcePath: file.path,
      compressQuality: 80,
    );

    if (cropped != null) {
      imageFile.value = File(cropped.path);
    }
  }

  Future<String?> uploadImage(String studentId) async {
    try {
      if (imageFile.value == null) return null;

      final ref = FirebaseStorage.instance
          .ref()
          .child('student_profiles/$studentId.jpg');

      await ref.putFile(imageFile.value!);
      return await ref.getDownloadURL();
    } catch (e) {
      print("Upload error: $e");
      return null;
    }
  }

  // ================= SAVE FIXED =================
  Future<void> saveStudent({
    required StudentModel? oldStudent,
    required bool isSelfEdit,
  }) async {
    try {
      isLoading.value = true;

      final docId =
          oldStudent?.id ?? FirebaseAuth.instance.currentUser!.uid;

      final docRef = _db.collection("students").doc(docId);

      String? imageUrl;
      if (imageFile.value != null) {
        imageUrl = await uploadImage(docId);
      }

      /// 🔥 SAFE DATA BUILDER
      final Map<String, dynamic> data = {};

      void put(String key, dynamic value) {
        if (value != null && value.toString().trim().isNotEmpty) {
          data[key] = value;
        }
      }

      // ================= CORE =================
      put("studentId", docId);
      put("studentName", fullNameCtrl.text.trim());

      // 🔒 LOCKED FIELDS (never change by student)
      put("classId", oldStudent?.classId);
      put("rollNo", oldStudent?.rollNumber);

      // className safe resolve
      final className = classController.classes
          .firstWhereOrNull((c) => c.id == oldStudent?.classId)
          ?.name;

      put("className", className);

      // ================= EDITABLE =================
      put("gender", selectedGender.value);
      put("guardianName", guardianNameCtrl.text.trim());
      put("guardianPhone", guardianPhoneCtrl.text.trim());
      put("address", addressCtrl.text.trim());

      // image always safe overwrite
      data["profileImage"] = imageUrl ?? oldStudent?.profileImage;
      data["updatedAt"] = FieldValue.serverTimestamp();

      // ================= SAVE =================
      await docRef.set(data, SetOptions(merge: true));

      Get.back();

      Get.snackbar(
        "Success",
        isSelfEdit
            ? "Profile updated successfully"
            : (oldStudent == null
                ? "Student added successfully"
                : "Student updated successfully"),
      );
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}