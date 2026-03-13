/// نوع الإشعار
enum NotificationType {
  newBid, // عرض جديد على مشروعك
  bidAccepted, // تم قبول عرضك
  bidRejected, // تم رفض عرضك
  projectUpdate, // تحديث على المشروع
  system, // إشعار نظام
}

/// Helper: parse date flexibly
DateTime? _parseNotifDate(dynamic value) {
  if (value == null) return null;
  if (value is DateTime) return value;
  if (value is String) return DateTime.tryParse(value);
  try {
    return (value as dynamic).toDate();
  } catch (_) {
    return null;
  }
}

/// نموذج الإشعارات
class AppNotification {
  final String id;
  final String userId;
  final NotificationType type;
  final String title;
  final String body;
  final String? projectId;
  final String? bidId;
  final bool isRead;
  final DateTime createdAt;

  AppNotification({
    required this.id,
    required this.userId,
    required this.type,
    required this.title,
    required this.body,
    this.projectId,
    this.bidId,
    this.isRead = false,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'type': type.name,
      'title': title,
      'body': body,
      'projectId': projectId,
      'bidId': bidId,
      'isRead': isRead,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory AppNotification.fromMap(String id, Map<String, dynamic> map) {
    return AppNotification(
      id: id,
      userId: map['userId'] ?? '',
      type: NotificationType.values.firstWhere(
        (e) => e.name == map['type'],
        orElse: () => NotificationType.system,
      ),
      title: map['title'] ?? '',
      body: map['body'] ?? '',
      projectId: map['projectId'],
      bidId: map['bidId'],
      isRead: map['isRead'] ?? false,
      createdAt: _parseNotifDate(map['createdAt']) ?? DateTime.now(),
    );
  }

  AppNotification copyWith({bool? isRead}) {
    return AppNotification(
      id: id,
      userId: userId,
      type: type,
      title: title,
      body: body,
      projectId: projectId,
      bidId: bidId,
      isRead: isRead ?? this.isRead,
      createdAt: createdAt,
    );
  }
}
