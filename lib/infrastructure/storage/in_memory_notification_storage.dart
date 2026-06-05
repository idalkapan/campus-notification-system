import '../../domain/interfaces/logger.dart';
import '../../domain/interfaces/notification_storage.dart';
import '../../domain/models/campus_notification.dart';
import '../../domain/models/notification_category.dart';

/// Bellek içi bildirim depolama (geliştirme / test için).
class InMemoryNotificationStorage implements NotificationStorage {
  InMemoryNotificationStorage({
    List<CampusNotification>? seed,
    Logger? logger,
  })  : _notifications = List.of(seed ?? _defaultSeed),
        _logger = logger;

  final List<CampusNotification> _notifications;
  final Logger? _logger;

  static List<CampusNotification> get _defaultSeed {
    final now = DateTime.now();
    return [
      CampusNotification(
        id: '1',
        title: 'Sınav Takvimi Güncellendi',
        body: 'Final sınav tarihleri öğrenci bilgi sisteminde yayınlandı.',
        category: NotificationCategory.academic,
        createdAt: now.subtract(const Duration(hours: 5)),
      ),
      CampusNotification(
        id: '2',
        title: 'Kütüphane Çalışma Saatleri',
        body: 'Hafta sonu kütüphane 09:00 - 18:00 arası açık olacaktır.',
        category: NotificationCategory.announcement,
        createdAt: now.subtract(const Duration(hours: 10)),
        isRead: true,
      ),
    ];
  }

  @override
  Future<void> clear() async {
    _logger?.debug('[Storage] Depo temizlendi');
    _notifications.clear();
  }

  @override
  Future<List<CampusNotification>> loadAll() async {
    _logger?.debug('[Storage] ${_notifications.length} bildirim yüklendi');
    return List.unmodifiable(_notifications);
  }

  @override
  Future<void> persistAll(List<CampusNotification> notifications) async {
    _logger?.debug('[Storage] ${notifications.length} bildirim kaydedildi');
    _notifications
      ..clear()
      ..addAll(notifications);
  }
}
