import 'package:esc/src/dashboard_core/admin/controller/notice_controller/notice_controller.dart';
import 'package:esc/src/dashboard_core/common_widgets/dashboard_back_wrapper.dart';
import 'package:esc/src/features/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:esc/src/dashboard_core/constants/app_colors.dart';
import 'package:esc/src/dashboard_core/common_widgets/custom_card.dart';

class NoticeScreen extends StatelessWidget {
  NoticeScreen({super.key});
  final authController = Get.find<AuthController>();


  final controller = Get.put(NoticeController());

  final List<String> categories = [
    'All',
    'Important',
    'Exam',
    'Event',
    'Academic',
  ];

  @override
  Widget build(BuildContext context) {
    return DashboardBackWrapper(
      child: Scaffold(
        backgroundColor: AppColors.surface,
        appBar: AppBar(
          title: Center(child: const Text('Notice Board', style: TextStyle(fontWeight: FontWeight.bold),)),
          backgroundColor: AppColors.surfaceContainerLowest,
        ),
      
        body: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }
      
          return Column(
            children: [
      
              // 🔥 CATEGORY CHIPS (like your 2nd code)
              Container(
        padding: const EdgeInsets.all(12),
        color: AppColors.surfaceContainerLowest,
        child: SizedBox(
      height: 40,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Obx(() => Row(
          children: categories.map((cat) {
      
            final isSelected =
                controller.selectedCategory.value == cat;
      
            return GestureDetector(
              onTap: () =>
                  controller.selectedCategory.value = cat,
              child: Container(
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primary
                      : AppColors.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  cat,
                  style: TextStyle(
                    color: isSelected
                        ? Colors.white
                        : AppColors.onSurface,
                    fontSize: 12,
                  ),
                ),
              ),
            );
          }).toList(),
        )),
      ),
        ),
      ),
      
              // 🔥 CLASS DROPDOWN (from Firebase)
              Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Obx(() => DropdownButton<String>(
          value: controller.selectedClass.value,
          isExpanded: true,
          items: [
            const DropdownMenuItem(
              value: 'All',
              child: Text('All Classes'),
            ),
            ...controller.classList.map((c) {
              final value = c.toLowerCase().trim();
              return DropdownMenuItem(
                value: value,
                child: Text(c),
              );
            }),
          ],
          onChanged: (val) {
            controller.selectedClass.value = val ?? 'All';
          },
        )),
      ),
              const SizedBox(height: 10),
      
              // 🔥 LIST
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: controller.filteredNotices.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final notice =
                        controller.filteredNotices[index];
      
                    return CustomCard(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
      
                            // CATEGORY + PIN + TIME
                            Row(
                              children: [
                                Container(
                                  padding:
                                      const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 4),
                                  decoration: BoxDecoration(
                                    color: AppColors.primaryContainer,
                                    borderRadius:
                                        BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    notice.category,
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.secondary,
                                    ),
                                  ),
                                ),
      
                                const SizedBox(width: 8),
      
                                if (notice.isPinned)
                                  Icon(Icons.push_pin,
                                      size: 14,
                                      color: AppColors.error),
      
                                const Spacer(),
      
                                Text(
                                  notice.timeAgo,
                                  style: TextStyle(
                                      fontSize: 12,
                                      color: AppColors
                                          .onSurfaceVariant),
                                ),
                              ],
                            ),
      
                            const SizedBox(height: 12),
      
                            // TITLE
                            Text(
                              notice.title,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
      
                            const SizedBox(height: 8),
      
                            // CONTENT
                            Text(
                              notice.content,
                              style: TextStyle(
                                color: AppColors.onSurfaceVariant,
                                height: 1.5,
                              ),
                            ),
                         const SizedBox(height: 12),
                         
                            Row(
  children: [

    const Icon(Icons.person, size: 14),

    const SizedBox(width: 5),

    Expanded(
      child: Text(
        "Sent by: ${notice.createdByName}",
        style: TextStyle(
          fontSize: 12,
          color: AppColors.onSurfaceVariant,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    const SizedBox(width: 10),
     if (notice.targetType == "class")
  Padding(
    padding: const EdgeInsets.only(top: 8),
    child: Row(
      children: [

        const Icon(
          Icons.class_,
          size: 14,
          color: Colors.blue,
        ),

        const SizedBox(width: 5),

        Text(
          notice.targetClassName ?? "",
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.blue,
          ),
        ),
      ],
    ),
  ),

  ],
),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}