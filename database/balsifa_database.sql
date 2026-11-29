-- phpMyAdmin SQL Dump
-- version 5.0.2
-- https://www.phpmyadmin.net/
--
-- Anamakine: 127.0.0.1:3306
-- Üretim Zamanı: 18 Haz 2021, 21:12:50
-- Sunucu sürümü: 5.7.31
-- PHP Sürümü: 7.3.21

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Veritabanı: `yc196502005`
--

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `bottom`
--

DROP TABLE IF EXISTS `bottom`;
CREATE TABLE IF NOT EXISTS `bottom` (
  `bottomId` int(11) NOT NULL AUTO_INCREMENT,
  `ad` varchar(50) COLLATE utf8_turkish_ci NOT NULL,
  `url` varchar(100) COLLATE utf8_turkish_ci NOT NULL,
  `photoUrl` varchar(100) COLLATE utf8_turkish_ci NOT NULL,
  PRIMARY KEY (`bottomId`)
) ENGINE=MyISAM AUTO_INCREMENT=6 DEFAULT CHARSET=utf8 COLLATE=utf8_turkish_ci;

--
-- Tablo döküm verisi `bottom`
--

INSERT INTO `bottom` (`bottomId`, `ad`, `url`, `photoUrl`) VALUES
(1, 'WhatsApp', 'https://example.com/contact', '/yc196502005/source/photo/whatsApp.fw.png'),
(2, 'Instagram', 'https://example.com/instagram', '/yc196502005/source/photo/instagram.fw.png'),
(3, 'YouTube', 'https://example.com/youtube', '/yc196502005/source/photo/youtube.fw.png'),
(4, 'İletişim', '/yc196502005/site/iletisim.php', '/yc196502005/source/photo/iletisim.fw.png');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `iletisim`
--

DROP TABLE IF EXISTS `iletisim`;
CREATE TABLE IF NOT EXISTS `iletisim` (
  `iletisimId` int(11) NOT NULL AUTO_INCREMENT,
  `ad` varchar(20) COLLATE utf8_turkish_ci NOT NULL,
  `soyad` varchar(25) COLLATE utf8_turkish_ci NOT NULL,
  `tel` varchar(11) COLLATE utf8_turkish_ci NOT NULL,
  `ePosta` varchar(100) COLLATE utf8_turkish_ci NOT NULL,
  `mesaj` longtext COLLATE utf8_turkish_ci NOT NULL,
  PRIMARY KEY (`iletisimId`)
) ENGINE=MyISAM AUTO_INCREMENT=8 DEFAULT CHARSET=utf8 COLLATE=utf8_turkish_ci;

--
-- Tablo döküm verisi `iletisim`
--

INSERT INTO `iletisim` (`iletisimId`, `ad`, `soyad`, `tel`, `ePosta`, `mesaj`) VALUES
(2, 'Test', 'Kullanici', '00000000000', 'contact1@example.com', 'Test iletişim mesajı.'),
(3, 'Demo', 'Kullanici', '00000000000', 'contact2@example.com', 'Örnek iletişim mesajı.');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `kargo`
--

DROP TABLE IF EXISTS `kargo`;
CREATE TABLE IF NOT EXISTS `kargo` (
  `kargoId` int(11) NOT NULL AUTO_INCREMENT,
  `kargo` varchar(50) COLLATE utf8_turkish_ci NOT NULL,
  PRIMARY KEY (`kargoId`)
) ENGINE=MyISAM AUTO_INCREMENT=6 DEFAULT CHARSET=utf8 COLLATE=utf8_turkish_ci;

--
-- Tablo döküm verisi `kargo`
--

INSERT INTO `kargo` (`kargoId`, `kargo`) VALUES
(1, 'Sipariş Verildi'),
(2, 'Sipariş Hazırlanıyor'),
(3, 'Sipariş Kargoya verildi'),
(4, 'Sipariş Varış Merkezinde'),
(5, 'Sipariş Teslim Edildi');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `kullanici`
--

