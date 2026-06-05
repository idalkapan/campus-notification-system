import '../../interfaces/logger.dart';
import '../../models/notification_channel.dart';
import 'delivery_notification.dart';

/// Factory Pattern: SMS kanalı ile bildirim gönderimi.
class SMSNotification extends DeliveryNotification {
  SMSNotification({
    required super.recipient,
    required super.subject,
    required super.body,
    required Logger logger,
  }) : _logger = logger;

  final Logger _logger;

  @override
  NotificationChannel get channel => NotificationChannel.sms;

  @override
  Future<void> send() async {
    final preview = body.length > 80 ? '${body.substring(0, 80)}...' : body;
    _logger.info('[SMSNotification] → $recipient | $preview');
  }
}
