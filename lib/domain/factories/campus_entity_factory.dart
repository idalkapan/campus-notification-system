import '../models/campus_notification.dart';
import '../models/notification_category.dart';
import '../notifications/notification.dart';

/// Kampüs bildirim varlıkları için factory sözleşmesi (kategori tabanlı).
abstract interface class CampusEntityFactory {
  Notification createNotification({
    required String id,
    required String title,
    required String body,
    required NotificationCategory category,
    required DateTime createdAt,
    bool isRead = false,
  });

  CampusNotification createCampusNotification({
    required String id,
    required String title,
    required String body,
    required NotificationCategory category,
    required DateTime createdAt,
    bool isRead = false,
  });
}
