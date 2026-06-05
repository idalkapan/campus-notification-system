import '../interfaces/logger.dart';
import '../models/notification_channel.dart';
import '../notifications/channels/delivery_notification.dart';
import '../notifications/channels/email_notification.dart';
import '../notifications/channels/push_notification.dart';
import '../notifications/channels/sms_notification.dart';
import 'notification_factory.dart';

/// Factory Pattern: kanal tipine göre uygun DeliveryNotification üretir.
class ChannelNotificationFactory implements NotificationFactory {
  ChannelNotificationFactory({required Logger logger}) : _logger = logger;

  final Logger _logger;

  @override
  DeliveryNotification createNotification({
    required NotificationChannel channel,
    required String recipient,
    required String subject,
    required String body,
  }) {
    _logger.debug(
      '[ChannelNotificationFactory] ${channel.label} bildirimi oluşturuluyor → $recipient',
    );

    return switch (channel) {
      NotificationChannel.email => EmailNotification(
          recipient: recipient,
          subject: subject,
          body: body,
          logger: _logger,
        ),
      NotificationChannel.sms => SMSNotification(
          recipient: recipient,
          subject: subject,
          body: body,
          logger: _logger,
        ),
      NotificationChannel.push => PushNotification(
          recipient: recipient,
          subject: subject,
          body: body,
          logger: _logger,
        ),
    };
  }
}
