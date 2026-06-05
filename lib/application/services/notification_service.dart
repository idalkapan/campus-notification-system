import '../../domain/models/campus_notification.dart';

/// Bildirim use case'lerini tanımlayan uygulama servisi soyut tabanı.
abstract class NotificationService {
  Future<List<CampusNotification>> fetchNotifications();

  Future<CampusNotification?> fetchById(String id);

  Future<void> markAsRead(String id);

  Future<void> addNotification(CampusNotification notification);
}
