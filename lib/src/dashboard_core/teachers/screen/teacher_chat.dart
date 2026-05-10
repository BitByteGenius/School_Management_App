import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:esc/src/dashboard_core/common_widgets/dashboard_back_wrapper.dart';
import 'package:esc/src/dashboard_core/teachers/controller/teacher_chat_controller.dart';
import 'package:esc/src/features/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TeacherChatScreen extends StatelessWidget {
  final String teacherId;

  TeacherChatScreen({
    super.key,
    required this.teacherId,
  });

  final controller = Get.put(TeacherChatController());
  final TextEditingController msgCtrl = TextEditingController();

  final String roomId = "staff_chat";
   final authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return DashboardBackWrapper(
      child: Scaffold(
        appBar: AppBar(title: Center(child: const Text("Teacher Chat",style: TextStyle(fontWeight: FontWeight.bold),))),
      
        body: Column(
          children: [
      
            /// ================= MESSAGES =================
            Expanded(
              child: StreamBuilder(
                stream: controller.getMessages(),
      
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }
      
                  final docs = snapshot.data!.docs;
      
                  return ListView.builder(
                    reverse: true,
                    itemCount: docs.length,
      
                    itemBuilder: (context, index) {
                      final msg = docs[index];
      
                      final isMe = msg["senderId"] == teacherId;
      
                      final time = msg["time"] != null
                          ? (msg["time"] as Timestamp)
                              .toDate()
                              .toLocal()
                              .toString()
                              .substring(11, 16)
                          : "";
      
                      return Align(
                        alignment: isMe
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
      
                        child: Container(
                          margin: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
      
                          padding: const EdgeInsets.all(12),
      
                          decoration: BoxDecoration(
                            color: isMe ? Colors.blue : Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(12),
                          ),
      
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
      
                              /// NAME (NOW FROM FIRESTORE)
                              Text(
                                msg["senderName"] ?? "Teacher",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: isMe ? Colors.white : Colors.black,
                                ),
                              ),
      
                              const SizedBox(height: 5),
      
                              /// MESSAGE
                              Text(
                                msg["text"] ?? "",
                                style: TextStyle(
                                  color: isMe ? Colors.white : Colors.black,
                                ),
                              ),
      
                              const SizedBox(height: 5),
      
                              /// TIME
                              Text(
                                time,
                                style: TextStyle(
                                  fontSize: 10,
                                  color: isMe
                                      ? Colors.white70
                                      : Colors.black54,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
      
            /// ================= INPUT =================
            Container(
              padding: const EdgeInsets.all(10),
              child: Row(
                children: [
      
                  Expanded(
                    child: TextField(
                      controller: msgCtrl,
                      decoration: const InputDecoration(
                        hintText: "Message teachers...",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
      
                  const SizedBox(width: 10),
      
                  IconButton(
                    icon: const Icon(Icons.send, color: Colors.blue),
      
                    onPressed: () {
                      if (msgCtrl.text.trim().isEmpty) return;
      
                      controller.sendMessage(
                        teacherId: teacherId,
                        text: msgCtrl.text,
                      );
      
                      msgCtrl.clear();
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}