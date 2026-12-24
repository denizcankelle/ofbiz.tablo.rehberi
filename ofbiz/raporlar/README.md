# Hazır Raporlar

[← Ana sayfa](../../README.md)

| Rapor | Ne gösterir |
|---|---|
| [Müşteri yaşlandırma](01-musteri-yaslandirma.sql) | Açık faturaların vadeye göre 30/60/90 gün dağılımı |
| [Tedarikçi borçları](02-tedarikci-borclari.sql) | Ödenmemiş alış faturaları |
| [Stok durumu](03-stok-durumu.sql) | Tesis bazında eldeki ve kullanılabilir miktar |
| [Kritik stok](04-kritik-stok.sql) | En az stokun altına inen ürünler |
| [Açık satış siparişleri](05-acik-siparisler.sql) | Sevk edilmemiş sipariş satırları |
| [Açık satınalma siparişleri](06-acik-satinalma-siparisleri.sql) | Teslim alınmamış satınalma satırları |
| [Aylık satış](07-aylik-satis.sql) | Vergi hariç aylık satış, müşteri iadeleri düşülmüş |
| [En çok satan ürünler](08-en-cok-satan-urunler.sql) | Ürün bazında faturalanan miktar ve tutar |
| [Hareketsiz stoklar](09-hareketsiz-stok.sql) | 180 gündür siparişe çıkışı olmayan stoklar |
| [Mizan](10-mizan.sql) | Hesap bazında borç, alacak ve bakiye |
| [Tahsilat ve ödeme özeti](11-tahsilat-odeme.sql) | Ödeme yöntemi bazında tahsilat ve ödeme toplamı |
| [Açık üretim emirleri](12-acik-uretim-emirleri.sql) | Tamamlanmamış üretim emirleri ve üretilen miktar |

## Çalıştırmadan önce

- Sorgular **PostgreSQL** içindir.
- `Company` yerine kendi şirketinizin `PARTY_ID` değerini yazın.
- Tutarlar belgenin para birimindedir. Mizan muhasebe para birimindedir.
- Tarihleri sorgunun içinden değiştirin.
- Sorgular OFBiz'in yetki kurallarını uygulamaz. Yalnızca okuma yetkisi olan bir veritabanı kullanıcısı kullanın.
