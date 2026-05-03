import 'package:esc/src/dashboard_core/admin/models/class_modals.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ClassController extends GetxController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  var classes = <ClassModel>[].obs;

  
  @override
  void onInit() {
    fetchClasses();
    super.onInit();
  }

  void fetchClasses() {
  _db.collection('classes').snapshots().listen((snapshot) {
    classes.value = snapshot.docs.map((doc) {
      return ClassModel.fromMap(doc.data(), doc.id);
    }).toList();
  });
}
}