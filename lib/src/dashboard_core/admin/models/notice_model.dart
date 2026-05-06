import 'package:cloud_firestore/cloud_firestore.dart';

class NoticeModel {
  final String? id;
  final String title;
  final String content;
  final String category;
  final String targetType;
  final String? targetClassId;
  final bool isPinned;
  final String? createdBy;
  final String? createdByName;
  final DateTime? createdAt;

  NoticeModel({
    this.id,
    required this.title,
    required this.content,
    this.category = 'general',
    this.targetType = 'all',
    this.targetClassId,
    this.isPinned = false,
    this.createdBy,
    this.createdByName,
    this.createdAt,
  });

  factory NoticeModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};

    return NoticeModel(
      id: doc.id,
      title: data['title'] ?? '',
      content: data['content'] ?? '',
      category: data['category'] ?? 'general',
      targetType: data['target_type'] ?? 'all',
      targetClassId: data['target_class_id'],
      isPinned: data['is_pinned'] ?? false,
      createdBy: data['created_by'],
      createdByName: data['created_by_name'],
      createdAt: data['created_at'] is Timestamp
          ? (data['created_at'] as Timestamp).toDate()
          : null,
    );
  }

  // FIXED SENDER NAME (THIS FIXES YOUR ISSUE)
  String get teacherName =>
      (createdByName != null && createdByName!.isNotEmpty)
          ? createdByName!
          : "Admin";

  String? get targetClass => targetClassId;

  String get categoryLabel =>
      category.isNotEmpty
          ? category[0].toUpperCase() + category.substring(1)
          : "General";

  String get timeAgo {
    if (createdAt == null) return '';

    final diff = DateTime.now().difference(createdAt!);

    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';

    return '${createdAt!.day}/${createdAt!.month}/${createdAt!.year}';
  }
}