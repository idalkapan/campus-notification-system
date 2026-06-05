import '../models/campus_notification.dart';

/// Observer Pattern: duyuru ve bildirim olaylarını dinleyen gözlemci sözleşmesi.
abstract interface class NotificationObserver {
  /// Bağlı kullanıcının benzersiz kimliği.
  String get observerUserId;

  /// Gözlemci rolü: student veya teacher.
  String get role;

  void onAnnouncementPublished(CampusNotification announcement);

  void onNotificationUpdated(CampusNotification notification);

  void onNotificationRemoved(String id);
}
