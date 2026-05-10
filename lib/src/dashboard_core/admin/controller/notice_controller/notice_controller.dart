import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import '../../models/notice_model.dart';

class NoticeController extends GetxController {
  final FirebaseFirestore _db =
      FirebaseFirestore.instance;

  var notices = <NoticeModel>[].obs;

  var isLoading = true.obs;

  var selectedCategory = 'All'.obs;
  var selectedClass = 'All'.obs;

  var classList = <String>[].obs;

  @override
  void onInit() {
    super.onInit();

    fetchClasses();
    fetchNotices();
  }

  /// ================= FETCH CLASSES =================

  void fetchClasses() {
    _db.collection("classes").snapshots().listen((
      snapshot,
    ) {
      classList.value = snapshot.docs
          .map((e) => e['name'].toString())
          .toList();
    });
  }

  /// ================= FETCH NOTICES =================

  void fetchNotices() {
    isLoading.value = true;

    _db
        .collection("notices")
        .orderBy(
          "createdAt",
          descending: true,
        )
        .snapshots()
        .listen((snapshot) {
      notices.value = snapshot.docs
          .map((e) => NoticeModel.fromFirestore(e))
          .toList();

      isLoading.value = false;
    });
  }

  /// ================= FILTER =================

  List<NoticeModel> get filteredNotices {
    return notices.where((n) {

      /// CATEGORY FILTER

      if (selectedCategory.value != 'All' &&
          n.category.toLowerCase() !=
              selectedCategory.value
                  .toLowerCase()) {
        return false;
      }

      /// CLASS FILTER

      if (selectedClass.value != 'All') {
        if (n.targetType == "class") {
          if (n.targetClassName !=
              selectedClass.value) {
            return false;
          }
        }
      }

      return true;
    }).toList();
  }
}