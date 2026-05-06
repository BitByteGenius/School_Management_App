import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class AdminApprovalScreen extends StatelessWidget {
  AdminApprovalScreen({super.key});

  final db = FirebaseFirestore.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        elevation: 0,
        title: const Text("User Approvals"),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: db
            .collection('users')
            .where('status', isEqualTo: 'pending')
            .snapshots(),
        builder: (context, snapshot) {

          // 🔄 LOADING
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // ❌ EMPTY STATE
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
              final u = users[i];

              return _userCard(u);
            },
          );
        },
      ),
    );
  }

  // ================= USER CARD =================
  Widget _userCard(QueryDocumentSnapshot u) {
    final data = u.data() as Map<String, dynamic>;
    final userName = data['fullName'] ?? data['name'] ?? 'No Name';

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

        /// 👤 PROFILE ICON
        CircleAvatar(
          radius: 26,
          backgroundColor: Colors.blue.shade50,
          child: Text(
            userName.isNotEmpty ? userName[0].toUpperCase() : "U",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: Colors.blue,
            ),
          ),
        ),

        const SizedBox(width: 14),

        /// 📝 USER INFO
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(
                userName,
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
                    data['role'] ?? 'User',
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(width: 10),

        /// ✅ ACTION BUTTONS
        Column(
          children: [

            InkWell(
  onTap: () async {
    await db.collection('users').doc(u.id).update({
      "status": "approved",
      "isApproved": true,
    });

    Get.snackbar("Success", "User Approved ✅");
  },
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

            InkWell(
              onTap: () {
                db.collection('users').doc(u.id).update({
                  "status": "rejected"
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
}