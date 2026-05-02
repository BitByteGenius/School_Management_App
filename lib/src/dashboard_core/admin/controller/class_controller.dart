import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ClassController extends GetxController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  var classes = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    fetchClasses();
    super.onInit();
  }

  void fetchClasses() {
    _db.collection('classes').snapshots().listen((snapshot) {
      classes.value = snapshot.docs.map((doc) {
        return {
          "id": doc.id,
          "name": doc['name'],
          "section": doc['section'],
        };
      }).toList();
    });
  }
}