import '../../domain/factories/announcement_factory.dart';
import '../../domain/factories/campus_announcement_factory.dart';
import '../../domain/factories/channel_notification_factory.dart';
import '../../domain/factories/notification_factory.dart';
import '../../domain/observers/announcement_publisher.dart';
import '../../infrastructure/logging/logger_service.dart';
import '../../infrastructure/repositories/notification_repository_impl.dart';
import '../../infrastructure/storage/in_memory_notification_storage.dart';
import '../managers/campus_notification_manager.dart';
import '../managers/user_registry.dart';
import '../services/notification_service_impl.dart';

/// Uygulama DI konteyneri.
class NotificationSystemBootstrap {
  NotificationSystemBootstrap._();

  static late final NotificationServiceImpl service;
  static late final CampusNotificationManager manager;
  static late final UserRegistry userRegistry;
  static late final AnnouncementFactory announcementFactory;
  static late final NotificationFactory channelFactory;
  static bool _initialized = false;

  static bool get isInitialized => _initialized;

  static Future<void> initialize() async {
    if (_initialized) return;

    final logger = LoggerService.instance;
    logger.info('Kampüs Bildirim Sistemi başlatıldı (Singleton Logger aktif)');

    final storage = InMemoryNotificationStorage(seed: const [], logger: logger);
    final repository = NotificationRepositoryImpl(
      storage: storage,
      logger: logger,
    );

    final publisher = AnnouncementPublisher(logger: logger);
    announcementFactory = const CampusAnnouncementFactory();
    channelFactory = ChannelNotificationFactory(logger: logger);

    manager = CampusNotificationManager(
      publisher: publisher,
      repository: repository,
      logger: logger,
    );

    userRegistry = UserRegistry(manager: manager, logger: logger);

    service = NotificationServiceImpl(
      repository: repository,
      manager: manager,
      userRegistry: userRegistry,
      announcementFactory: announcementFactory,
      channelFactory: channelFactory,
      logger: logger,
    );

    _initialized = true;
  }
}
