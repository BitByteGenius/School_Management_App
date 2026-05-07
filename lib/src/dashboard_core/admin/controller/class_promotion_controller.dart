import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class ClassPromotionController extends GetxController {

  final FirebaseFirestore _db =
      FirebaseFirestore.instance;

  var isLoading = false.obs;

  /// EXISTING METHOD
  Stream<QuerySnapshot<Map<String, dynamic>>> getClasses() {
    return _db.collection('classes').snapshots();
  }

  /// ADD THIS METHOD
  Stream<QuerySnapshot<Map<String, dynamic>>> getAllClasses() {
    return _db.collection('classes').snapshots();
  }

  /// ======================================================
  /// PROMOTE CLASS
  /// ======================================================

  Future<void> promoteClass({
    required String currentClass,
    required String nextClass,
  }) async {
    try {
      isLoading.value = true;

      final students = await _db
          .collection('students')
          .where('className', isEqualTo: currentClass)
          .get();

      WriteBatch batch = _db.batch();

      for (var doc in students.docs) {
        batch.update(doc.reference, {
          "className": nextClass,
        });
      }

      await batch.commit();

      Get.snackbar(
        "Success",
        "$currentClass promoted to $nextClass",
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// ======================================================
  /// DELETE CLASS + ALL STUDENTS
  /// ======================================================

  Future<void> deleteClass({
    required String classId,
    required String className,
  }) async {
    try {
      isLoading.value = true;

      final students = await _db
          .collection('students')
          .where('className', isEqualTo: className)
          .get();

      WriteBatch batch = _db.batch();

      /// DELETE STUDENTS
      for (var doc in students.docs) {
        batch.delete(doc.reference);
      }

      /// DELETE CLASS
      batch.delete(
        _db.collection('classes').doc(classId),
      );

      await batch.commit();

      Get.snackbar(
        "Deleted",
        "$className deleted successfully",
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
      );
    } finally {
      isLoading.value = false;
    }
  }
}