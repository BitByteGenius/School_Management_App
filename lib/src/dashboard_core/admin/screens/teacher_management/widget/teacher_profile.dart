import 'package:flutter/material.dart';

import 'package:esc/src/dashboard_core/admin/models/teacher_model.dart';
import 'package:get/get.dart';

class TeacherProfileScreen extends StatelessWidget {
  final TeacherModel teacher;

  const TeacherProfileScreen({super.key, required this.teacher});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f6fa),

      appBar: AppBar(
        title: const Text("Profile"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            /// ================= PROFILE HEADER =================
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xff1e2a78), Color(0xff3c4fe0)],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 45,
                    backgroundImage: (teacher.profileImage != null &&
                            teacher.profileImage!.isNotEmpty)
                        ? NetworkImage(teacher.profileImage!)
                        : null,
                    child: (teacher.profileImage == null ||
                            teacher.profileImage!.isEmpty)
                        ? Text(
                            teacher.fullName[0],
                            style: const TextStyle(fontSize: 28),
                          )
                        : null,
                  ),

                  const SizedBox(height: 12),

                  Text(
                    teacher.fullName,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    teacher.subjectId ?? "No Subject",
                    style: const TextStyle(color: Colors.white70),
                  ),

                  const SizedBox(height: 10),

                  /// STATUS
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        teacher.isActive ? Icons.circle : Icons.circle_outlined,
                        color: teacher.isActive ? Colors.green : Colors.red,
                        size: 10,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        teacher.isActive ? "Active" : "Inactive",
                        style: const TextStyle(color: Colors.white),
                      )
                    ],
                  )
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// ================= INFO =================
            _infoTile(Icons.phone, "Phone", teacher.phone),
            _infoTile(Icons.email, "Email", teacher.email),

            const SizedBox(height: 20),

            /// ================= CLASSES =================
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Assigned Classes",
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),

            const SizedBox(height: 10),

            Wrap(
              spacing: 8,
              children: teacher.assignedClasses.map((c) {
                return Chip(label: Text(c));
              }).toList(),
            ),

            const SizedBox(height: 30),

            /// ================= STATS =================
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                _statCard("Students", "45"),
                _statCard("Attendance", "98%"),
                _statCard("Rating", "4.5 ⭐"),
              ],
            ),

            const SizedBox(height: 30),

            /// ================= ACTIONS =================
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Get.back();
                    },
                    child: const Text("Back"),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      // you can navigate to edit
                    },
                    child: const Text("Edit Profile"),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  /// ================= INFO TILE =================
  Widget _infoTile(IconData icon, String title, String? value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(fontSize: 12, color: Colors.grey)),
              Text(value ?? "-",
                  style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          )
        ],
      ),
    );
  }
}

/// ================= STAT CARD =================
class _statCard extends StatelessWidget {
  final String title;
  final String value;

  const _statCard(this.title, this.value);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Text(title, style: const TextStyle(fontSize: 12)),
          const SizedBox(height: 6),
          Text(value,
              style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}