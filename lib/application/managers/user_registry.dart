import '../../domain/interfaces/logger.dart';
import '../../domain/models/announcement_audience.dart';
import '../../domain/models/app_user.dart';
import '../../domain/models/notification_channel.dart';
import '../../domain/models/registered_user.dart';
import '../../domain/observers/notification_observer.dart';
import '../../domain/observers/student_observer.dart';
import '../../domain/observers/teacher_observer.dart';
import 'campus_notification_manager.dart';

/// Kayıtlı kullanıcıları ve gözlemci aboneliklerini yönetir.
class UserRegistry {
  UserRegistry({
    required CampusNotificationManager manager,
    required Logger logger,
  })  : _manager = manager,
        _logger = logger;

  final CampusNotificationManager _manager;
  final Logger _logger;
  final List<RegisteredUser> _users = [];
  final Map<String, NotificationObserver> _observersByUserId = {};

  List<RegisteredUser> get users => List.unmodifiable(_users);

  void addUser(RegisteredUser registered) {
    _users.add(registered);
    _attachObserver(registered);
    _logger.info(
      '[UserRegistry] Kullanıcı eklendi → ${registered.user.fullName} '
      '(${registered.user.role.label}), kanal: ${registered.channel.label}',
    );
  }

  void updateChannel(String userId, NotificationChannel channel) {
    final user = _users.firstWhere((u) => u.user.id == userId);
    user.channel = channel;
    _logger.info(
      '[UserRegistry] Tercih güncellendi → ${user.user.fullName}: ${channel.label}',
    );
  }

  RegisteredUser? findById(String userId) {
    try {
      return _users.firstWhere((u) => u.user.id == userId);
    } catch (_) {
      return null;
    }
  }

  /// Hedef kitleye göre alıcı kullanıcı listesini çözer.
  List<RegisteredUser> resolveTargetUsers({
    required AnnouncementAudience audience,
    required List<String> selectedUserIds,
  }) {
    return switch (audience) {
      AnnouncementAudience.all => List.of(_users),
      AnnouncementAudience.studentsOnly =>
        _users.where((u) => u.user.role == UserRole.student).toList(),
      AnnouncementAudience.teachersOnly =>
        _users.where((u) => u.user.role == UserRole.teacher).toList(),
      AnnouncementAudience.selected => _users
          .where((u) => selectedUserIds.contains(u.user.id))
          .toList(),
    };
  }

  /// Hedef kullanıcılar için observer listesi.
  List<NotificationObserver> observersForUsers(List<RegisteredUser> targets) {
    return targets
        .map((u) => _observersByUserId[u.user.id])
        .whereType<NotificationObserver>()
        .toList();
  }

  void _attachObserver(RegisteredUser registered) {
    final NotificationObserver observer;
    if (registered.user.role == UserRole.student) {
      observer = StudentObserver(
        studentId: registered.user.id,
        fullName: registered.user.fullName,
        logger: _logger,
      );
    } else {
      observer = TeacherObserver(
        teacherId: registered.user.id,
        fullName: registered.user.fullName,
        department: registered.user.department ?? 'Akademik Birim',
        logger: _logger,
      );
    }
    _observersByUserId[registered.user.id] = observer;
    _manager.attach(observer);
  }
}
