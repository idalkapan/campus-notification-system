import '../models/campus_notification.dart';

/// Ham bildirim depolama sözleşmesi (infrastructure uygular).
abstract interface class NotificationStorage {
  Future<List<CampusNotification>> loadAll();

  Future<void> persistAll(List<CampusNotification> notifications);

  Future<void> clear();
}
