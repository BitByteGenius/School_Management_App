import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class StudentHomeworkController
    extends GetxController {

  final FirebaseFirestore _db =
      FirebaseFirestore.instance;

  RxBool isLoading = true.obs;

  RxString studentClassId = "".obs;

  RxList<Map<String, dynamic>>
      homeworks =
      <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();

    loadStudentHomework();
  }

  /// ================= LOAD HOMEWORK =================

  Future<void> loadStudentHomework() async {

    try {

      isLoading.value = true;

      final uid =
          FirebaseAuth.instance.currentUser!.uid;

      /// ================= GET STUDENT =================

      final studentDoc = await _db
          .collection("students")
          .doc(uid)
          .get();

      if (!studentDoc.exists) {

        Get.snackbar(
          "Error",
          "Student not found",
        );

        return;
      }

      /// ================= STUDENT CLASS =================

      studentClassId.value =
          studentDoc.data()?['classId'] ?? "";

      print(
        "Student Class ID: ${studentClassId.value}",
      );

      /// ================= LOAD HOMEWORK =================

      final snapshot = await _db
          .collection("homeworks")
          .where(
  "classIdLower",
  isEqualTo:
      studentClassId.value
          .toLowerCase(),
)
          .get();

      print(
        "Homework Count: ${snapshot.docs.length}",
      );

      List<Map<String, dynamic>>
          loadedHomework = [];

      for (var doc in snapshot.docs) {

        final data = doc.data();

        /// ================= CHECK EXPIRY =================

        final expiry =
            (data['expiryDate']
                    as Timestamp?)
                ?.toDate();

        /// DELETE EXPIRED

        if (expiry != null &&
            expiry.isBefore(
              DateTime.now(),
            )) {

          await doc.reference.delete();

          continue;
        }

        loadedHomework.add(data);
      }

      /// ================= SORT LATEST =================

      loadedHomework.sort((a, b) {

        final aTime =
            (a['createdAt']
                    as Timestamp?)
                ?.millisecondsSinceEpoch ??
                0;

        final bTime =
            (b['createdAt']
                    as Timestamp?)
                ?.millisecondsSinceEpoch ??
                0;

        return bTime.compareTo(aTime);
      });

      homeworks.value =
          loadedHomework;

    } catch (e) {

      print(e);

      Get.snackbar(
        "Error",
        e.toString(),
      );

    } finally {

      isLoading.value = false;
    }
  }

  /// ================= OPEN FILE =================

  Future<void> openFile(
    String url,
  ) async {

    if (url.isEmpty) return;

    final uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {

      await launchUrl(
        uri,
        mode:
            LaunchMode.externalApplication,
      );
    }
  }
}