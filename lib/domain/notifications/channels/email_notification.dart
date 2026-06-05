import '../../interfaces/logger.dart';
import '../../models/notification_channel.dart';
import 'delivery_notification.dart';

/// Factory Pattern: e-posta kanalı ile bildirim gönderimi.
class EmailNotification extends DeliveryNotification {
  EmailNotification({
    required super.recipient,
    required super.subject,
    required super.body,
    required Logger logger,
  }) : _logger = logger;

  final Logger _logger;

  @override
  NotificationChannel get channel => NotificationChannel.email;

  @override
  Future<void> send() async {
    _logger.info(
      '[EmailNotification] → $recipient | Konu: $subject | $body',
    );
  }
}
