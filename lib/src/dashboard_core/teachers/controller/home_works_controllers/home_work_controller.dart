import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'homework_file_pick_controller.dart';

class HomeworkController extends GetxController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  var isLoading = false.obs;

  var teacherId = "".obs;
  var teacherName = "".obs;

  @override
  void onInit() {
    super.onInit();
    teacherId.value = FirebaseAuth.instance.currentUser!.uid;
  }

  /// ================= ASSIGN HOMEWORK =================
  Future<String?> assignHomework({
    required String title,
    required String description,
    required String classId,
    required String teacherId,
    required String teacherName,
    required DateTime dueDate,
  }) async {
    try {
      isLoading.value = true;

      final trimmedTitle = title.trim();

      /// 🔴 CHECK DUPLICATE
      final existing = await _db
          .collection("homeworks")
          .where("classId", isEqualTo: classId)
          .where("teacherId", isEqualTo: teacherId)
          .where("title", isEqualTo: trimmedTitle)
          .get();

      if (existing.docs.isNotEmpty) {
        Get.snackbar("Denied", "Same homework already exists");
        return null;
      }

      final docRef = _db.collection("homeworks").doc();

      final fileController = Get.find<HomeworkFileController>();

      final fileUrl = await fileController.uploadFile(docRef.id);

      await docRef.set({
        "id": docRef.id,
        "title": trimmedTitle,
        "description": description,

        "classId": classId,
        "teacherId": teacherId,
        "teacherName": teacherName,

        "fileUrl": fileUrl,
        "fileType": fileController.fileName.value.contains(".pdf")
            ? "pdf"
            : "image",

        /// 🔥 CORRECT STATUS FOR TEACHER CREATED HOMEWORK
        "status": "assigned",

        "createdAt": FieldValue.serverTimestamp(),
        "dueDate": dueDate,
      });

      fileController.clearFile();

      Get.snackbar("Success", "Homework assigned");

      return docRef.id;
    } catch (e) {
      Get.snackbar("Error", e.toString());
      return null;
    } finally {
      isLoading.value = false;
    }
  }
}