import 'package:esc/src/dashboard_core/admin/models/admin_student.model.dart';
import 'package:flutter/material.dart';

class StudentProfileScreen extends StatelessWidget {
  final StudentModel student;

  const StudentProfileScreen({
    super.key,
    required this.student,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title: const Text(
          "Student Profile",
          style: TextStyle(color: Colors.black),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            // ================= HEADER =================
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                vertical: 30,
                horizontal: 20,
              ),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xff4A90E2),
                    Color(0xff6FCF97),
                  ],
                ),
                borderRadius: BorderRadius.circular(24),
              ),

              child: Column(
                children: [

                  // PROFILE IMAGE
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.white,
                    backgroundImage:
                        student.profileImage != null &&
                                student.profileImage!.isNotEmpty
                            ? NetworkImage(student.profileImage!)
                            : null,

                    child:
                        student.profileImage == null ||
                                student.profileImage!.isEmpty
                            ? Text(
                                student.fullName.isNotEmpty
                                    ? student.fullName[0].toUpperCase()
                                    : "?",
                                style: const TextStyle(
                                  fontSize: 34,
                                  fontWeight: FontWeight.bold,
                                ),
                              )
                            : null,
                  ),

                  const SizedBox(height: 16),

                  // NAME
                  Text(
                    student.fullName,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // CLASS + ROLL
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      "${student.displayClass} • Roll No: ${student.rollNumber ?? 'N/A'}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                  ),

                  const SizedBox(height: 14),

                  // STATUS
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: student.isActive
                          ? Colors.green
                          : Colors.red,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      student.isActive ? "Active" : "Inactive",
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ================= BASIC INFO =================
            _infoCard(
              title: "Basic Information",
              children: [

                _infoTile(
                  Icons.badge_outlined,
                  "Full Name",
                  student.fullName,
                ),

                _infoTile(
                  Icons.confirmation_number_outlined,
                  "Roll Number",
                  student.rollNumber,
                ),

                _infoTile(
                  Icons.class_,
                  "Class",
                  student.displayClass,
                ),

                _infoTile(
                  Icons.person_outline,
                  "Gender",
                  student.gender,
                ),

                _infoTile(
                  Icons.calendar_month,
                  "Date of Birth",
                  student.dateOfBirth != null
                      ? student.dateOfBirth!
                          .toString()
                          .split(' ')[0]
                      : null,
                ),
              ],
            ),

            const SizedBox(height: 18),

            // ================= GUARDIAN =================
            _infoCard(
              title: "Guardian Details",
              children: [

                _infoTile(
                  Icons.family_restroom,
                  "Guardian Name",
                  student.guardianName,
                ),

                _infoTile(
                  Icons.phone,
                  "Guardian Phone",
                  student.guardianPhone,
                ),
              ],
            ),

            const SizedBox(height: 18),

            // ================= ADDRESS =================
            _infoCard(
              title: "Address Details",
              children: [

                _infoTile(
                  Icons.home_outlined,
                  "Address",
                  student.addressStreet,
                ),
              ],
            ),

            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }

  // ================= CARD =================
  Widget _infoCard({
    required String title,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text(
            title,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 14),

          ...children,
        ],
      ),
    );
  }

  // ================= INFO TILE =================
  Widget _infoTile(
    IconData icon,
    String title,
    String? value,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Container(
            padding: const EdgeInsets.all(10),

            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(12),
            ),

            child: Icon(
              icon,
              size: 20,
              color: Colors.blue,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  title,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  value == null || value.isEmpty
                      ? "N/A"
                      : value,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}