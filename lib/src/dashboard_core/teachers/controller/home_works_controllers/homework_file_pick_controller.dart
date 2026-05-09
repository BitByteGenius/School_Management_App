import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get/get.dart';

class HomeworkFileController extends GetxController {
  var selectedFile = Rxn<File>();
  var fileName = "".obs;
  var isUploading = false.obs;

  /// PICK FILE
  Future<void> pickFile() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'png', 'jpg', 'jpeg'],
      );

      // ✅ user cancelled
      if (result == null || result.files.isEmpty) return;

      final filePath = result.files.single.path;

      if (filePath == null) return;

      selectedFile.value = File(filePath);
      fileName.value = result.files.single.name;
    } catch (e) {
      print("Pick file error: $e");
    }
  }

  /// RESET FILE
  void clearFile() {
    selectedFile.value = null;
    fileName.value = "";
  }

  /// UPLOAD FILE
  Future<String?> uploadFile(String homeworkId) async {
    try {
      if (selectedFile.value == null) return null;

      isUploading.value = true;

      final file = selectedFile.value!;
      final ext = file.path.split('.').last;

      final ref = FirebaseStorage.instance
          .ref()
          .child("homework_files/$homeworkId.$ext");

      await ref.putFile(file);

      final url = await ref.getDownloadURL();

      isUploading.value = false;
      return url;
    } catch (e) {
      isUploading.value = false;
      print("Upload error: $e");
      return null;
    }
  }
}