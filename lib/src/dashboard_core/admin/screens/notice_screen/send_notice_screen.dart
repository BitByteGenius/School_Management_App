import 'package:esc/src/dashboard_core/admin/controller/notice_controller/add_notice_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SendNoticeScreen extends StatelessWidget {
  SendNoticeScreen({super.key});

  final controller = Get.put(AddNoticeController());

  final titleController = TextEditingController();
  final contentController = TextEditingController();

  final categories = ['general', 'important', 'academic', 'event'];
  final targets = ['all','class'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(title: const Text("Send Notice")),

      body: Obx(() {
        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
          
                // TITLE
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(labelText: "Title"),
                ),
          
                const SizedBox(height: 10),
          
                // CONTENT
                TextField(
                  controller: contentController,
                  maxLines: 4,
                  decoration: const InputDecoration(labelText: "Content"),
                ),
          
                const SizedBox(height: 10),
          
                // CATEGORY DROPDOWN
                DropdownButton<String>(
                  value: controller.category.value,
                  isExpanded: true,
                  items: categories.map((c) {
                    return DropdownMenuItem(
                      value: c,
                      child: Text(c.toUpperCase()),
                    );
                  }).toList(),
                  onChanged: (val) => controller.category.value = val!,
                ),
          
                const SizedBox(height: 10),
          
                // TARGET DROPDOWN
                DropdownButton<String>(
                  value: controller.targetType.value,
                  isExpanded: true,
                  items: targets.map((t) {
                    return DropdownMenuItem(
                      value: t,
                      child: Text(t.toUpperCase()),
                    );
                  }).toList(),
                  onChanged: (val) {
                    controller.targetType.value = val!;
                  },
                ),
          
                const SizedBox(height: 10),
          
                // CLASS (ONLY IF CLASS SELECTED)
                if (controller.targetType.value == 'class')
                  DropdownButton<String>(
                    value: controller.selectedClass.value,
                    hint: const Text("Select Class"),
                    isExpanded: true,
                    items: controller.classList.map((c) {
                    return DropdownMenuItem(
                      value: c.toLowerCase(), 
                     //value: c,
                      child: Text(c),
                      );
                     }).toList(),
                     onChanged: (val) {
                      controller.selectedClass.value = null;
                     },
                    ),
          
                const SizedBox(height: 20),
          
                // SEND BUTTON
                Obx(() {
                  return ElevatedButton(
                    onPressed: controller.isLoading.value
                        ? null
                        : () {
                            controller.sendNotice(
                              title: titleController.text,
                              content: contentController.text,
                            );
                          },
                    child: controller.isLoading.value
                        ? const CircularProgressIndicator()
                        : const Text("Send Notice"),
                  );
                }),
              ],
            ),
          ),
        );
      }),
    );
  }
}