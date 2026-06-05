/// Kampüs kullanıcı rolü.
enum UserRole {
  student('Öğrenci'),
  teacher('Öğretmen');

  const UserRole(this.label);

  final String label;
}

/// Öğrenci / öğretmen kullanıcı modeli.
class AppUser {
  const AppUser({
    required this.id,
    required this.fullName,
    required this.role,
    required this.email,
    required this.phone,
    required this.deviceToken,
    this.department,
  });

  /// Formdan hızlı kullanıcı oluşturma.
  factory AppUser.fromForm({
    required String fullName,
    required UserRole role,
  }) {
    final id = 'user-${DateTime.now().millisecondsSinceEpoch}';
    final slug = fullName
        .toLowerCase()
        .replaceAll(' ', '.')
        .replaceAll(RegExp(r'[^a-z0-9.]'), '');

    return AppUser(
      id: id,
      fullName: fullName,
      role: role,
      email: '$slug@universite.edu.tr',
      phone: '+90555${id.hashCode.abs().toString().padLeft(7, '0').substring(0, 7)}',
      deviceToken: 'device-token-$id',
      department: role == UserRole.teacher ? 'Akademik Birim' : null,
    );
  }

  final String id;
  final String fullName;
  final UserRole role;
  final String email;
  final String phone;
  final String deviceToken;
  final String? department;
}
