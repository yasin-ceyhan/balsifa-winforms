# Bal Şifa – C# Windows Forms Uygulaması

## Proje Hakkında

Bal Şifa, PHP ve MySQL kullanılarak geliştirilen web tabanlı e-ticaret uygulamasının C# Windows Forms teknolojisiyle geliştirilmiş masaüstü sürümüdür. Uygulama; üyelik işlemleri, mağaza yönetimi, ürün işlemleri ve sipariş süreçleri gibi temel e-ticaret işlevlerini masaüstü ortamında sunmaktadır.

## Özellikler

- Üye kayıt ve giriş işlemleri
- Mağaza oluşturma ve mağaza yönetimi
- Ürün ekleme ve düzenleme işlemleri
- Sepet ve sipariş işlemleri
- Yönetici arayüzleri
- Ürün arama işlemleri
- İletişim ekranı

## Kullanılan Teknolojiler

- **Programlama Dili:** C#
- **Arayüz Teknolojisi:** Windows Forms
- **Framework:** .NET Framework 4.7.2
- **Veritabanı:** MySQL
- **Veritabanı Bağlantısı:** MySql.Data
- **Geliştirme Ortamı:** Visual Studio

## Veritabanı

Projede MySQL veritabanı kullanılmaktadır. Veritabanı tablolarını ve başlangıç kayıtlarını içeren `database/balsifa_database.sql` dosyası proje içerisinde bulunmaktadır.

Veritabanında kullanıcılar, mağazalar, ürünler, sepet kayıtları, kargo durumları ve yorumlar gibi uygulama verileri tutulmaktadır. GitHub üzerinde paylaşılan SQL dosyasındaki kişisel bilgiler anonimleştirilmiştir.

## Proje Yapısı

- `Admin/`: Yönetici arayüzleri
- `Magaza/`: Mağaza yönetimi arayüzleri
- `Uye/`: Üyelik ve kullanıcı işlemleri
- `Class/`: Uygulamanın sınıf dosyaları
- `Properties/`: Proje özellikleri ve ayarları
- `Resources/`: Görsel ve diğer kaynak dosyaları
- `database/`: Veritabanı dosyası (`balsifa_database.sql`)

## Kurulum ve Çalıştırma

1. Depoyu bilgisayarınıza indirin veya klonlayın.
2. `yc196502005.sln` çözüm dosyasını Visual Studio ile açın.
3. MySQL sunucusunu kurun ve çalıştırın.
4. phpMyAdmin üzerinden `yc196502005` adında bir veritabanı oluşturun.
5. Proje içerisindeki `database/balsifa_database.sql` dosyasını veritabanına içe aktarın.
6. Projedeki veritabanı bağlantı ayarlarını kendi MySQL ortamınıza göre düzenleyin.
7. Gerekli MySQL bağlantı kütüphanesinin (`MySql.Data`) projede bulunduğunu kontrol edin.
8. Projeyi derleyerek çalıştırın.

## Geliştirme Notu

Bu proje, Bal Şifa e-ticaret uygulamasının masaüstü platformunda geliştirilmiş sürümüdür. Eğitim ve yazılım geliştirme çalışmaları kapsamında hazırlanmıştır.
