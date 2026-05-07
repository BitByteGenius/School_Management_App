import 'dart:io';
import 'package:esc/src/dashboard_core/admin/controller/class_controller.dart';
import 'package:esc/src/dashboard_core/admin/controller/student_fee_setup_controller.dart';
import 'package:esc/src/dashboard_core/admin/models/class_modals.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import '../../models/admin_student.model.dart';

class AddEditStudentController extends GetxController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final classController = Get.find<ClassController>();

  /// Loading
  var isLoading = false.obs;

  /// Image
  final ImagePicker _picker = ImagePicker();
  var imageFile = Rxn<File>();

  /// Form Controllers
  final fullNameCtrl = TextEditingController();
  final rollNumberCtrl = TextEditingController();
  final dobCtrl = TextEditingController();
  final guardianNameCtrl = TextEditingController();
  final guardianPhoneCtrl = TextEditingController();
  final addressCtrl = TextEditingController();

  /// Dropdown
  var selectedClassId = RxnString();
  var selectedGender = "Male".obs;

  /// INIT DATA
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
    try {
      final source = await Get.bottomSheet<ImageSource>(
        Container(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              /// Drag handle
              Container(
                width: 40,
                height: 5,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),

              const Text(
                "Select Image",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              /// Camera
              ListTile(
                leading: const Icon(Icons.camera_alt, color: Colors.blue),
                title: const Text("Take Photo"),
                onTap: () => Get.back(result: ImageSource.camera),
              ),

              /// Gallery
              ListTile(
                leading: const Icon(Icons.photo_library, color: Colors.green),
                title: const Text("Choose from Gallery"),
                onTap: () => Get.back(result: ImageSource.gallery),
              ),

              const SizedBox(height: 10),

              /// Cancel
              TextButton(
                onPressed: () => Get.back(),
                child: const Text("Cancel"),
              ),
            ],
          ),
        ),
        isScrollControlled: true,
      );

      if (source == null) return;

      /// Optional loading (UX improvement)
      Get.dialog(
        const Center(child: CircularProgressIndicator()),
        barrierDismissible: false,
      );

      final picked = await _picker.pickImage(
        source: source,
        imageQuality: 85, // slight compression
      );

      Get.back(); // close loader

      if (picked == null) return;

      await cropImage(File(picked.path));
    } catch (e) {
      Get.back(); // close loader if error

      Get.snackbar(
        "Error",
        "Failed to pick image",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
      );

      print("❌ Image Picker Error: $e");
    }
  }

  // ================= CROP =================
  Future<void> cropImage(File file) async {
    final cropped = await ImageCropper().cropImage(
      sourcePath: file.path,
      compressQuality: 80,
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Crop Image',
          toolbarColor: Colors.blue,
          toolbarWidgetColor: Colors.white,
          lockAspectRatio: false,
        ),
        IOSUiSettings(
          title: 'Crop Image',
        ),
      ],
    );

    if (cropped != null) {
      imageFile.value = File(cropped.path);
    }
  }

  // ================= COMPRESS =================
  Future<File?> compressImage(File file) async {
    final targetPath =
        "${file.parent.path}/compressed_${DateTime.now().millisecondsSinceEpoch}.jpg";

    var result = await FlutterImageCompress.compressAndGetFile(
      file.absolute.path,
      targetPath,
      quality: 70,
    );

    return result != null ? File(result.path) : null;
  }

  // ================= UPLOAD =================
  Future<String?> uploadImage(String studentId) async {
    try {
      if (imageFile.value == null) {
        print("❌ No image selected");
        return null;
      }

      final file = imageFile.value!;

      print("📁 File path: ${file.path}");

      final ref = FirebaseStorage.instance
          .ref()
          .child('student_profiles/$studentId.jpg');

      print("📤 Uploading to: student_profiles/$studentId.jpg");

      // ✅ Upload file (NO compression for testing)
      UploadTask uploadTask = ref.putFile(file);

      // ✅ Wait until upload completes
      TaskSnapshot snapshot = await uploadTask;

      if (snapshot.state == TaskState.success) {
        final downloadUrl = await ref.getDownloadURL();
        print("✅ Upload success: $downloadUrl");
        return downloadUrl;
      } else {
        print("❌ Upload failed");
        return null;
      }
    } catch (e) {
      print("❌ Upload Error: $e");
      return null;
    }
  }

  // ================= SAVE =================
  Future<void> saveStudent(StudentModel? oldStudent) async {
    try {
      isLoading.value = true;

      /// ================= FEE CONTROLLER =================
      final feeController = Get.find<StudentFeeSetupController>();

      /// ================= DOC REF =================
      final docRef = oldStudent == null
          ? _db.collection("students").doc()
          : _db.collection("students").doc(oldStudent.id);

      /// ================= IMAGE =================
      String? imageUrl;

      if (imageFile.value != null) {
        imageUrl = await uploadImage(docRef.id);
      }

      /// ================= CLASS =================
      ClassModel? selectedClass;

      try {
        selectedClass = classController.classes.firstWhere(
          (c) => c.id == selectedClassId.value,
        );
      } catch (e) {
        selectedClass = null;
      }

      /// ================= STUDENT DATA =================
      final student = {
        /// BASIC INFO
        "class": selectedClass != null
            ? "${selectedClass.name}-${selectedClass.section}"
            : "",

        "fullName": fullNameCtrl.text.trim(),

        "classId": selectedClassId.value,

        "rollNumber": rollNumberCtrl.text.trim(),

        "dateOfBirth":
            dobCtrl.text.isEmpty ? null : DateTime.parse(dobCtrl.text),

        "gender": selectedGender.value,

        "guardianName": guardianNameCtrl.text.trim(),

        "guardianPhone": guardianPhoneCtrl.text.trim(),

        "address": addressCtrl.text.trim(),

        "profileImage": imageUrl ?? oldStudent?.profileImage,

        "created_at": FieldValue.serverTimestamp(),

        "isActive": true,

        /// ================= FEES =================

        /// TOTAL FINAL FEE
        "totalFee": feeController.finalFee.value,

        /// DISCOUNT
        "discount": double.tryParse(
              feeController.discountCtrl.text,
            ) ??
            0,

        /// TRANSPORT
        "transportFee": double.tryParse(
              feeController.transportCtrl.text,
            ) ??
            0,

        /// OVERDUE
        "hasOverdue": false,

        /// INSTALLMENTS
        "installments":
            feeController.generateInstallments().map((e) => e.toMap()).toList(),
      };

      /// ================= SAVE =================
      if (oldStudent == null) {
        await docRef.set(student);
      } else {
        await docRef.update(student);
      }

      /// ================= SUCCESS =================
      Get.back();

      Get.snackbar(
        "Success",
        oldStudent == null
            ? "Student Added Successfully"
            : "Student Updated Successfully",
      );
    } catch (e) {
      /// ================= ERROR =================
      Get.snackbar(
        "Error",
        e.toString(),
      );
    } finally {
      /// ================= LOADING FALSE =================
      isLoading.value = false;
    }
  }
}
