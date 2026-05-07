import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:esc/src/dashboard_core/admin/models/subject_modals.dart';
import 'package:get/get.dart';

class SubjectController extends GetxController {
  final _db = FirebaseFirestore.instance;

  var subjects = <SubjectModel>[].obs;
  var subjectMap = <String, String>{}.obs;

  @override
  void onInit() {
    super.onInit();
    fetchSubjects();
  }

  void fetchSubjects() {
    _db.collection("subjects").snapshots().listen((snap) {
      final list = snap.docs
          .map((e) => SubjectModel.fromMap(e.data(), e.id))
          .toList();

      subjects.value = list;

      // 🔥 CREATE FAST LOOKUP MAP
      subjectMap.value = {
        for (var s in list) s.id: s.name,
      };
    });
  }
}