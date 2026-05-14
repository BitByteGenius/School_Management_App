import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:esc/src/dashboard_core/admin/screens/fee_management_screen/service/firebase_fee_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AdminFeeController extends GetxController {
  final FeeService _service = FeeService();

  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  var loading = false.obs;

  /// ===============================
  /// FEE STRUCTURE LIST
  /// ===============================

  RxList<Map<String, dynamic>> feeStructures =
      <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchFeeStructures();
  }

  //==========Fetch classes=========
  Stream<List<String>> getClasses() {
  return FirebaseFirestore.instance
      .collection("classes")
      .snapshots()
      .map(
        (snapshot) => snapshot.docs
            .map(
              (e) => e["name"]
                  .toString(),
            )
            .toList(),
      );
}

  /// ===============================
  /// FETCH ALL FEE STRUCTURES
  /// ===============================

  Future<void> fetchFeeStructures() async {
    loading.value = true;

    final snapshot = await _firestore
        .collection("fee_structures")
        .orderBy("createdAt", descending: true)
        .get();

    feeStructures.value = snapshot.docs.map((e) {
      return {
        "id": e.id,
        ...e.data(),
      };
    }).toList();

    loading.value = false;
  }

  /// ===============================
  /// CREATE
  /// ===============================

  Future<void> createFeeStructure({
    required String classId,
    required double tuitionFee,
    required double examFee,
    required double transportFee,
    required double hostelFee,
    required double libraryFee,
    required double admissionFee,
    required String planType,
  }) async {
    loading.value = true;

    await _service.createFeeStructure(
      classId: classId,
      tuitionFee: tuitionFee,
      examFee: examFee,
      transportFee: transportFee,
      hostelFee: hostelFee,
      libraryFee: libraryFee,
      admissionFee: admissionFee,
      planType: planType,
    );

    await fetchFeeStructures();

    loading.value = false;

    Get.snackbar(
  "Success",
  "Fee Structure Created",

  snackPosition:
      SnackPosition.TOP,

  backgroundColor:
      Colors.green,

  colorText: Colors.white,

  margin:
      const EdgeInsets.all(12),

  borderRadius: 12,
);
  }

  /// ===============================
  /// UPDATE
  /// ===============================

  Future<void> updateFeeStructure({
    required String docId,
    required String classId,
    required double tuitionFee,
    required double examFee,
    required double transportFee,
    required double hostelFee,
    required double libraryFee,
    required double admissionFee,
    required String planType,
  }) async {
    loading.value = true;

    await _firestore
        .collection("fee_structures")
        .doc(docId)
        .update({
      "classId": classId,
      "tuitionFee": tuitionFee,
      "examFee": examFee,
      "transportFee": transportFee,
      "hostelFee": hostelFee,
      "libraryFee": libraryFee,
      "admissionFee": admissionFee,
      "planType": planType,
      "updatedAt": FieldValue.serverTimestamp(),
    });

    await fetchFeeStructures();

    loading.value = false;

    Get.snackbar(
      "Updated",
      "Fee Structure Updated Successfully",
    );
  }

  /// ===============================
  /// DELETE
  /// ===============================

  Future<void> deleteFeeStructure(
    String docId,
  ) async {
    Get.dialog(
      AlertDialog(
        title: const Text("Delete"),
        content: const Text(
          "Are you sure you want to delete this fee structure?",
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text("Cancel"),
          ),

          ElevatedButton(
            onPressed: () async {
              Get.back();

              loading.value = true;

              await _firestore
                  .collection("fee_structures")
                  .doc(docId)
                  .delete();

              await fetchFeeStructures();

              loading.value = false;

              Get.snackbar(
                "Deleted",
                "Fee Structure Deleted",
              );
            },
            child: const Text("Delete"),
          )
        ],
      ),
    );
  }
}