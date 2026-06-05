import '../models/campus_notification.dart';

/// Bildirim veri erişim sözleşmesi.
abstract interface class NotificationRepository {
  Future<List<CampusNotification>> getAll();

  Future<CampusNotification?> getById(String id);

  Future<void> save(CampusNotification notification);

  Future<void> markAsRead(String id);

  Future<void> delete(String id);
}
