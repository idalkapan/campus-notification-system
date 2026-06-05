import 'app_user.dart';
import 'notification_channel.dart';

/// Sisteme kayıtlı kullanıcı ve bildirim tercihi.
class RegisteredUser {
  RegisteredUser({
    required this.user,
    this.channel = NotificationChannel.push,
  });

  final AppUser user;
  NotificationChannel channel;

  String get recipient => switch (channel) {
        NotificationChannel.email => user.email,
        NotificationChannel.sms => user.phone,
        NotificationChannel.push => user.deviceToken,
      };
}
