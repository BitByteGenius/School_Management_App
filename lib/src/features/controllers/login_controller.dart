import 'package:esc/src/features/shared/role_router.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class LoginController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  var isLoading = false.obs;

 /* Future<void> login(String email, String password) async {
    try {
      isLoading.value = true;

      //  Login
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid = credential.user!.uid;

      //  Fetch role from Firestore
      final doc = await _db.collection('users').doc(uid).get();

      final role = doc['role'];

      //  Redirect
      final route = getDashboardRoute(role);

      Get.offAllNamed(route);

    } catch (e) {
      Get.snackbar("Login Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }*/
  Future<void> login(String email, String password) async {
  try {
    isLoading.value = true;

    final credential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    final uid = credential.user!.uid;

    print("UID: $uid");

    final doc = await _db.collection('users').doc(uid).get();

    if (!doc.exists) {
      Get.snackbar("Error", "User data not found in Firestore");
      return;
    }

    final role = doc['role'];

    print("ROLE: $role");

    final route = getDashboardRoute(role);

    print("ROUTE: $route");

    Get.offAllNamed(route);

  } catch (e) {
    print("ERROR: $e");
    Get.snackbar("Login Error", e.toString());
  } finally {
    isLoading.value = false;
  }
}
}