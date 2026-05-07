import 'package:esc/src/dashboard_core/constants/app_colors.dart';
import 'package:esc/src/dashboard_core/common_widgets/custom_card.dart';
import 'package:esc/src/dashboard_core/common_widgets/stat_card.dart';
import 'package:esc/src/dashboard_core/student/controller/student_dashboard_controller.dart';
import 'package:esc/src/features/authentication/screens/login/login_screen.dart';
import 'package:esc/src/utils/constants/image_string.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StudentDashboard extends StatelessWidget {
  StudentDashboard({super.key});
  final controller = Get.put(StudentDashboardController());

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface,
      child: Obx(() {
        final name = controller.studentName.value;
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
        return CustomScrollView(
          slivers: [
            //------App Bar-----
            SliverAppBar(
              expandedHeight: 120.0,
              floating: true,
              pinned: true,
              backgroundColor: AppColors.primary,
              flexibleSpace: FlexibleSpaceBar(
                titlePadding: EdgeInsets.only(left: 24, bottom: 16),
                title: Text(
                      "Hi, ${name.isNotEmpty ? name.split(" ").first : "Student"}",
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
  icon: const Icon(Icons.logout),
  onPressed: () {
    Get.dialog(
      AlertDialog(
        title: const Text("Logout"),
        content: const Text("Are you sure you want to logout?"),
        actions: [
          TextButton(
            onPressed: () {
              Get.back(); // close dialog
            },
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back(); // close dialog

              Get.offAll(() => LoginScreen()); // logout properly
            },
            child: const Text("Logout"),
          ),
        ],
      ),
    );
  },
),
                SizedBox(width: 8),
              ],
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //---Profile Overview Card-----
                    CustomCard(
                      padding: EdgeInsets.all(20),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 30,
                            backgroundColor: AppColors.primaryContainer,
                            backgroundImage:
                                AssetImage(TImages.tGoogleLogoImage),
                            //student.avatarURL != null? NtworkImage(student.avatarUrl!): null,
                            child: //Student.avatarUrl == null?,
                                Icon(Icons.person,
                                    size: 32, color: AppColors.primary), //:null
                          ),
                          SizedBox(width: 16),
                          Expanded(
                              child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                controller.studentName.value,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                              SizedBox(width: 4),
                              Text(
                                "Roll No: ${controller.studentRollNumber.value}. Class: ${controller.studentClass.value}",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      color: AppColors.onSurfaceVariant,
                                    ),
                              )
                            ],
                          )),
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.amber.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.star,
                                  color: Colors.amber[700],
                                  size: 16,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  'Gold',
                                  style: TextStyle(
                                    color: Colors.amber[700],
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                    SizedBox(height: 24),
                    //----Quick Stats---

                    Text(
                      'Overview',
                      style: Theme.of(context)
                          .textTheme
                          .titleLarge
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 16),

                    //if (dashboard.isLoading)
                    // const Center(
                    //  child: CircularProgressIndicator(),
                    // ),
                    //else
                    Row(
                      children: [
                        Expanded(
                          child: StatCard(
                            title: 'Attendence',
                            value:
                            "${controller.attendance.value.toStringAsFixed(0)}%",
                            icon: Icons.check_circle_outline,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: StatCard(
                            title: 'Fees',
                            value: '₹${controller.feesDue.value}', 
                            icon: Icons.assignment_late_outlined,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    StatCard(
                      title: 'Pending H/W',
                      value: '${controller.pendingHomework.value} Tasks', 
                      icon: Icons.assignment_late_outlined,
                    )
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
