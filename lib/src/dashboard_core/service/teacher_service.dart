import 'package:cloud_firestore/cloud_firestore.dart';
import '../admin/models/teacher_model.dart';

class TeacherService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  CollectionReference get ref => _db.collection("teachers");

  // ================= STREAM ALL =================
  Stream<List<TeacherModel>> getTeachers() {
    return ref.snapshots().map((snap) {
      return snap.docs.map((doc) {
        return TeacherModel.fromMap(
          doc.data() as Map<String, dynamic>,
          doc.id,
        );
      }).toList();
    });
  }

  // ================= ADD =================
  Future<void> addTeacher(TeacherModel teacher) async {
    final doc = ref.doc(); // auto ID

    final newTeacher = TeacherModel(
      id: doc.id,
      fullName: teacher.fullName,
      phone: teacher.phone,
      email: teacher.email,
      subjectId: teacher.subjectId,
      assignedClasses: teacher.assignedClasses,
      profileImage: teacher.profileImage,
      isActive: teacher.isActive,
    );

    await doc.set(newTeacher.toMap());
  }

  // ================= UPDATE =================
  Future<void> updateTeacher(TeacherModel teacher) async {
    await ref.doc(teacher.id).update(teacher.toMap());
  }

  // ================= DELETE =================
  Future<void> deleteTeacher(String id) async {
    await ref.doc(id).delete();
  }
}