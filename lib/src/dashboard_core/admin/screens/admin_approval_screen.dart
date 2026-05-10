import 'package:esc/src/dashboard_core/common_widgets/dashboard_back_wrapper.dart';
import 'package:esc/src/features/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class AdminApprovalScreen extends StatelessWidget {
  AdminApprovalScreen({super.key});

  final FirebaseFirestore db = FirebaseFirestore.instance;
  final authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return DashboardBackWrapper(
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F7FB),
      
        appBar: AppBar(
          elevation: 0,
          title: Center(child: const Text("User Approvals", style: TextStyle(fontWeight: FontWeight.bold),)),
          centerTitle: true,
          //backgroundColor: Colors.white,
          //foregroundColor: Colors.black,
        ),
      
        body: StreamBuilder<QuerySnapshot>(
          stream: db
              .collection('users')
              .where('status', isEqualTo: 'pending')
              .snapshots(),
          builder: (context, snapshot) {
      
            /// 🔄 LOADING
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
      
            /// ❌ EMPTY
            if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
              return const Center(
                child: Text(
                  "No pending approvals 🎉",
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              );
            }
      
            final users = snapshot.data!.docs;
      
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: users.length,
              itemBuilder: (context, i) {
                return _userCard(users[i]);
              },
            );
          },
        ),
      ),
    );
  }

  
  // ================= USER CARD =================
  Widget _userCard(QueryDocumentSnapshot u) {
    final data = u.data() as Map<String, dynamic>;

    final userId = u.id;
    final name = data['fullName'] ?? data['name'] ?? "No Name";
    final role = (data['role'] ?? "user").toString().toLowerCase();

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [

          /// 👤 AVATAR
          CircleAvatar(
            radius: 26,
            backgroundColor: Colors.blue.shade50,
            child: Text(
              name.isNotEmpty ? name[0].toUpperCase() : "U",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Colors.blue,
              ),
            ),
          ),

          const SizedBox(width: 14),

          /// 📝 INFO
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.badge, size: 14, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(
                      role.toUpperCase(),
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(width: 10),

          /// ✅ ACTIONS
          Column(
            children: [

              /// APPROVE BUTTON
              InkWell(
                onTap: () => _approveUser(userId, data),
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.check, color: Colors.green),
                ),
              ),

              const SizedBox(height: 8),

              /// REJECT BUTTON
              InkWell(
                onTap: () async {
                  await db.collection('users').doc(userId).update({
                    "status": "rejected",
                  });

                  Get.snackbar("Rejected", "User Rejected ❌");
                },
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.close, color: Colors.red),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  // ================= APPROVE FUNCTION =================
  Future<void> _approveUser(
      String userId, Map<String, dynamic> data) async {
    try {
      Get.dialog(
        const Center(child: CircularProgressIndicator()),
        barrierDismissible: false,
      );

      final role = (data['role'] ?? "").toString().toLowerCase();

      /// 🔹 UPDATE USER STATUS
      await db.collection('users').doc(userId).update({
        "status": "approved",
        "isApproved": true,
      });

      /// 🔹 CREATE TEACHER
      if (role == "teacher") {
        final doc = await db.collection('teachers').doc(userId).get();

        if (!doc.exists) {
          await db.collection('teachers').doc(userId).set({
            "fullName": data['fullName'] ?? data['name'] ?? "",
            "email": data['email'] ?? "",
            "phone": data['phone'] ?? "",
            "subjectId": null,
            "assignedClasses": [],
            "profileImage": null,
            "isActive": true,
            "createdAt": FieldValue.serverTimestamp(),
          });
        }
      }

      /// 🔹 CREATE STUDENT
      if (role == "student") {
        final doc = await db.collection('students').doc(userId).get();

        if (!doc.exists) {
          await db.collection('students').doc(userId).set({
            "fullName": data['fullName'] ?? data['name'] ?? "",
            "email": data['email'] ?? "",
            "phone": data['phone'] ?? "",
            "classId": data['classId'],
            "rollNo": data['rollNo'],
            "profileImage": null,
            "isActive": true,
            "createdAt": FieldValue.serverTimestamp(),
          });
        }
      }

      Get.back(); // close loader
      Get.snackbar("Success", "User Approved ✅");

    } catch (e) {
      Get.back();
      Get.snackbar("Error", e.toString());
    }
  }
}