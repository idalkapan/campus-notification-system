import 'package:flutter/foundation.dart';

import '../../application/bootstrap/notification_system_bootstrap.dart';
import '../../domain/models/announcement_audience.dart';
import '../../domain/models/announcement_type.dart';
import '../../domain/models/app_user.dart';
import '../../domain/models/campus_notification.dart';
import '../../domain/models/notification_channel.dart';
import '../../domain/models/registered_user.dart';
import '../../domain/models/sent_notification_record.dart';
import '../../infrastructure/logging/logger_service.dart';

/// Ana uygulama durumu.
class CampusAppProvider extends ChangeNotifier {
  final List<SentNotificationRecord> _sentNotifications = [];
  List<CampusNotification> _published = [];
  bool _isPublishing = false;
  String? _errorMessage;
  String? _successMessage;

  String newUserName = '';
  UserRole newUserRole = UserRole.student;
  NotificationChannel newUserChannel = NotificationChannel.push;

  String announcementTitle = '';
  String announcementBody = '';
  AnnouncementType announcementType = AnnouncementType.exam;
  AnnouncementAudience announcementAudience = AnnouncementAudience.all;
  final Set<String> selectedTargetUserIds = {};

  String userSearchQuery = '';
  UserRole? userRoleFilter;

  String announcementSearchQuery = '';
  AnnouncementType? announcementTypeFilter;

  String notificationSearchQuery = '';

  List<RegisteredUser> get users =>
      NotificationSystemBootstrap.userRegistry.users;

  List<RegisteredUser> get filteredUsers {
    return users.where((registered) {
      if (userRoleFilter != null && registered.user.role != userRoleFilter) {
        return false;
      }
      if (userSearchQuery.trim().isEmpty) return true;
      final q = userSearchQuery.trim().toLowerCase();
      return registered.user.fullName.toLowerCase().contains(q) ||
          registered.user.id.toLowerCase().contains(q);
    }).toList();
  }

  List<CampusNotification> get publishedAnnouncements =>
      List.unmodifiable(_published);

  List<CampusNotification> get filteredAnnouncements {
    return publishedAnnouncements.where((n) {
      if (announcementTypeFilter != null &&
          n.announcementType != announcementTypeFilter) {
        return false;
      }
      if (announcementSearchQuery.trim().isEmpty) return true;
      final q = announcementSearchQuery.trim().toLowerCase();
      return n.title.toLowerCase().contains(q) ||
          n.body.toLowerCase().contains(q);
    }).toList();
  }

  List<SentNotificationRecord> get sentNotifications =>
      List.unmodifiable(_sentNotifications);

  List<SentNotificationRecord> get filteredSentNotifications {
    if (notificationSearchQuery.trim().isEmpty) return sentNotifications;
    final q = notificationSearchQuery.trim().toLowerCase();
    return sentNotifications
        .where(
          (r) =>
              r.userName.toLowerCase().contains(q) ||
              r.announcementTitle.toLowerCase().contains(q) ||
              r.channel.label.toLowerCase().contains(q),
        )
        .toList();
  }

  int get totalUsers => users.length;

  int get totalAnnouncements => publishedAnnouncements.length;

  int get totalSentNotifications => sentNotifications.length;

  bool get isPublishing => _isPublishing;

  String? get errorMessage => _errorMessage;

  String? get successMessage => _successMessage;

  int notificationCountFor(String announcementId) {
    return _sentNotifications
        .where((r) => r.announcementId == announcementId)
        .length;
  }

  void clearMessages() {
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();
  }

  Future<void> loadPublishedAnnouncements() async {
    try {
      final items =
          await NotificationSystemBootstrap.service.fetchNotifications();
      _published = List.of(items)
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    } catch (e) {
      _errorMessage = 'Duyurular yüklenemedi: $e';
      LoggerService.instance.error('[Provider] Yükleme hatası', error: e);
    }
    notifyListeners();
  }

