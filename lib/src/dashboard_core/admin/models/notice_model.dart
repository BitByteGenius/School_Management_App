import 'package:cloud_firestore/cloud_firestore.dart';

class NoticeModel {
  final String title;
  final String content;
  final String category;

  final String targetType;

  final String? targetClassId;
  final String? targetClassName;

  final Timestamp? createdAt;

  final String? createdByName;

  final bool isPinned;

  NoticeModel({
    required this.title,
    required this.content,
    required this.category,
    required this.targetType,
    this.targetClassId,
    this.targetClassName,
    this.createdAt,
    this.createdByName,
    required this.isPinned,
  });

  factory NoticeModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    return NoticeModel(
      title: data['title'] ?? '',
      content: data['content'] ?? '',
      category: data['category'] ?? '',

      targetType: data['targetType'] ?? 'all',

      targetClassId: data['targetClassId'],
      targetClassName: data['targetClassName'],

      createdAt: data['createdAt'],

      createdByName: data['createdByName'],

      isPinned: data['isPinned'] ?? false,
    );
  }

  /// ================= TIME AGO =================
  String get timeAgo {
    if (createdAt == null) return "";

    final date = createdAt!.toDate();

    final diff = DateTime.now().difference(date);

    if (diff.inSeconds < 60) {
      return "${diff.inSeconds}s ago";
    } else if (diff.inMinutes < 60) {
      return "${diff.inMinutes}m ago";
    } else if (diff.inHours < 24) {
      return "${diff.inHours}h ago";
    } else {
      return "${diff.inDays}d ago";
    }
  }
}