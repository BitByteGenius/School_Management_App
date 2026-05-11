import 'package:esc/src/dashboard_core/common_widgets/stat_grid.dart';
import 'package:esc/src/dashboard_core/constants/app_colors.dart';
import 'package:esc/src/dashboard_core/student/controller/student_dashboard_controller.dart';
import 'package:esc/src/dashboard_core/student/screens/Drawer/drawer.dart';
import 'package:esc/src/dashboard_core/student/screens/homeWork/homework_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StudentDashboard extends StatelessWidget {
  StudentDashboard({super.key});

  final controller = Get.put(StudentDashboardController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F7FC),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        return RefreshIndicator(
          onRefresh: () async {
            await controller.loadDashboard();
          },
          child: CustomScrollView(
            slivers: [
              /// =====================================
              /// APPBAR
              /// =====================================

              SliverAppBar(
                  expandedHeight: 120.0,
                  floating: true,
                  pinned: true,
                  backgroundColor: AppColors.primary,
                  flexibleSpace: FlexibleSpaceBar(
                    titlePadding: EdgeInsets.only(left: 24, bottom: 16),
                    title: Text(
                      'Good Morning \n${controller.studentName.split(' ').first}',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    //---- Right side top pe colors change karne ke liye----
                    background: Stack(
                      fit: StackFit.expand,
                      children: [
                        Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [AppColors.primary, AppColors.secondary],
                            ),
                          ),
                        ),

                        //-----Top Right me school log ke liye----
                        Positioned(
                          right: -30,
                          top: -10,
                          child: Icon(
                            Icons.school,
                            size: 150,
                            color: Colors.white.withValues(alpha: 0.1),
                          ),
                        ),
                      ],
                    ),
                  ),
                  actions: [
                    IconButton(
                      onPressed: () {
                        Get.to(
                          () => StudentDrawer(
                            studentName: controller.studentName.value,
                            studentClass: controller.studentClass.value,
                            imageUrl: "",
                          ),
                        );
                      },
                      icon: const Icon(
                        Icons.menu,
                        color: Colors.white,
                      ),
                    ),
                  ]),

              /// =====================================
              /// BODY
              /// =====================================

              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// =================================
                      /// PROFILE CARD
                      /// =================================

                      Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 32,
                              backgroundColor: Colors.indigo.shade100,
                              child: const Icon(
                                Icons.person,
                                size: 34,
                                color: Colors.indigo,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    controller.studentName.value,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    "Class : ${controller.studentClass.value}",
                                    style: TextStyle(
                                      color: Colors.grey.shade700,
                                    ),
                                  ),
                                  Text(
                                    "Roll No : ${controller.studentRollNumber.value}",
                                    style: TextStyle(
                                      color: Colors.grey.shade700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 22),

                      StatsGrid(
                        items: [
                          StatTile(
                            title: "Monthly Attendance",
                            value:
                                "${controller.attendance.value.toStringAsFixed(1)}%",
                            icon: Icons.show_chart,
                            color: Colors.blue,
                          ),
                          StatTile(
                            title: "Total Teachers",
                            //value: controller.stats['totalTeachers'].toString(),
                            icon: Icons.badge,
                            color: Colors.purple,
                          ),
                          StatTile(
                            title: "Fees",
                            //value: controller.stats['collectedFees'].toString(),
                            icon: Icons.account_balance_wallet,
                            color: Colors.green,
                          ),
                          StatTile(
                            title: "Tasks",
                            onTap: () {
                        Get.to(() => StudentHomeworkScreen());
                      },
                            icon: Icons.pending_actions,
                            color: Colors.red,
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
