/// ================= TEACHER DASHBOARD SCREEN =================
library;

import 'package:esc/src/dashboard_core/admin/controller/subjects_controller.dart';
import 'package:esc/src/dashboard_core/admin/models/subject_modals.dart';
import 'package:esc/src/dashboard_core/admin/screens/notice_screen/send_notice_screen.dart';
import 'package:esc/src/dashboard_core/common_widgets/assigned_class_chip.dart';
import 'package:esc/src/dashboard_core/common_widgets/section_card.dart';
import 'package:esc/src/dashboard_core/common_widgets/stat_grid.dart';
import 'package:esc/src/dashboard_core/common_widgets/teacher_schedule_card.dart';
import 'package:esc/src/dashboard_core/constants/app_colors.dart';
import 'package:esc/src/dashboard_core/teachers/controller/teacher_dashboard_controller.dart';
import 'package:esc/src/dashboard_core/teachers/screen/send_homework/assigned_homework.dart';
import 'package:esc/src/features/authentication/screens/login/login_screen.dart';
import 'package:esc/src/utils/constants/image_string.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TeacherDashboardScreen extends StatelessWidget {
  TeacherDashboardScreen({super.key, });


  final c = Get.put(TeacherDashboardController());

  final subjectController = Get.find<SubjectController>();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final isTablet = size.width > 600;

    return Scaffold(
      backgroundColor: AppColors.surface,

      body: SafeArea(
        child: Obx(() {
          if (c.isLoading.value) {
            return const Center(
              child: CircularProgressIndicator(),
            );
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

                const SizedBox(height: 22),

                /// ================= QUICK ACTIONS =================

                const Text(
                  "Quick Actions",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                StatsGrid(
                  items: [
                    StatTile(
                      title: 'Students',
                      icon: Icons.people,
                      color: Colors.purple,
                      onTap: () {},
                    ),

                    StatTile(
                      title: 'Attendance',
                      icon: Icons.check_circle,
                      color: Colors.green,
                      onTap: () {
                        Get.to(() => ());
                      },
                    ),

                    StatTile(
                      title: 'Homework Assign',
                      icon: Icons.assignment,
                      color: Colors.orange,
                      onTap: () {
                        Get.to(() => AssignHomeworkScreen());
                      },
                    ),

                    StatTile(
                      title: 'Send Notice',
                      icon: Icons.campaign,
                      color: Colors.red,
                      onTap: () {
                         Get.to(() => SendNoticeScreen());
                         }
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                /// ================= ASSIGNED CLASSES =================

                SectionCard(
                  title: "Assigned Classes",
                  icon: Icons.class_,

                  child: c.assignedClasses.isEmpty

                      ? const Padding(
                          padding: EdgeInsets.symmetric(vertical: 10),

                          child: Text(
                            "No assigned classes",

                            style: TextStyle(
                              color: Colors.grey,
                            ),
                          ),
                        )

                      : Wrap(
                          spacing: 10,
                          runSpacing: 10,

                          children:
                              c.assignedClasses.map((className) {
                            return AssignedClassChip(
                              className: className,
                            );
                          }).toList(),
                        ),
                ),

                const SizedBox(height: 20),

                /// ================= CLASS SCHEDULE =================

                SectionCard(
                  title: "Class Schedule",
                  icon: Icons.calendar_month,

                  child: c.schedules.isEmpty

                      ? const Padding(
                          padding: EdgeInsets.symmetric(vertical: 10),

                          child: Text(
                            "No schedule assigned",

                            style: TextStyle(
                              color: Colors.grey,
                            ),
                          ),
                        )

                      : Column(
                          children: c.schedules.map((schedule) {
                            final subjectName =
                                subjectController.subjects
                                    .firstWhere(
                                      (s) =>
                                          s.id ==
                                          schedule['subjectId'],

                                      orElse: () => SubjectModel(
                                        id: '',
                                        name: 'Unknown Subject',
                                      ),
                                    )
                                    .name;

                            return Padding(
                              padding:
                                  const EdgeInsets.only(bottom: 12),

                              child: TeacherScheduleCard(
                                className:
                                    schedule['className'] ?? "",

                                subjectName: subjectName,

                                period:
                                    schedule['period'] ?? "",

                                day: schedule['day'] ?? "",
                              ),
                            );
                          }).toList(),
                        ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  /// ================= HEADER =================

  Widget _header() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,

      children: [
        GestureDetector(
          onTap: () {

              Get.dialog(

                AlertDialog(

                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(20),
                  ),

                  title: const Text(
                    "Developer Contact",
                  ),

                  content: const Column(
                    mainAxisSize: MainAxisSize.min,

                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [

                      Row(
                        children: [

                          Icon(Icons.email),

                          SizedBox(width: 10),

                          Expanded(
                            child: Text(
                              "rahulsingh.resume02@gmail.com",
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 15),

                      Row(
                        children: [

                          Icon(Icons.phone),

                          SizedBox(width: 10),

                          Text("+91 6002515672"),
                        ],
                      ),
                    ],
                  ),

                  actions: [

                    TextButton(
                      onPressed: () {
                        Get.back();
                      },

                      child: const Text(
                        "Close",
                      ),
                    ),
                  ],
                ),
              );
            },
          child: CircleAvatar(
  radius: 24,
  backgroundColor: AppColors.primaryContainer,
  child: Padding(
    padding: const EdgeInsets.all(6),
    child: Image.asset(
      TImages.tLogoinImage,
      fit: BoxFit.contain,
    ),
  ),
)
        ),
        Obx(
          () => Text(
            "Welcome, ${c.teacherName.value}",

            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        IconButton(
          icon: const Icon(Icons.logout),

          onPressed: () {
            Get.dialog(
              AlertDialog(
                title: const Text("Logout"),

                content: const Text(
                  "Are you sure you want to logout?",
                ),

                actions: [
                  TextButton(
                    onPressed: () => Get.back(),

                    child: const Text("Cancel"),
                  ),

                  ElevatedButton(
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.red,
  ),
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

  /// ================= HERO CARD =================

  Widget _heroCard(bool isTablet) {
    return Container(
      padding: EdgeInsets.all(isTablet ? 24 : 18),

      decoration: BoxDecoration(
        color: Colors.blue,

        borderRadius: BorderRadius.circular(20),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          const Text(
            "Welcome back 👋",

            style: TextStyle(
              color: Colors.white70,
            ),
          ),

          const SizedBox(height: 6),

          const Text(
            "Manage classes, homework, and schedules efficiently",

            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment:
                MainAxisAlignment.spaceBetween,

            children: [
              _stat(
                "${c.assignedClassesCount.value}",
                "Classes",
              ),

              _stat(
                "${c.activeHomeworks.value}",
                "Homework",
              ),

              _stat(
                "${c.schedules.length}",
                "Schedules",
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// ================= SMALL STAT =================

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

        Text(
          label,

          style: const TextStyle(
            color: Colors.white70,
          ),
        ),
      ],
    );
  }
}