import 'package:esc/src/dashboard_core/constants/app_colors.dart';
import 'package:esc/src/dashboard_core/student/controller/notice_controller.dart';
import 'package:esc/src/dashboard_core/common_widgets/custom_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NoticeScreen extends StatelessWidget {
   NoticeScreen({super.key});

   final controller = Get.put(NoticeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notice'),
        backgroundColor: AppColors.surfaceContainerLowest,
      ),

      body:   Obx(() {
       if (controller.isLoading.value) {
      return const Center(child: CircularProgressIndicator());
      }

  return ListView.builder(
    padding: const EdgeInsets.all(24),
    itemCount: controller.noticeList.length,
    itemBuilder: (context, index) {
      final notice = controller.noticeList[index];

      return CustomCard(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // CATEGORY
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.primaryContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      notice.categoryLabel,
                      style: TextStyle(
                        color: AppColors.secondary,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  // PIN
                  if (notice.isPinned)
                    Icon(Icons.push_pin,
                        color: AppColors.error, size: 16),

                  // TIME
                  Text(
                    notice.timeAgo,
                    style: TextStyle(
                      color: AppColors.onSurfaceVariant,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // TITLE
              Text(
                notice.title,
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              // CONTENT
              Text(
                notice.content,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.onSurfaceVariant,
                      height: 1.5,
                    ),
              ),
            ],
          ),
        ),
      );
    },
  );
}),
    );
  }
}