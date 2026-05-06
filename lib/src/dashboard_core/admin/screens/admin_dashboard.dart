import 'package:esc/src/dashboard_core/admin/blindings/teacher_blinding.dart';
import 'package:esc/src/dashboard_core/admin/controller/dashboard_controller.dart';
import 'package:esc/src/dashboard_core/admin/screens/notice_screen/send_notice_screen.dart';
import 'package:esc/src/dashboard_core/admin/screens/student_management/student_management.dart';
import 'package:esc/src/dashboard_core/admin/screens/teacher_management/teacher_management.dart';
import 'package:esc/src/dashboard_core/constants/app_colors.dart';
import 'package:esc/src/dashboard_core/common_widgets/stat_card.dart';
import 'package:esc/src/features/authentication/screens/login/login_screen.dart';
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
                    const SizedBox(height: 24),

                    /// STATS
                    Obx(() => _statsGrid()),

                    const SizedBox(height: 28),

                    /// QUICK ACTIONS
                    quickActions(),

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
            child: Icon(Icons.school, color: AppColors.primary),
          ),
          const SizedBox(width: 10),
          Flexible(
            child: Text(
              "The Scholastic Curator",
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      actions: [
        Stack(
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
        ),
        IconButton(
          icon: const Icon(Icons.settings),
          onPressed: () {
            Get.to(() => LoginScreen());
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

  // ================= STATS GRID =================
  Widget _statsGrid() {
    if (controller.isLoading.value) {
      return const Center(child: CircularProgressIndicator());
    }

    final stats = controller.stats;

    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.2,
      children: [
        StatCard(
            title: 'Students',
            value: stats['totalStudents'].toString(),
            icon: Icons.people,
            iconColor: AppColors.primary),
        StatCard(
            title: 'Teachers',
            value: stats['totalTeachers'].toString(),
            icon: Icons.badge_rounded,
            iconColor: AppColors.secondary),
        StatCard(
            title: 'Collected Fees',
            value: stats['collectedFees'].toString(),
            icon: Icons.account_balance_wallet_outlined,
            iconColor: AppColors.success),
        StatCard(
            title: 'Pending Task',
            value: stats['pendingTask'].toString(),
            icon: Icons.pending_actions_rounded,
            iconColor: AppColors.error),
      ],
    );
  }

  // ================= QUICK ACTIONS =================
  Widget quickActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Quick Actions",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 14),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              actionChip(
                Icons.person_add,
                "Add Student",
                Colors.green,
                true,
                onTap: () {
                  Get.to(() => StudentManagementScreen(),
                      transition: Transition.rightToLeft);
                },
              ),
              const SizedBox(width: 10),
              actionChip(
                Icons.person_add_alt,
                "Add Teacher",
                Colors.grey,
                false,
                onTap: () {
                  Get.to(() => TeacherManagementScreen(),
                      binding: TeacherBinding(),
                      transition: Transition.rightToLeft);
                },
              ),
              const SizedBox(width: 10),
              actionChip(
                Icons.campaign,
                "Send Notice",
                Colors.grey,
                false,
                onTap: () {
                  Get.to(() => SendNoticeScreen(),
                      transition: Transition.rightToLeft);
                },
              ),
            ],
          ),
        )
      ],
    );
  }

  Widget actionChip(
    IconData icon,
    String label,
    Color color,
    bool active, {
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        decoration: BoxDecoration(
          color: active
              ? color.withOpacity(0.2)
              : AppColors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          children: [
            Icon(icon, color: active ? color : Colors.black54),
            const SizedBox(width: 6),
            Text(label,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: active ? color : Colors.black87,
                )),
          ],
        ),
      ),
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
