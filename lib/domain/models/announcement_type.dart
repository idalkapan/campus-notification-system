/// Yönetici tarafından oluşturulan duyuru türleri.
enum AnnouncementType {
  exam('Sınav duyurusu'),
  event('Etkinlik duyurusu'),
  cafeteria('Yemekhane duyurusu'),
  library('Kütüphane duyurusu');

  const AnnouncementType(this.label);

  final String label;
}
