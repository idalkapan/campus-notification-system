import '../../domain/models/campus_notification.dart';
import '../../domain/observers/notification_observer.dart';
import '../../domain/observers/notification_subject.dart';

/// Observer abonelikleri ve bildirim olaylarını koordine eden yönetici.
abstract class NotificationManager extends NotificationSubject {
  Future<List<CampusNotification>> getNotifications();

  Future<void> notifyAdded(CampusNotification notification);

  Future<void> notifyUpdated(CampusNotification notification);

  Future<void> notifyRemoved(String id);

  void registerObserver(NotificationObserver observer) => attach(observer);

  void unregisterObserver(NotificationObserver observer) =>
      detach(observer);
}
