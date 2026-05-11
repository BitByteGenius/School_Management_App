import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

import 'homework_file_pick_controller.dart';

class HomeworkController extends GetxController {

  final FirebaseFirestore _db =
      FirebaseFirestore.instance;

  RxBool isLoading = false.obs;

  RxString teacherId = "".obs;
  RxString teacherName = "".obs;

  @override
  void onInit() {
    super.onInit();

    final user =
        FirebaseAuth.instance.currentUser;

    if (user != null) {

      teacherId.value = user.uid;

      loadTeacherName();
    }
  }

  /// ================= LOAD TEACHER NAME =================

 Future<void> loadTeacherName() async {

  try {

    final doc = await _db
        .collection("teachers")
        .doc(teacherId.value)
        .get();

    teacherName.value =
        doc.data()?['fullName'] ??
        doc.data()?['name'] ??
        "Teacher";

  } catch (e) {

    teacherName.value = "Teacher";
  }
}

  /// ================= ASSIGN HOMEWORK =================

  Future<String?> assignHomework({

    required String title,
    required String description,
    required String classId,
    required DateTime dueDate,

  }) async {

    try {

      isLoading.value = true;

      final trimmedTitle =
          title.trim();

      final formattedClassId =
          classId.trim();

      final lowerClassId =
          formattedClassId.toLowerCase();

      /// ================= VALIDATION =================

      if (trimmedTitle.isEmpty) {

        Get.snackbar(
          "Error",
          "Please enter homework title",
        );

        return null;
      }

      if (description.trim().isEmpty) {

        Get.snackbar(
          "Error",
          "Please enter description",
        );

        return null;
      }

      /// ================= CHECK DUPLICATE =================

      final existing = await _db
          .collection("homeworks")
          .where(
            "classIdLower",
            isEqualTo: lowerClassId,
          )
          .where(
            "title",
            isEqualTo: trimmedTitle,
          )
          .get();

      if (existing.docs.isNotEmpty) {

        Get.snackbar(
          "Duplicate",
          "Homework already assigned",
        );

        return null;
      }

      /// ================= CREATE DOC =================

     final docRef =
    _db.collection("homeworks").doc();

final fileController =
    Get.find<HomeworkFileController>();

String fileUrl = "";

/// ================= FILE UPLOAD =================

if (fileController.selectedFile.value != null) {

  fileUrl =
      await fileController.uploadFile(
            docRef.id,
          ) ??
          "";

  print("Uploaded File URL => $fileUrl");
}

/// ================= FILE TYPE =================

final fileName =
    fileController.fileName.value
        .toLowerCase();

String fileType = "";

if (
    fileName.endsWith(".pdf") &&
    fileUrl.isNotEmpty) {

  fileType = "pdf";

} else if (
    fileName.isNotEmpty &&
    fileUrl.isNotEmpty) {

  fileType = "image";
}
      /// ================= AUTO DELETE AFTER 7 DAYS =================

      final expiryDate =
          DateTime.now().add(
        const Duration(days: 7),
      );

      /// ================= SAVE =================

      await docRef.set({

        "id": docRef.id,

        "title": trimmedTitle,

        "description":
            description.trim(),

        /// FOR UI
        "classId":
            formattedClassId,

        /// FOR SEARCH
        "classIdLower":
            lowerClassId,

        "teacherId":
            teacherId.value,

        /// SENDER TEACHER NAME
        "teacherName":
            teacherName.value,

        "fileUrl": fileUrl,

        "fileType": fileType,

        "status": "assigned",

        "createdAt":
            FieldValue.serverTimestamp(),

        "dueDate":
            Timestamp.fromDate(dueDate),

        "expiryDate":
            Timestamp.fromDate(expiryDate),
      });

      /// CLEAR FILE

      fileController.clearFile();

      Get.snackbar(
        "Success",
        "Homework Assigned Successfully",
      );

      return docRef.id;

    } catch (e) {

      Get.snackbar(
        "Error",
        e.toString(),
      );

      return null;

    } finally {

      isLoading.value = false;
    }
  }
}