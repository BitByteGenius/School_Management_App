import 'package:esc/src/dashboard_core/admin/controller/subjects_controller.dart';
import 'package:esc/src/dashboard_core/constants/app_colors.dart';
import 'package:esc/src/dashboard_core/teachers/controller/teacher_dashboard_controller.dart';
import 'package:esc/src/features/authentication/screens/login/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TeacherDashboardScreen extends StatelessWidget {
  TeacherDashboardScreen({super.key});

  final c = Get.put(TeacherDashboardController());

    final subjectController = Get.find<SubjectController>();


  String getSubjectName(String? id) {
  if (id == null || id.isEmpty) return "No Subject";

  final subject = subjectController.subjects
      .firstWhereOrNull((s) => s.id == id);

  return subject?.name ?? "Loading...";
}


  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isTablet = size.width > 600;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Obx(() {
          if (c.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            padding: EdgeInsets.all(isTablet ? 28 : 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// ================= HEADER =================
                _header(),

                const SizedBox(height: 20),

                /// ================= HERO CARD =================
                _heroCard(isTablet),

                const SizedBox(height: 20),

                /// ================= QUICK ACTIONS =================
                Text(
                  "Quick Command Center",
                  style: TextStyle(
                    fontSize: isTablet ? 20 : 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 4,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: isTablet ? 4 : 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.2,
                  ),
                  itemBuilder: (_, i) {
                    final items = [
                      _actionCard(Icons.check, "Attendance"),
                      _actionCard(Icons.upload, "Homework"),
                      _actionCard(Icons.campaign, "Notice"),
                      _actionCard(Icons.people, "Students"),
                    ];
                    return items[i];
                  },
                ),

                const SizedBox(height: 20),

                /// ================= CLASSES =================
                Text(
                  "My Classes",
                  style: TextStyle(
                    fontSize: isTablet ? 20 : 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: c.todayClasses.length,
                  itemBuilder: (_, i) {
                    final cls = c.todayClasses[i];

                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                          )
                        ],
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.blue.shade100,
                            child: Text(
                              (cls['class_name'] ?? "").toString(),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          const SizedBox(width: 12),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Class ${cls['class_name']} - ${cls['section']}",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
  "Subject: ${getSubjectName(cls['subject_id'])}",
  style: TextStyle(
    color: Colors.grey.shade600,
    fontSize: 13,
  ),
),
                              ],
                            ),
                          ),

                          const Icon(Icons.arrow_forward_ios, size: 16)
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  // ================= HEADER =================
  Widget _header() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Obx(() => Text(
              "Hello, ${c.teacherName.value} 👋",
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            )),

        /// LOGOUT
        IconButton(
          icon: const Icon(Icons.logout),
          onPressed: () {
            Get.dialog(
              AlertDialog(
                title: const Text("Logout"),
                content:
                    const Text("Are you sure you want to logout?"),
                actions: [
                  TextButton(
                    onPressed: () => Get.back(),
                    child: const Text("Cancel"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Get.back();
                      Get.offAll(() => LoginScreen());
                    },
                    child: const Text("Logout"),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  // ================= HERO CARD =================
  Widget _heroCard(bool isTablet) {
    return Container(
      padding: EdgeInsets.all(isTablet ? 24 : 18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xff2E3192), Color(0xff1BFFFF)],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Your schedule is",
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 6),

          const Text(
            "60% complete",
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _stat("${c.assignedClasses}", "Classes"),
              _stat("${c.activeHomeworks}", "Pending"),
              _stat("${c.todayClasses.length}", "Students"),
            ],
          )
        ],
      ),
    );
  }

  // ================= STAT =================
  Widget _stat(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(label, style: const TextStyle(color: Colors.white70)),
      ],
    );
  }

  // ================= ACTION CARD =================
  Widget _actionCard(IconData icon, String title) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
          )
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 30, color: Colors.blue),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}