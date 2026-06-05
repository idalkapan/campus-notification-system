import '../../domain/interfaces/logger.dart';
import '../../domain/interfaces/notification_repository.dart';
import '../../domain/interfaces/notification_storage.dart';
import '../../domain/models/campus_notification.dart';

/// Bildirim repository somut uygulaması (depolama + loglama).
class NotificationRepositoryImpl implements NotificationRepository {
  NotificationRepositoryImpl({
    required NotificationStorage storage,
    required Logger logger,
  })  : _storage = storage,
        _logger = logger;

  final NotificationStorage _storage;
  final Logger _logger;

  Future<List<CampusNotification>> _mutableCopy() async =>
      List.of(await _storage.loadAll());

  @override
  Future<void> delete(String id) async {
    _logger.info('[Repository] Bildirim siliniyor → id=$id');
    final items = await _mutableCopy();
    items.removeWhere((n) => n.id == id);
    await _storage.persistAll(items);
  }

  @override
  Future<List<CampusNotification>> getAll() async {
    _logger.debug('[Repository] Tüm bildirimler yükleniyor');
    return _storage.loadAll();
  }

  @override
  Future<CampusNotification?> getById(String id) async {
    final items = await _storage.loadAll();
    try {
      return items.firstWhere((n) => n.id == id);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> markAsRead(String id) async {
    _logger.info('[Repository] Okundu işaretleniyor → id=$id');
    final items = await _mutableCopy();
    final index = items.indexWhere((n) => n.id == id);
    if (index == -1) return;
    items[index] = items[index].copyWith(isRead: true);
    await _storage.persistAll(items);
  }

  @override
  Future<void> save(CampusNotification notification) async {
    _logger.info(
      '[Repository] Bildirim kaydediliyor → "${notification.title}"',
    );
    final items = await _mutableCopy();
    final index = items.indexWhere((n) => n.id == notification.id);
    if (index >= 0) {
      items[index] = notification;
    } else {
      items.add(notification);
    }
    await _storage.persistAll(items);
  }
}
