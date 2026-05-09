import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class StudentHomeworkController extends GetxController {
  final _db = FirebaseFirestore.instance;

  var homeworkList = <Map<String, dynamic>>[].obs;
  var isLoading = false.obs;

  Future<void> fetchHomework(String classId) async {
    try {
      isLoading.value = true;

      final snapshot = await _db
          .collection("homeworks")
          .where("classId", isEqualTo: classId)
          .orderBy("createdAt", descending: true)
          .get();

      homeworkList.value =
          snapshot.docs.map((e) => e.data()).toList();
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}