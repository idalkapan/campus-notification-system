import '../../domain/interfaces/logger.dart';
import '../../domain/interfaces/notification_repository.dart';
import '../../domain/models/campus_notification.dart';
import '../../domain/observers/announcement_publisher.dart';
import '../../domain/observers/notification_observer.dart';
import 'notification_manager.dart';

/// Duyuru yayınlama ve gözlemci koordinasyonunu yöneten application manager.
class CampusNotificationManager extends NotificationManager {
  CampusNotificationManager({
    required AnnouncementPublisher publisher,
    required NotificationRepository repository,
    required Logger logger,
  })  : _publisher = publisher,
        _repository = repository,
        _logger = logger;

  final AnnouncementPublisher _publisher;
  final NotificationRepository _repository;
  final Logger _logger;

  @override
  void attach(NotificationObserver observer) {
    super.attach(observer);
    _publisher.attach(observer);
  }

  @override
  void detach(NotificationObserver observer) {
    super.detach(observer);
    _publisher.detach(observer);
  }

  @override
  Future<List<CampusNotification>> getNotifications() => _repository.getAll();

  @override
  Future<void> notifyAdded(CampusNotification notification) async {
    await _repository.save(notification);
  }

  @override
  Future<void> notifyRemoved(String id) async {
    await _repository.delete(id);
    notifyNotificationRemoved(id);
    _logger.info('[Manager] Bildirim kaldırıldı → id=$id');
  }

  @override
  Future<void> notifyUpdated(CampusNotification notification) async {
    await _repository.save(notification);
    notifyNotificationUpdated(notification);
    _logger.info('[Manager] Bildirim güncellendi → id=${notification.id}');
  }

  /// Duyuruyu kaydeder ve yalnızca hedef gözlemcilere yayınlar.
  Future<void> publishAnnouncement(
    CampusNotification announcement, {
    required List<NotificationObserver> targetObservers,
  }) async {
    _logger.info(
      '[Manager] Duyuru yayın akışı → ${targetObservers.length} gözlemci',
    );
    await _repository.save(announcement);
    _publisher.publishTo(announcement, targetObservers);
  }
}
