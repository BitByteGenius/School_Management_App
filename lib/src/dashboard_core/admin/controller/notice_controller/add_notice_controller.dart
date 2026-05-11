import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:esc/src/dashboard_core/admin/controller/dashboard_controller.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class AddNoticeController extends GetxController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  var isLoading = false.obs;

  var category = 'general'.obs;
  var targetType = 'all'.obs;

  var selectedClass = Rxn<String>();

  var classList = <String>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchClasses();
  }

  /// ================= FETCH CLASSES =================

  void fetchClasses() {
    _db.collection("classes").snapshots().listen((snapshot) {
      classList.value = snapshot.docs
          .map((e) => e['name'].toString())
          .toList();
    });
  }

  /// ================= SEND NOTICE =================

  Future<void> sendNotice({
    required String title,
    required String content,
    bool isPinned = false,
  }) async {
    try {
      if (title.trim().isEmpty ||
          content.trim().isEmpty) {
        Get.snackbar(
          "Error",
          "Title & Content required",
        );
        return;
      }

      isLoading.value = true;

      final user = FirebaseAuth.instance.currentUser;

      if (user == null) return;

      /// ================= FETCH TEACHER =================

      final teacherDoc = await _db
          .collection("teachers")
          .doc(user.uid)
          .get();

      String teacherName = "Admin";

      if (teacherDoc.exists) {
        teacherName =
            teacherDoc.data()?['fullName'] ??
                "Teacher";
      }

      /// ================= FETCH CLASS =================

      String? className;

if (targetType.value == "class") {
  className = selectedClass.value;
}

      /// ================= SAVE =================

        await _db.collection("notices").add({

      "title": title.trim(),

      "content": content.trim(),

      "category": category.value,

      /// TARGET
      "targetType": targetType.value,

      /// CLASS
      "targetClassId": selectedClass.value,
      "targetClassName": className,

        "isPinned": isPinned,

        "createdBy": user.uid,

        /// 🔥 IMPORTANT FIX
        "createdByName": teacherName,

        "createdByRole": "teacher",

        "createdAt":
            FieldValue.serverTimestamp(),
      });

       //=============For recent Activity===============
       if (!Get.isRegistered<DashboardController>()) {
  Get.put(DashboardController(), permanent: true);
}

await Get.find<DashboardController>().addActivity(
  action: "Notice Sent",
  description:
      "$teacherName sent a ${category.value} notice",
  type: "notice",
);


      Get.back();

      Get.snackbar(
        "Success",
        "Notice sent successfully",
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