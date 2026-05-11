import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get/get.dart';

class HomeworkFileController
    extends GetxController {

  Rxn<File> selectedFile =
      Rxn<File>();

  RxString fileName = "".obs;

  RxBool isUploading = false.obs;

  /// ================= PICK FILE =================

  Future<void> pickFile() async {

    try {

      final result =
          await FilePicker.platform.pickFiles(

        type: FileType.custom,

        allowedExtensions: [
          'pdf',
          'png',
          'jpg',
          'jpeg',
        ],
      );

      /// USER CANCELLED

      if (result == null ||
          result.files.isEmpty) {
        return;
      }

      final filePath =
          result.files.single.path;

      if (filePath == null) {
        return;
      }

      /// SAVE FILE

      selectedFile.value =
          File(filePath);

      fileName.value =
          result.files.single.name;

      print(
        "Selected File => ${fileName.value}",
      );

      update();

    } catch (e) {

      print(
        "Pick file error => $e",
      );

      Get.snackbar(
        "Error",
        "Failed to pick file",
      );
    }
  }

  /// ================= CLEAR FILE =================

  void clearFile() {

    selectedFile.value = null;

    fileName.value = "";

    update();
  }

  /// ================= UPLOAD FILE =================

  Future<String?> uploadFile(
  String homeworkId,
) async {

  try {

    print(
      "SELECTED FILE => ${selectedFile.value}",
    );

    if (selectedFile.value == null) {
      print("FILE IS NULL");
      return null;
    }

    isUploading.value = true;

    final file =
        selectedFile.value!;

    final ext =
        file.path
            .split('.')
            .last;

    final ref =
        FirebaseStorage.instance
            .ref()
            .child(
              "homework_files/$homeworkId.$ext",
            );

    await ref.putFile(file);

    print("UPLOAD SUCCESS");

    final url =
        await ref.getDownloadURL();

    print("URL => $url");

    return url;

  } catch (e) {

    print(
      "UPLOAD ERROR => $e",
    );

    return null;

  } finally {

    isUploading.value = false;
  }
}
}