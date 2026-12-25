[English](en/README.md)

# Apache OFBiz Tablo Rehberi

Açık kaynaklı Apache OFBiz ERP programının veritabanı (PostgreSQL, MySQL ve diğerleri) için modüllere ayrılmış Türkçe başvuru kaynağı. 832 tablo ve 4.824 alan; tipleri, açıklamaları, kodları ve ilişkileriyle burada.

> **Not:** Açıklamalar yapay zekâ yardımıyla hazırlanmıştır. Bu proje resmî doküman değildir ve hata içerebilir. Tablolar sürüme ve yüklü eklentilere göre değişir. Kullanmadan önce kendi veritabanınızda kontrol edin.

**[Tablo, alan veya hazır sorgu arayın](https://denizcankelle.github.io/ofbiz.tablo.rehberi/)** (telefonda da çalışır).

## Modüller

| Modül | Tablo sayısı |
|---|---|
| [Kişi ve Kuruluş](moduller/01-kisi.md) | 37 |
| [Adres ve İletişim](moduller/02-iletisim.md) | 23 |
| [Sözleşmeler](moduller/03-sozlesme.md) | 24 |
| [Ürünler](moduller/04-urun.md) | 34 |
| [Kategori, Katalog ve Özellik](moduller/05-kategori.md) | 29 |
| [Fiyat ve Kampanya](moduller/06-fiyat.md) | 25 |
| [Mağaza ve Abonelik](moduller/07-magaza.md) | 28 |
| [Stok ve Depo](moduller/08-stok.md) | 40 |
| [Satınalma ve İhtiyaç](moduller/09-satinalma.md) | 18 |
| [Siparişler](moduller/10-siparis.md) | 55 |
| [Teklif ve Müşteri Talebi](moduller/11-teklif.md) | 28 |
| [İadeler](moduller/12-iade.md) | 15 |
| [Sevkiyat ve Mal Kabul](moduller/13-sevkiyat.md) | 34 |
| [Fatura ve Vergi](moduller/14-fatura.md) | 31 |
| [Ödeme ve Finans Hesabı](moduller/15-odeme.md) | 44 |
| [Muhasebe ve Bütçe](moduller/16-muhasebe.md) | 50 |
| [Duran Varlık](moduller/17-varlik.md) | 22 |
| [Üretim ve Maliyet](moduller/18-uretim.md) | 14 |
| [İş Emri, Proje ve Zaman](moduller/19-is.md) | 40 |
| [İnsan Kaynakları](moduller/20-ik.md) | 41 |
| [Pazarlama ve Satış Fırsatı](moduller/21-pazarlama.md) | 32 |
| [İçerik, Web Sitesi ve Anket](moduller/22-icerik.md) | 63 |
| [Ortak Tanımlar](moduller/23-ortak.md) | 48 |
| [Sistem, Kullanıcı ve Yetki](moduller/24-sistem.md) | 57 |

## Diğer dosyalar

- [Bütün tabloların listesi](https://denizcankelle.github.io/ofbiz.tablo.rehberi/tablolar.html): her tablo için ayrı sayfa
- [Hızlı başlangıç: en çok kullanılan tablolar, temel kavramlar ve kodlar](ofbiz/tablolar.md)
- [Hazır raporlar](ofbiz/raporlar/README.md): müşteri yaşlandırma, tedarikçi borçları, stok, kritik stok, açık siparişler, satış, mizan, tahsilat, üretim, fiyat listesi, faturalanmamış sevkiyat, iade, teklif, son kullanma, stok değeri, ekstre
- [Tablo ilişki şeması](ofbiz/iliski-semasi.md) ([sitede görün](https://denizcankelle.github.io/erp.tablo.rehberi/sema/ofbiz.html))
- [Sık yapılan hatalar](ofbiz/sik-yapilan-hatalar.md)
- [Kendi sisteminizle doğrulama](dogrulama/README.md)
- [Sürüm ve değişiklikler](DEGISIKLIKLER.md)

Bütün programlarda birden arama ve tablo karşılıkları: [ERP Tablo Rehberi](https://denizcankelle.github.io/erp.tablo.rehberi/)

Claude gibi yapay zekâ araçları tablo ve alan adlarını doğrudan bu rehberden okuyabilir: [yapay zekâ bağlantısı (MCP)](https://github.com/denizcankelle/erp.tablo.rehberi/blob/main/mcp/README.md)

## Okuma notları

- **Adlar:** tablo ve alanlar veritabanındaki haliyle yazıldı. Kaynak koddaki `OrderHeader`, veritabanında `ORDER_HEADER` olur.
- **Tipler:** PostgreSQL içindir. Diğer veritabanlarında uzunluklar aynı, tip adları farklı olabilir.
- **Sonu `_NEW` olan tablolar:** OFBiz yeniden düzenlediği birkaç tabloya bu eki koymuştur; güncel tablo budur.
- **Alınmayanlar:** görünümler, eski (Old) tablolar, eklentilerin tabloları ve OFBiz'in kendi eklediği dört zaman alanı.
- Örnek sorgular yalnızca okuma yapar.

## Nasıl hazırlandı?

Tablo, alan, tip, anahtar ve ilişkiler OFBiz'in tablo tanım dosyalarından (entitymodel.xml) bir betikle okundu. Durum ve tür kodları programla gelen başlangıç verisinden alındı. Açıklamalar bu rehber için yazıldı. Hazır raporlar bir PostgreSQL veritabanında, aynı ad ve tiplerle kurulan tablolarda uydurma veriyle çalıştırıldı ve sonuçlar elle hesaplanan değerlerle karşılaştırıldı.

## Kaynaklar

- [apache/ofbiz-framework](https://github.com/apache/ofbiz-framework), `trunk` dalı (24 Aralık 2026), Apache 2.0
- [apache/ofbiz-applications](https://github.com/apache/ofbiz-applications), `trunk` dalı (24 Aralık 2026), Apache 2.0

Yalnızca ad, tip, kod ve ilişki gibi olgular alındı.

## Katkı

Eksik veya hatalı bir açıklama görürseniz [düzeltme formunu](https://github.com/denizcankelle/ofbiz.tablo.rehberi/issues/new?template=aciklama-duzeltme.yml) doldurun ya da Pull Request açın. Gerçek şirket verisi, şifre veya bağlantı bilgisi paylaşmayın. Modül sayfalarını veya raporları değiştirdikten sonra `python arac/veri_uret.py`, `python arac/en_uret.py`, `python arac/sayfa_uret.py` ve `python arac/denetle.py` komutlarını sırayla çalıştırın; aynı denetim GitHub'da da kendiliğinden yapılır.

## Lisans

[Apache 2.0](LICENSE). Bildirimler [NOTICE](NOTICE) dosyasındadır.

Apache OFBiz ve Apache, Apache Software Foundation'ın markalarıdır. Bu rehber Apache Software Foundation ile bağlantılı değildir.
