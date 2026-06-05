import '../models/campus_notification.dart';
import '../models/notification_category.dart';
import '../notifications/academic_notification.dart';
import '../notifications/announcement_notification.dart';
import '../notifications/event_notification.dart';
import '../notifications/notification.dart';
import 'campus_entity_factory.dart';

/// Kategoriye göre kampüs bildirim varlığı üreten factory.
class CampusNotificationFactory implements CampusEntityFactory {
  const CampusNotificationFactory();

  @override
  Notification createNotification({
    required String id,
    required String title,
    required String body,
    required NotificationCategory category,
    required DateTime createdAt,
    bool isRead = false,
  }) {
    return switch (category) {
      NotificationCategory.academic => AcademicNotification(
          id: id,
          title: title,
          body: body,
          createdAt: createdAt,
          isRead: isRead,
        ),
      NotificationCategory.event => EventNotification(
          id: id,
          title: title,
          body: body,
          createdAt: createdAt,
          isRead: isRead,
        ),
      NotificationCategory.announcement ||
      NotificationCategory.emergency =>
        AnnouncementNotification(
          id: id,
          title: title,
          body: body,
          createdAt: createdAt,
          isRead: isRead,
          priority: category == NotificationCategory.emergency
              ? AnnouncementPriority.high
              : AnnouncementPriority.normal,
        ),
    };
  }

  @override
  CampusNotification createCampusNotification({
    required String id,
    required String title,
    required String body,
    required NotificationCategory category,
    required DateTime createdAt,
    bool isRead = false,
  }) {
    return CampusNotification(
      id: id,
      title: title,
      body: body,
      category: category,
      createdAt: createdAt,
      isRead: isRead,
    );
  }
}
