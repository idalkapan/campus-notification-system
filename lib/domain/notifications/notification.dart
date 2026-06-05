import '../models/notification_category.dart';

/// Tüm bildirim türleri için ortak soyut taban.
abstract class Notification {
  const Notification({
    required this.id,
    required this.title,
    required this.body,
    required this.createdAt,
    this.isRead = false,
  });

  final String id;
  final String title;
  final String body;
  final DateTime createdAt;
  final bool isRead;

  /// Bildirimin domain kategorisi.
  NotificationCategory get category;

  /// Kullanıcıya gösterilecek özet metin.
  String get summary => body;

  /// Okundu olarak işaretlenmiş kopya.
  Notification markAsRead();
}
