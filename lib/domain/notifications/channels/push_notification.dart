import '../../interfaces/logger.dart';
import '../../models/notification_channel.dart';
import 'delivery_notification.dart';

/// Factory Pattern: push bildirim kanalı ile gönderim.
class PushNotification extends DeliveryNotification {
  PushNotification({
    required super.recipient,
    required super.subject,
    required super.body,
    required Logger logger,
  }) : _logger = logger;

  final Logger _logger;

  @override
  NotificationChannel get channel => NotificationChannel.push;

  @override
  Future<void> send() async {
    _logger.info(
      '[PushNotification] → cihaz:$recipient | Başlık: $subject',
    );
  }
}
