import '../../domain/announcements/campus_announcement.dart';
import '../../domain/factories/announcement_factory.dart';
import '../../domain/factories/notification_factory.dart';
import '../../domain/interfaces/logger.dart';
import '../../domain/interfaces/notification_repository.dart';
import '../../domain/models/announcement_audience.dart';
import '../../domain/models/announcement_type.dart';
import '../../domain/models/app_user.dart';
import '../../domain/models/campus_notification.dart';
import '../../domain/models/registered_user.dart';
import '../../domain/models/sent_notification_record.dart';
import '../managers/campus_notification_manager.dart';
import '../managers/user_registry.dart';
import 'notification_service.dart';

/// Duyuru yayınlama: AnnouncementFactory + NotificationFactory + Observer.
class NotificationServiceImpl extends NotificationService {
  NotificationServiceImpl({
    required NotificationRepository repository,
    required CampusNotificationManager manager,
    required UserRegistry userRegistry,
    required AnnouncementFactory announcementFactory,
    required NotificationFactory channelFactory,
    required Logger logger,
  })  : _repository = repository,
        _manager = manager,
        _userRegistry = userRegistry,
        _announcementFactory = announcementFactory,
        _channelFactory = channelFactory,
        _logger = logger;

  final NotificationRepository _repository;
  final CampusNotificationManager _manager;
  final UserRegistry _userRegistry;
  final AnnouncementFactory _announcementFactory;
  final NotificationFactory _channelFactory;
  final Logger _logger;

  @override
  Future<void> addNotification(CampusNotification notification) async {
    _logger.info('[Service] Bildirim ekleniyor → "${notification.title}"');
    await _manager.notifyAdded(notification);
  }

  @override
  Future<CampusNotification?> fetchById(String id) => _repository.getById(id);

  @override
  Future<List<CampusNotification>> fetchNotifications() =>
      _repository.getAll();

  @override
  Future<void> markAsRead(String id) async {
    await _repository.markAsRead(id);
    final updated = await _repository.getById(id);
    if (updated != null) await _manager.notifyUpdated(updated);
  }

  Future<void> deleteAnnouncement(String id) async {
    _logger.info('[Service] Duyuru siliniyor → id=$id');
    await _manager.notifyRemoved(id);
  }

  /// Hedef kitleye duyuru yayınlar; yalnızca ilgili observer ve kanallar tetiklenir.
  Future<({
    CampusAnnouncement announcement,
    CampusNotification notification,
    List<SentNotificationRecord> deliveries,
    int studentCount,
    int teacherCount,
  })> publishAnnouncementToUsers({
    required String title,
    required String body,
    required AnnouncementType type,
    required AnnouncementAudience audience,
    required List<String> selectedUserIds,
  }) async {
    final id = 'ann-${DateTime.now().millisecondsSinceEpoch}';
    final createdAt = DateTime.now();

    _logger.info(
      '[Service] Duyuru yayınlama → "$title" (${type.label}, ${audience.label})',
    );

    final announcement = _announcementFactory.createAnnouncement(
      type: type,
      id: id,
      title: title,
      body: body,
      createdAt: createdAt,
    );

    _logger.info(
      '[AnnouncementFactory] ${announcement.runtimeType} oluşturuldu',
    );

    final campusNotification = _announcementFactory
        .toCampusNotification(announcement)
        .copyWith(
          audience: audience,
          targetUserIds: List.of(selectedUserIds),
        );

    final targetUsers = _userRegistry.resolveTargetUsers(
      audience: audience,
      selectedUserIds: selectedUserIds,
    );

    if (targetUsers.isEmpty) {
      throw StateError('Hedef kitlede kayıtlı kullanıcı bulunamadı.');
    }

    final targetObservers = _userRegistry.observersForUsers(targetUsers);

    await _manager.publishAnnouncement(
      campusNotification,
      targetObservers: targetObservers,
    );

    final deliveries = <SentNotificationRecord>[];
    var studentCount = 0;
    var teacherCount = 0;

    for (final registered in targetUsers) {
      if (registered.user.role == UserRole.student) {
        studentCount++;
      } else {
        teacherCount++;
      }

      final delivery = _channelFactory.createNotification(
        channel: registered.channel,
        recipient: registered.recipient,
        subject: title,
        body: body,
      );

      _logger.info(
        '[NotificationFactory] ${delivery.runtimeType} → ${registered.user.fullName}',
      );

      await delivery.send();

      deliveries.add(
        SentNotificationRecord(
          announcementId: id,
          userName: registered.user.fullName,
          userRole: registered.user.role.label,
          channel: registered.channel,
          recipient: registered.recipient,
          announcementTitle: title,
          sentAt: DateTime.now(),
        ),
      );
    }

    _logger.info(
      '[Service] Tamamlandı → $studentCount öğrenci, $teacherCount öğretmen',
    );

    return (
      announcement: announcement,
      notification: campusNotification,
      deliveries: deliveries,
      studentCount: studentCount,
      teacherCount: teacherCount,
    );
  }
}
