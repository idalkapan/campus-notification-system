import '../models/notification_category.dart';
import 'notification.dart';

/// Genel duyuru bildirimleri.
class AnnouncementNotification extends Notification {
  const AnnouncementNotification({
    required super.id,
    required super.title,
    required super.body,
    required super.createdAt,
    super.isRead,
    this.priority = AnnouncementPriority.normal,
  });

  final AnnouncementPriority priority;

  @override
  NotificationCategory get category => NotificationCategory.announcement;

  @override
  AnnouncementNotification markAsRead() {
    return AnnouncementNotification(
      id: id,
      title: title,
      body: body,
      createdAt: createdAt,
      isRead: true,
      priority: priority,
    );
  }
}

enum AnnouncementPriority { low, normal, high }