  void addUser() {
    clearMessages();
    final name = newUserName.trim();
    if (name.isEmpty) {
      _errorMessage = 'Kullanıcı adı boş olamaz.';
      notifyListeners();
      return;
    }

    final user = AppUser.fromForm(fullName: name, role: newUserRole);
    NotificationSystemBootstrap.userRegistry.addUser(
      RegisteredUser(user: user, channel: newUserChannel),
    );

    newUserName = '';
    _successMessage =
        '$name (${newUserRole.label}, ${newUserChannel.label}) eklendi.';
    LoggerService.instance.info('[UI] Kullanıcı eklendi → $name');
    notifyListeners();
  }

  void updateUserChannel(String userId, NotificationChannel channel) {
    clearMessages();
    NotificationSystemBootstrap.userRegistry.updateChannel(userId, channel);
    _successMessage = 'Bildirim tercihi güncellendi: ${channel.label}';
    notifyListeners();
  }

  void toggleTargetUser(String userId, bool selected) {
    if (selected) {
      selectedTargetUserIds.add(userId);
    } else {
      selectedTargetUserIds.remove(userId);
    }
    notifyListeners();
  }

  List<RegisteredUser> resolvePreviewTargets() {
    return NotificationSystemBootstrap.userRegistry.resolveTargetUsers(
      audience: announcementAudience,
      selectedUserIds: selectedTargetUserIds.toList(),
    );
  }

  Future<void> publishAnnouncement() async {
    if (_isPublishing) return;

    clearMessages();
    final title = announcementTitle.trim();
    final body = announcementBody.trim();

    if (title.isEmpty || body.isEmpty) {
      _errorMessage = 'Duyuru başlığı ve açıklaması zorunludur.';
      notifyListeners();
      return;
    }

    if (users.isEmpty) {
      _errorMessage = 'Yayınlamak için en az bir kayıtlı kullanıcı gerekir.';
      notifyListeners();
      return;
    }

    if (announcementAudience == AnnouncementAudience.selected &&
        selectedTargetUserIds.isEmpty) {
      _errorMessage = 'En az bir kullanıcı seçmelisiniz.';
      notifyListeners();
      return;
    }

    _isPublishing = true;
    notifyListeners();

    try {
      LoggerService.instance.info('[UI] Duyuruyu Yayınla tetiklendi');

      final result =
          await NotificationSystemBootstrap.service.publishAnnouncementToUsers(
        title: title,
        body: body,
        type: announcementType,
        audience: announcementAudience,
        selectedUserIds: selectedTargetUserIds.toList(),
      );

      _sentNotifications.insertAll(0, result.deliveries);
      await loadPublishedAnnouncements();

      announcementTitle = '';
      announcementBody = '';
      selectedTargetUserIds.clear();

      _successMessage = _buildPublishSummary(
        result.studentCount,
        result.teacherCount,
        title,
      );
    } catch (e) {
      _errorMessage = 'Yayınlama hatası: $e';
      LoggerService.instance.error('[Provider] Yayın hatası', error: e);
    } finally {
      _isPublishing = false;
      notifyListeners();
    }
  }

  Future<void> deleteAnnouncement(String id, String title) async {
    clearMessages();
    try {
      await NotificationSystemBootstrap.service.deleteAnnouncement(id);
      _sentNotifications.removeWhere((r) => r.announcementId == id);
      await loadPublishedAnnouncements();
      _successMessage = '"$title" duyurusu silindi.';
      LoggerService.instance.info('[UI] Duyuru silindi → $id');
    } catch (e) {
      _errorMessage = 'Silme hatası: $e';
      LoggerService.instance.error('[Provider] Silme hatası', error: e);
    }
    notifyListeners();
  }

  String _buildPublishSummary(int students, int teachers, String title) {
    final parts = <String>[];
    if (students > 0) {
      parts.add('$students öğrenciye');
    }
    if (teachers > 0) {
      parts.add('$teachers öğretmene');
    }
    if (parts.isEmpty) {
      return '"$title" yayınlandı.';
    }
    return '"$title" duyurusu ${parts.join(' ve ')} gönderildi.';
  }
}
