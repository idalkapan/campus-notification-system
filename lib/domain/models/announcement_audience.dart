/// Duyurunun hedef kitlesi.
enum AnnouncementAudience {
  all('Tüm kullanıcılar'),
  studentsOnly('Sadece öğrenciler'),
  teachersOnly('Sadece öğretmenler'),
  selected('Seçili kullanıcılar');

  const AnnouncementAudience(this.label);

  final String label;
}
