import 'package:esc/src/dashboard_core/admin/controller/notice_controller/add_notice_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SendNoticeScreen extends StatelessWidget {
  SendNoticeScreen({super.key});

  final controller = Get.put(AddNoticeController());

  final titleController = TextEditingController();
  final contentController = TextEditingController();

  

  final categories = ['general', 'important','Exam', 'academic', 'event'];
  final targets = ['all', 'class'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("Send Notice"),
        centerTitle: true,
      ),

      body: Obx(() {
        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [

                /// CARD WRAPPER
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      )
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      const Text(
                        "Create Notice",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 16),

                      // TITLE
                      TextField(
                        controller: titleController,
                        decoration: InputDecoration(
                          labelText: "Title",
                          prefixIcon: const Icon(Icons.title),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      // CONTENT
                      TextField(
                        controller: contentController,
                        maxLines: 4,
                        decoration: InputDecoration(
                          labelText: "Content",
                          alignLabelWithHint: true,
                          prefixIcon: const Icon(Icons.message),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      // CATEGORY
                      DropdownButtonFormField<String>(
                        initialValue: controller.category.value,
                        decoration: InputDecoration(
                          labelText: "Category",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        items: categories.map((c) {
                          return DropdownMenuItem(
                                  value: c,
                            child: Text(c.toUpperCase()),
                          );
                        }).toList(),
                        onChanged: (val) =>
                            controller.category.value = val!,
                      ),

                      const SizedBox(height: 12),

                      // TARGET
                      DropdownButtonFormField<String>(
                        initialValue: controller.targetType.value,
                        decoration: InputDecoration(
                          labelText: "Target Audience",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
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

                      const SizedBox(height: 12),

                      // CLASS
                      if (controller.targetType.value == 'class')
                        DropdownButtonFormField<String>(
                          initialValue: controller.selectedClass.value,
                          decoration: InputDecoration(
                            labelText: "Select Class",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          items: controller.classList.map((c) {
                            return DropdownMenuItem(
                              value: c.toLowerCase(),
                              child: Text(c),
                            );
                          }).toList(),
                          onChanged: (val) {
                            controller.selectedClass.value = val;
                          },
                        ),

                      const SizedBox(height: 20),

                      // SEND BUTTON
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton.icon(
                          icon: controller.isLoading.value
                              ? const SizedBox(
                                  height: 18,
                                  width: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Icon(Icons.send),
                          label: Text(
                            controller.isLoading.value
                                ? "Sending..."
                                : "Send Notice",
                            style: const TextStyle(fontSize: 16),
                          ),
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: controller.isLoading.value
                              ? null
                              : () {
                                  controller.sendNotice(
                                    title: titleController.text,
                                    content: contentController.text,
                                  );
                                },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}