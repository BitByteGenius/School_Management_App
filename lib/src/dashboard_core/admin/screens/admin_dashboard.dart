import 'package:esc/src/dashboard_core/admin/controller/dashboard_controller.dart';
import 'package:esc/src/dashboard_core/admin/screens/notice_screen/send_notice_screen.dart';
import 'package:esc/src/dashboard_core/admin/screens/student_management/student_management.dart';
import 'package:esc/src/dashboard_core/admin/screens/teacher_management/teacher_management.dart';
import 'package:esc/src/dashboard_core/admin/screens/widget/promotion_class.dart';
import 'package:esc/src/dashboard_core/common_widgets/stat_grid.dart';
import 'package:esc/src/dashboard_core/constants/app_colors.dart';
import 'package:esc/src/features/authentication/screens/login/login_screen.dart';
import 'package:esc/src/utils/constants/image_string.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AdminDashboard extends StatelessWidget {
  AdminDashboard({super.key});

  final controller = Get.put(DashboardController());

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface,
      child: RefreshIndicator(
        onRefresh: controller.fetchDashboard,
        child: CustomScrollView(
          slivers: [
            _appBar(),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _greeting(),
                    //const SizedBox(height: 18),

                    /// STATS
                    Obx(() {
  if (controller.isLoading.value) {
    return const Center(child: CircularProgressIndicator());
  }

  return StatsGrid(
    items: [
      StatTile(
        title: "Total Students",
        value: controller.stats['totalStudents'].toString(),
        icon: Icons.people,
        color: Colors.blue,
      ),
      StatTile(
        title: "Total Teachers",
        value: controller.stats['totalTeachers'].toString(),
        icon: Icons.badge,
        color: Colors.purple,
      ),
      StatTile(
        title: "Fees",
        value: controller.stats['collectedFees'].toString(),
        icon: Icons.account_balance_wallet,
        color: Colors.green,
      ),
      StatTile(
        title: "Tasks",
        value: controller.stats['pendingTasks'].toString(),
        icon: Icons.pending_actions,
        color: Colors.red,
      ),
    ],
  );
}),

                     const SizedBox(height: 28),
                    Text("Quick Actions",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    
                    StatsGrid(items: [
                      StatTile(
                        title: 'Students Profile',
                         icon:Icons.people, 
                         color: Colors.purple,
                         onTap: () {
                         Get.to(() => StudentManagementScreen());
                         },),
                         StatTile(
                        title: 'Teachers Profile',
                         icon:Icons.man, 
                         color: Colors.purple,
                         onTap: () {
                         Get.to(() => TeacherManagementScreen());
                         },),
                         StatTile(
                        title: 'Send Notice',
                         icon:Icons.campaign, 
                         color: Colors.purple,
                         onTap: () {
                         Get.to(() => SendNoticeScreen());
                         },),
                         StatTile(
                        title: 'Class Promotion',
                         icon:Icons.upgrade, 
                         color: Colors.purple,
                         onTap: () {
                         showClassPicker(context);
                         },),
                         ]),     

                    const SizedBox(height: 28),

                    /// RECENT ACTIVITY
                    Obx(() => _recentActivity()),

                    const SizedBox(height: 80),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  // ================= APP BAR =================
  Widget _appBar() {
    return SliverAppBar(
      backgroundColor: AppColors.surface,
      elevation: 0,
      pinned: true,
      title: Row(
        children: [
          CircleAvatar(
            backgroundColor: AppColors.primaryContainer,
            child: Image.asset(
              TImages.tLogoinImage
            ) //Icon(Icons.school, color: AppColors.primary),
          ),
          const SizedBox(width: 10),
          Flexible(
            child: Text(
              "Management Dashboard",
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      actions: [
        /*Stack(
          children: [
            IconButton(
              icon: const Icon(Icons.notifications_none),
              onPressed: () {},
            ),
            Positioned(
              right: 6,
              top: 6,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
                child: const Text("3",
                    style: TextStyle(color: Colors.white, fontSize: 10)),
              ),
            ),
          ],
        ),*/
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
      ],
    );
  }

  // ================= GREETING =================
  Widget _greeting() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Good Morning, Admin 👋",
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          "Here is what is happening across the campus today.",
          style: TextStyle(color: AppColors.onSurfaceVariant),
        ),
      ],
    );
  }

  // ================= RECENT ACTIVITY =================
  Widget _recentActivity() {
    if (controller.isLoading.value) {
      return const Center(child: CircularProgressIndicator());
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text("Recent Activity",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text("VIEW ALL", style: TextStyle(color: Colors.blue)),
          ],
        ),
        const SizedBox(height: 12),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: controller.activities.length,
          itemBuilder: (context, index) {
            final act = controller.activities[index];

            return _activityItem(
              act['action'],
              act['description'],
            );
          },
        )
      ],
    );
  }

  Widget _activityItem(String title, String desc) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: AppColors.primaryContainer,
            child: Icon(Icons.check, color: AppColors.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(desc, style: TextStyle(color: AppColors.onSurfaceVariant)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


