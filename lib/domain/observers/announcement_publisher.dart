import '../interfaces/logger.dart';
import '../models/campus_notification.dart';
import 'notification_observer.dart';
import 'notification_subject.dart';

/// Observer Pattern: duyuruyu yalnızca hedef gözlemcilere yayınlar.
class AnnouncementPublisher extends NotificationSubject {
  AnnouncementPublisher({required Logger logger}) : _logger = logger;

  final Logger _logger;

  /// Hedef gözlemcilere duyuru iletir.
  void publishTo(
    CampusNotification announcement,
    Iterable<NotificationObserver> targets,
  ) {
    final targetList = targets.toList();

    _logger.info(
      '[AnnouncementPublisher] Duyuru yayınlanıyor → '
      '"${announcement.title}" (hedef: ${targetList.length} gözlemci)',
    );

    for (final observer in targetList) {
      observer.onAnnouncementPublished(announcement);
    }

    _logger.info(
      '[AnnouncementPublisher] ${targetList.length} gözlemciye iletildi.',
    );
  }
}
