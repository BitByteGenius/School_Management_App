import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:esc/src/dashboard_core/admin/controller/admin_pages_controller.dart';
import 'package:esc/src/dashboard_core/student/controller/student_nav_controller.dart';
import 'package:esc/src/dashboard_core/teachers/teacher_dashboard_navigation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  var isLoading = false.obs;

  // 🔥 ROLE + CLASS
  var selectedRole = 'student'.obs;
  var selectedClass = RxnString();
  var classList = <String>[].obs;

  // 🔥 OTP DATA
  var verificationId = ''.obs;
  var otpPhone = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchClasses();
  }

  // ================= FETCH CLASSES =================
  void fetchClasses() {
    _db.collection('classes').snapshots().listen((snapshot) {
      classList.value =
          snapshot.docs.map((e) => e['name'].toString()).toList();
    });
  }

  // ================= SIGNUP =================
  Future<void> signup({
    required String name,
    required String email,
    required String password,
    required String role,
    String? classId,
    String? rollNo,
    String? guardianName,
    String? phone,
  }) async {
    try {
      isLoading.value = true;

      final cred = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      await _db.collection('users').doc(cred.user!.uid).set({
        "name": name,
        "email": email,
        "role": role,
        "status": "pending",

        // STUDENT DATA
        "classId": role == 'student' ? classId : null,
        "rollNo": role == 'student' ? rollNo : null,
        "guardianName": role == 'student' ? guardianName : null,

        // COMMON
        "phone": phone,

        "created_at": FieldValue.serverTimestamp(),
      });

      Get.snackbar("Success", "Account created. Wait for approval");

      Get.offAllNamed('/login'); // ✅ FIXED navigation

    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // ================= LOGIN =================
  Future<void> login(String email, String password) async {
    try {
      isLoading.value = true;

      final cred = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      final uid = cred.user!.uid;

      final doc = await _db.collection('users').doc(uid).get();

      // 🔥 ADMIN FALLBACK
      if (!doc.exists) {
        if (email == "admin@gmail.com") {
          Get.offAll(() => AdminNavigationScreen());
          return;
        }

        Get.snackbar("Error", "User data not found");
        return;
      }

      final data = doc.data()!;

      // 🔥 APPROVAL CHECK
      if (data['status'] != 'approved') {
        Get.snackbar("Pending", "Wait for admin approval");
        return;
      }

      // 🔥 ROLE NAVIGATION
      if (data['role'] == 'admin') {
        Get.offAll(() => AdminNavigationScreen());
      } else if (data['role'] == 'teacher') {
        Get.offAll(() => TeacherDashoardNavigation());
      } else {
        Get.offAll(() => StudentDashboardScreen());
      }

    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // ================= SEND OTP =================
  Future<void> sendOtpFirebase(String phone) async {
    try {
      isLoading.value = true;

      // 🔥 CHECK USER EXISTS
      final checkUser = await _db
          .collection('users')
          .where('phone', isEqualTo: phone)
          .get();

      if (checkUser.docs.isEmpty) {
        Get.snackbar("Error", "Phone not registered");
        return;
      }

      otpPhone.value = phone;

      await _auth.verifyPhoneNumber(
        phoneNumber: '+91$phone',

        verificationCompleted: (PhoneAuthCredential credential) async {
          await _auth.signInWithCredential(credential);
        },

        verificationFailed: (e) {
          Get.snackbar("Error", e.message ?? "OTP Failed");
        },

        codeSent: (verId, resendToken) {
          verificationId.value = verId;
          Get.toNamed('/otp'); // go to OTP screen
        },

        codeAutoRetrievalTimeout: (verId) {
          verificationId.value = verId;
        },
      );

    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // ================= VERIFY OTP =================
  Future<void> verifyOtpFirebase(
  String verificationId,
  String otp,
) async {
  try {
    isLoading.value = true;

    final credential = PhoneAuthProvider.credential(
      verificationId: verificationId,
      smsCode: otp,
    );

    await _auth.signInWithCredential(credential);

    Get.snackbar("Success", "OTP Verified");

    // 👉 Go to reset password screen
    Get.offAllNamed('/reset-password');

  } catch (e) {
    Get.snackbar("Error", "Invalid OTP");
  } finally {
    isLoading.value = false;
  }
}

  // ================= RESET PASSWORD =================
  Future<void> updateNewPassword(String newPassword) async {
    try {
      isLoading.value = true;

      final user = _auth.currentUser;

      if (user == null) {
        Get.snackbar("Error", "Session expired");
        return;
      }

      await user.updatePassword(newPassword);

      Get.snackbar("Success", "Password updated");

      await _auth.signOut();

      Get.offAllNamed('/login');

    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // ================= LOGOUT =================
  void logout() async {
    await _auth.signOut();
    Get.offAllNamed('/login');
  }
}