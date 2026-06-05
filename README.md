# Kampüs Bildirim Sistemi

Bu proje, İzmir Bakırçay Üniversitesi BİL3204 Yazılım Mimarisi ve Tasarımı dersi final projesi kapsamında geliştirilmiştir.

## Proje Amacı

Öğrenci ve öğretmenlere yönelik duyuruların oluşturulması, yayınlanması ve uygun bildirim kanalları üzerinden iletilmesini sağlayan bir kampüs bildirim sistemi geliştirilmiştir.

## Kullanılan Tasarım Desenleri

### Observer Pattern
Duyuru yayınlandığında ilgili kullanıcıların otomatik olarak bilgilendirilmesini sağlar.

### Factory Pattern
Duyuru türleri ve bildirim kanalları (E-posta, SMS, Mobil Bildirim) nesnelerini oluşturmak için kullanılmıştır.

### Singleton Pattern
Sistem genelinde tek bir LoggerService nesnesinin kullanılmasını sağlar.

## Katmanlı Mimari

- Presentation Layer
- Application Layer
- Domain Layer
- Infrastructure Layer

## Senaryo

1. Kullanıcı eklenir.
2. Bildirim tercihi seçilir.
3. Yönetici duyuru oluşturur.
4. Factory uygun duyuru nesnesini üretir.
5. Duyuru yayınlanır.
6. Observer yapısı ile hedef kullanıcılar bilgilendirilir.
7. Factory uygun bildirim kanalını üretir.
8. Bildirimler kullanıcı arayüzünde gösterilir.

## Teknolojiler

- Flutter
- Dart
- Material Design

## Geliştirici

İdal Kapan
İzmir Bakırçay Üniversitesi
Bilgisayar Mühendisliği
