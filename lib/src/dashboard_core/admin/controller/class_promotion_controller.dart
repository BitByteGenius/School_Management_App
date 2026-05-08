import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:esc/src/dashboard_core/admin/models/admin_student.model.dart';
import 'package:get/get.dart';

class ClassPromotionController extends GetxController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  var isLoading = false.obs;

  /// SELECTED STUDENTS
  var selectedStudents = <String>{}.obs;

  void toggleSelection(String id) {
    if (selectedStudents.contains(id)) {
      selectedStudents.remove(id);
    } else {
      selectedStudents.add(id);
    }
  }

  void clearSelection() {
    selectedStudents.clear();
  }

  /// STREAM STUDENTS
  Stream<List<StudentModel>> getStudentsByClassId(String classId) {
    return _db
        .collection('students')
        .where('classId', isEqualTo: classId.trim())
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => StudentModel.fromMap(doc.id, doc.data()))
          .toList();
    });
  }

  /// PROMOTE SELECTED
  Future<void> promoteSelected(String nextClass) async {
    try {
      isLoading.value = true;

      if (selectedStudents.isEmpty) {
        Get.snackbar("Error", "No students selected");
        return;
      }

      WriteBatch batch = _db.batch();
      int roll = 1;

      for (String id in selectedStudents) {
        final ref = _db.collection('students').doc(id);

        batch.update(ref, {
          "classId": nextClass.trim(),
          "rollNo": roll,
        });

        roll++;
      }

      await batch.commit();
      selectedStudents.clear();

      Get.snackbar("Success", "Students promoted");

    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  /// DELETE SELECTED
  Future<void> deleteSelected() async {
    try {
      isLoading.value = true;

      if (selectedStudents.isEmpty) {
        Get.snackbar("Error", "No students selected");
        return;
      }

      WriteBatch batch = _db.batch();

      for (String id in selectedStudents) {
        batch.delete(_db.collection('students').doc(id));
      }

      await batch.commit();
      selectedStudents.clear();

      Get.snackbar("Success", "Students deleted");

    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}