DROP TABLE IF EXISTS `kullanici`;
CREATE TABLE IF NOT EXISTS `kullanici` (
  `kullaniciId` int(11) NOT NULL AUTO_INCREMENT,
  `kAdi` varchar(10) COLLATE utf8_turkish_ci NOT NULL,
  `sifre` varchar(10) COLLATE utf8_turkish_ci NOT NULL,
  PRIMARY KEY (`kullaniciId`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COLLATE=utf8_turkish_ci;

--
-- Tablo döküm verisi `kullanici`
--

INSERT INTO `kullanici` (`kullaniciId`, `kAdi`, `sifre`) VALUES
(1, 'testadmin', 'test1234');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `magaza`
--

DROP TABLE IF EXISTS `magaza`;
CREATE TABLE IF NOT EXISTS `magaza` (
  `magazaId` int(11) NOT NULL AUTO_INCREMENT,
  `memberId` int(11) NOT NULL,
  `magaza` varchar(50) COLLATE utf8_turkish_ci NOT NULL,
  `profil` varchar(100) COLLATE utf8_turkish_ci NOT NULL,
  `banner` varchar(100) COLLATE utf8_turkish_ci NOT NULL,
  PRIMARY KEY (`magazaId`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=utf8 COLLATE=utf8_turkish_ci;

--
-- Tablo döküm verisi `magaza`
--

INSERT INTO `magaza` (`magazaId`, `memberId`, `magaza`, `profil`, `banner`) VALUES
(1, 1, 'Bal Şifa', '/yc196502005/magaza/photo/profil20210618213802.png', '/yc196502005/magaza/photo/banner20210618213802.png'),
(2, 2, 'Luser Pazar', '/yc196502005/magaza/photo/profil20210618215004.png', '/yc196502005/magaza/photo/banner20210618215004.png'),
(3, 5, 'Rüya', '/yc196502005/magaza/photo/profil20210618223112.png', '/yc196502005/magaza/photo/banner20210618223112.png'),
(4, 3, 'M. Pazar', '/yc196502005/magaza/photo/profil20210618231224.png', '/yc196502005/magaza/photo/banner20210618231224.png');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `magazayorum`
--

DROP TABLE IF EXISTS `magazayorum`;
CREATE TABLE IF NOT EXISTS `magazayorum` (
  `magazaYorumId` int(11) NOT NULL AUTO_INCREMENT,
  `magazaId` int(11) NOT NULL,
  `memberId` int(11) NOT NULL,
  `yorum` longtext COLLATE utf8_turkish_ci NOT NULL,
  PRIMARY KEY (`magazaYorumId`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=utf8 COLLATE=utf8_turkish_ci;

--
-- Tablo döküm verisi `magazayorum`
--

INSERT INTO `magazayorum` (`magazaYorumId`, `magazaId`, `memberId`, `yorum`) VALUES
(1, 2, 3, 'Luser Pazar En iyi Pazar'),
(2, 2, 3, 'Bu mağazadan mutlaka alışveriş yapın.'),
(3, 2, 5, 'Bu pazardan yeni ürünler almaya başladım'),
(4, 1, 2, 'Bu mağaza gayet iyi'),
(6, 2, 4, 'Selam');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `member`
--

DROP TABLE IF EXISTS `member`;
CREATE TABLE IF NOT EXISTS `member` (
  `memberId` int(11) NOT NULL AUTO_INCREMENT,
  `ad` varchar(20) COLLATE utf8_turkish_ci NOT NULL,
  `soyad` varchar(25) COLLATE utf8_turkish_ci NOT NULL,
  `tel` varchar(11) COLLATE utf8_turkish_ci NOT NULL,
  `il` varchar(30) COLLATE utf8_turkish_ci NOT NULL,
  `ilce` varchar(35) COLLATE utf8_turkish_ci NOT NULL,
  `adres` longtext COLLATE utf8_turkish_ci NOT NULL,
  `ePosta` varchar(100) COLLATE utf8_turkish_ci NOT NULL,
  `sifre` varchar(11) COLLATE utf8_turkish_ci NOT NULL,
  PRIMARY KEY (`memberId`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8 COLLATE=utf8_turkish_ci;

--
-- Tablo döküm verisi `member`
--

INSERT INTO `member` (`memberId`, `ad`, `soyad`, `tel`, `il`, `ilce`, `adres`, `ePosta`, `sifre`) VALUES
(1, 'Test', 'Kullanici1', '00000000000', 'Test İli', 'Test İlçesi', 'Örnek adres 1', 'user1@example.com', 'test1234'),
(2, 'Test', 'Kullanici2', '00000000000', 'Test İli', 'Test İlçesi', 'Örnek adres 2', 'user2@example.com', 'test1234'),
(3, 'Test', 'Kullanici3', '00000000000', 'Test İli', 'Test İlçesi', 'Örnek adres 3', 'user3@example.com', 'test1234'),
(4, 'Test', 'Kullanici4', '00000000000', 'Test İli', 'Test İlçesi', 'Örnek adres 4', 'user4@example.com', 'test1234'),
(5, 'Test', 'Kullanici5', '00000000000', 'Test İli', 'Test İlçesi', 'Örnek adres 5', 'user5@example.com', 'test1234');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `sepet`
--

DROP TABLE IF EXISTS `sepet`;
CREATE TABLE IF NOT EXISTS `sepet` (
  `sepetId` int(11) NOT NULL AUTO_INCREMENT,
  `memberId` int(11) NOT NULL,
  `urunId` int(11) NOT NULL,
  `kargoId` int(11) NOT NULL DEFAULT '1',
  PRIMARY KEY (`sepetId`)
) ENGINE=MyISAM AUTO_INCREMENT=15 DEFAULT CHARSET=utf8 COLLATE=utf8_turkish_ci;

--
-- Tablo döküm verisi `sepet`
--

INSERT INTO `sepet` (`sepetId`, `memberId`, `urunId`, `kargoId`) VALUES
(1, 1, 2, 1),
(2, 1, 3, 1),
(3, 5, 3, 1),
(4, 5, 2, 1),
(5, 4, 2, 1),
(8, 4, 2, 1),
(7, 2, 1, 3),
(14, 1, 1, 1),
(12, 1, 3, 1);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `slider`
--

DROP TABLE IF EXISTS `slider`;
CREATE TABLE IF NOT EXISTS `slider` (
  `sliderId` int(11) NOT NULL AUTO_INCREMENT,
  `url` varchar(100) COLLATE utf8_turkish_ci NOT NULL,
  PRIMARY KEY (`sliderId`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8 COLLATE=utf8_turkish_ci;

--
-- Tablo döküm verisi `slider`
--

INSERT INTO `slider` (`sliderId`, `url`) VALUES
(1, '/yc196502005/source/photo/balSifa.fw.png'),
(2, '/yc196502005/source/photo/balSifa1.fw.png');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `urun`
--

DROP TABLE IF EXISTS `urun`;
CREATE TABLE IF NOT EXISTS `urun` (
  `urunId` int(11) NOT NULL AUTO_INCREMENT,
  `magazaId` int(11) NOT NULL,
  `urunCesitId` int(11) NOT NULL,
  `photo` varchar(200) COLLATE utf8_turkish_ci NOT NULL,
  `aciklama` longtext COLLATE utf8_turkish_ci NOT NULL,
  `agirlik` int(11) NOT NULL,
  `stok` int(11) NOT NULL,
  `fiyat` int(11) NOT NULL,
  PRIMARY KEY (`urunId`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8 COLLATE=utf8_turkish_ci;

--
-- Tablo döküm verisi `urun`
--

INSERT INTO `urun` (`urunId`, `magazaId`, `urunCesitId`, `photo`, `aciklama`, `agirlik`, `stok`, `fiyat`) VALUES
(1, 1, 1, '/yc196502005/magaza/include/photo/urun20210618213852.png', 'Örnek bal ürünü açıklaması.', 2, 18, 50),
(2, 2, 3, '/yc196502005/magaza/include/photo/urun20210618215044.png', 'Örnek köy balı açıklaması.', 2, 21, 45),
(3, 2, 1, '/yc196502005/magaza/include/photo/urun20210618215159.png', 'Örnek akasya balı açıklaması.', 1, 30, 25);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `uruncesit`
--

DROP TABLE IF EXISTS `uruncesit`;
CREATE TABLE IF NOT EXISTS `uruncesit` (
  `urunCesitId` int(11) NOT NULL AUTO_INCREMENT,
  `urun` varchar(100) COLLATE utf8_turkish_ci NOT NULL,
  PRIMARY KEY (`urunCesitId`)
) ENGINE=MyISAM AUTO_INCREMENT=20 DEFAULT CHARSET=utf8 COLLATE=utf8_turkish_ci;

--
-- Tablo döküm verisi `uruncesit`
--

INSERT INTO `uruncesit` (`urunCesitId`, `urun`) VALUES
(1, 'Akasya balı'),
(2, 'Anzer balı'),
(3, 'Ayçiçek balı'),
(4, 'Çam balı'),
(5, 'Çiçek balı'),
(6, 'Deli bal (Ormangülü balı)'),
(7, 'Hayıt balı'),
(8, 'Ihlamur balı'),
(9, 'Karabaş otu balı'),
(10, 'Karabuğday balı'),
(11, 'Karakovan balı'),
(12, 'Keçiboynuzu balı'),
(13, 'Kekik balı'),
(14, 'Kestane balı'),
(15, 'Keven (Geven) balı'),
(16, 'Lavanta balı'),
(17, 'Meşe balı'),
(18, 'Narenciye (Anavarza) balı'),
(19, 'Püren balı');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `urunyorum`
--

DROP TABLE IF EXISTS `urunyorum`;
CREATE TABLE IF NOT EXISTS `urunyorum` (
  `urunYorumId` int(11) NOT NULL AUTO_INCREMENT,
  `urunId` int(11) NOT NULL,
  `memberId` int(11) NOT NULL,
  `yorum` longtext COLLATE utf8_turkish_ci NOT NULL,
  PRIMARY KEY (`urunYorumId`)
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=utf8 COLLATE=utf8_turkish_ci;

--
-- Tablo döküm verisi `urunyorum`
--

INSERT INTO `urunyorum` (`urunYorumId`, `urunId`, `memberId`, `yorum`) VALUES
(1, 3, 2, 'Örnek ürün yorumu.'),
(2, 2, 2, 'Ürün kalitesi hakkında örnek değerlendirme.'),
(3, 3, 1, 'Test ürün değerlendirmesi.'),
(4, 2, 1, 'Örnek kullanıcı yorumu.'),
(5, 1, 3, 'Ürün hakkında örnek yorum.'),
(6, 2, 5, 'Test amaçlı ürün yorumu.'),
(7, 1, 2, 'Örnek değerlendirme.'),
(8, 3, 1, 'Ürün gayet iyi.'),
(10, 3, 1, 'Test yorumu.');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
