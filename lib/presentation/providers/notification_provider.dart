import 'package:flutter/foundation.dart';

import '../../domain/models/campus_notification.dart';

/// Bildirim listesi UI durumunu yöneten provider soyut tabanı.
abstract class NotificationProvider extends ChangeNotifier {
  List<CampusNotification> get notifications;

  bool get isLoading;

  String? get errorMessage;

  Future<void> loadNotifications();

  Future<void> refresh();

  void markAsReadLocally(String id);
}
