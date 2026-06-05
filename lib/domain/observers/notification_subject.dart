import '../models/campus_notification.dart';
import 'notification_observer.dart';

/// Observer Pattern: gözlemci aboneliklerini yöneten subject soyut tabanı.
abstract class NotificationSubject {
  final List<NotificationObserver> _observers = [];

  void attach(NotificationObserver observer) {
    if (!_observers.contains(observer)) {
      _observers.add(observer);
    }
  }

  void detach(NotificationObserver observer) {
    _observers.remove(observer);
  }

  void clearObservers() => _observers.clear();

  List<NotificationObserver> get observers =>
      List.unmodifiable(_observers);

  /// Tüm gözlemcilere duyuru yayınlar.
  void notifyAnnouncementPublished(CampusNotification announcement) {
    for (final observer in _observers) {
      observer.onAnnouncementPublished(announcement);
    }
  }

  /// Tüm gözlemcilere güncelleme bildirir.
  void notifyNotificationUpdated(CampusNotification notification) {
    for (final observer in _observers) {
      observer.onNotificationUpdated(notification);
    }
  }

  /// Tüm gözlemcilere silme bildirir.
  void notifyNotificationRemoved(String id) {
    for (final observer in _observers) {
      observer.onNotificationRemoved(id);
    }
  }
}
