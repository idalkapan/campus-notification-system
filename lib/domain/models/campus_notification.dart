import 'announcement_audience.dart';
import 'announcement_type.dart';
import 'notification_category.dart';

/// Bildirim domain varlığı (yayınlanan duyuru kaydı).
class CampusNotification {
  const CampusNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.category,
    required this.createdAt,
    this.announcementType,
    this.audience = AnnouncementAudience.all,
    this.targetUserIds = const [],
    this.isRead = false,
  });

  final String id;
  final String title;
  final String body;
  final NotificationCategory category;
  final AnnouncementType? announcementType;
  final AnnouncementAudience audience;
  final List<String> targetUserIds;
  final DateTime createdAt;
  final bool isRead;

  String get typeDisplayLabel =>
      announcementType?.label ?? category.label;

  String get audienceDisplayLabel => audience.label;

  CampusNotification copyWith({
    String? id,
    String? title,
    String? body,
    NotificationCategory? category,
    AnnouncementType? announcementType,
    AnnouncementAudience? audience,
    List<String>? targetUserIds,
    DateTime? createdAt,
    bool? isRead,
  }) {
    return CampusNotification(
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
      category: category ?? this.category,
      announcementType: announcementType ?? this.announcementType,
      audience: audience ?? this.audience,
      targetUserIds: targetUserIds ?? this.targetUserIds,
      createdAt: createdAt ?? this.createdAt,
      isRead: isRead ?? this.isRead,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CampusNotification &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
