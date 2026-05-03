import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DashboardController extends GetxController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// LOADING STATE
  var isLoading = true.obs;

  /// DASHBOARD STATS
  var stats = <String, dynamic>{
    "totalStudents": 0,
    "totalTeachers": 0,
    "collectedFees": 0,
    "pendingTasks": 0,
  }.obs;

  /// ACTIVITIES LIST
  var activities = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();

    /// Load data when screen opens
    fetchDashboard();

    /// Optional: enable realtime updates
    listenDashboard();
  }

  // ================= FETCH (ONE TIME) =================
  Future<void> fetchDashboard() async {
    try {
      isLoading.value = true;

      /// 1. FETCH STATS
      final statsDoc =
          await _db.collection('dashboard').doc('stats').get();

      if (statsDoc.exists) {
        stats.value = statsDoc.data()!;
      }

      /// 2. FETCH ACTIVITIES
      final activitySnapshot = await _db
          .collection('activities')
          .orderBy('created_at', descending: true)
          .limit(10)
          .get();

      activities.value =
          activitySnapshot.docs.map((e) => e.data()).toList();

    } catch (e) {
      print("❌ Error fetching dashboard: $e");
    } finally {
      isLoading.value = false;
    }
  }

  // ================= REALTIME LISTENER (IMPORTANT) =================
  void listenDashboard() {
  /// ✅ Realtime student count
  _db.collection('students').snapshots().listen((snapshot) {
    stats['totalStudents'] = snapshot.docs.length;
    stats.refresh();
  });

  /// ✅ NEW: Realtime teacher count
  _db.collection('teachers').snapshots().listen((snapshot) {
  //print("👨‍🏫 Dashboard Teacher Count: ${snapshot.docs.length}");
  stats['totalTeachers'] = snapshot.docs.length;
  stats.refresh();
 });

  /// Activities (same)
  _db
      .collection('activities')
      .orderBy('created_at', descending: true)
      .limit(10)
      .snapshots()
      .listen((snapshot) {
    activities.value =
        snapshot.docs.map((e) => e.data()).toList();
  });
}

  // ================= ADD ACTIVITY =================
  Future<void> addActivity({
    required String action,
    required String description,
    String type = "general",
  }) async {
    try {
      await _db.collection('activities').add({
        "action": action,
        "description": description,
        "type": type,
        "created_at": FieldValue.serverTimestamp(),
      });
    } catch (e) {
      print("❌ Error adding activity: $e");
    }
  }

  // ================= UPDATE STATS =================
  Future<void> updateStats({
    int? students,
    int? teachers,
    int? fees,
    int? tasks,
  }) async {
    try {
      await _db.collection('dashboard').doc('stats').update({
        if (students != null) "totalStudents": students,
        if (teachers != null) "totalTeachers": teachers,
        if (fees != null) "collectedFees": fees,
        if (tasks != null) "pendingTasks": tasks,
      });
    } catch (e) {
      print("❌ Error updating stats: $e");
    }
  }
}