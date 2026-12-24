# En Çok Kullanılan Tablolar ve Kodlar

[← Ana sayfa](../README.md)

## Nereden başlamalı?

| Aradığınız | Tablo |
|---|---|
| Müşteri, tedarikçi, çalışan | [`PARTY`](../moduller/01-kisi.md#party), [`PARTY_GROUP`](../moduller/01-kisi.md#party_group), [`PERSON`](../moduller/01-kisi.md#person), [`PARTY_ROLE`](../moduller/01-kisi.md#party_role) |
| Adres, telefon | [`PARTY_CONTACT_MECH`](../moduller/02-iletisim.md#party_contact_mech), [`POSTAL_ADDRESS`](../moduller/02-iletisim.md#postal_address), [`TELECOM_NUMBER`](../moduller/02-iletisim.md#telecom_number) |
| Ürün, barkod | [`PRODUCT`](../moduller/04-urun.md#product), [`GOOD_IDENTIFICATION`](../moduller/04-urun.md#good_identification) |
| Ürün ağacı, varyant | [`PRODUCT_ASSOC`](../moduller/04-urun.md#product_assoc) |
| Kategori | [`PRODUCT_CATEGORY`](../moduller/05-kategori.md#product_category), [`PRODUCT_CATEGORY_MEMBER`](../moduller/05-kategori.md#product_category_member) |
| Satış fiyatı | [`PRODUCT_PRICE`](../moduller/06-fiyat.md#product_price) |
| Tedarikçi fiyatı | [`SUPPLIER_PRODUCT`](../moduller/09-satinalma.md#supplier_product) |
| Stok miktarı | [`INVENTORY_ITEM`](../moduller/08-stok.md#inventory_item) |
| Stok hareketi | [`INVENTORY_ITEM_DETAIL`](../moduller/08-stok.md#inventory_item_detail) |
| Depo, raf | [`FACILITY`](../moduller/08-stok.md#facility), [`FACILITY_LOCATION`](../moduller/08-stok.md#facility_location) |
| Sipariş (satış ve satınalma) | [`ORDER_HEADER`](../moduller/10-siparis.md#order_header), [`ORDER_ITEM`](../moduller/10-siparis.md#order_item), [`ORDER_ADJUSTMENT`](../moduller/10-siparis.md#order_adjustment), [`ORDER_ROLE`](../moduller/10-siparis.md#order_role) |
| Teklif | [`QUOTE`](../moduller/11-teklif.md#quote), [`QUOTE_ITEM`](../moduller/11-teklif.md#quote_item) |
| Sevkiyat | [`SHIPMENT`](../moduller/13-sevkiyat.md#shipment), [`SHIPMENT_ITEM`](../moduller/13-sevkiyat.md#shipment_item), [`ITEM_ISSUANCE`](../moduller/13-sevkiyat.md#item_issuance) |
| Mal kabul | [`SHIPMENT_RECEIPT`](../moduller/13-sevkiyat.md#shipment_receipt) |
| İade | [`RETURN_HEADER`](../moduller/12-iade.md#return_header), [`RETURN_ITEM`](../moduller/12-iade.md#return_item) |
| Fatura (satış ve alış) | [`INVOICE`](../moduller/14-fatura.md#invoice), [`INVOICE_ITEM`](../moduller/14-fatura.md#invoice_item) |
| Tahsilat, ödeme | [`PAYMENT`](../moduller/15-odeme.md#payment), [`PAYMENT_APPLICATION`](../moduller/15-odeme.md#payment_application) |
| Banka hesabı | [`FIN_ACCOUNT`](../moduller/15-odeme.md#fin_account), [`FIN_ACCOUNT_TRANS`](../moduller/15-odeme.md#fin_account_trans) |
| Muhasebe fişi | [`ACCTG_TRANS`](../moduller/16-muhasebe.md#acctg_trans), [`ACCTG_TRANS_ENTRY`](../moduller/16-muhasebe.md#acctg_trans_entry) |
| Hesap planı | [`GL_ACCOUNT`](../moduller/16-muhasebe.md#gl_account), [`GL_ACCOUNT_ORGANIZATION`](../moduller/16-muhasebe.md#gl_account_organization) |
| Üretim emri, proje, görev | [`WORK_EFFORT`](../moduller/19-is.md#work_effort), [`WORK_EFFORT_GOOD_STANDARD`](../moduller/19-is.md#work_effort_good_standard), [`WORK_EFFORT_ASSOC`](../moduller/19-is.md#work_effort_assoc) |
| Duran varlık | [`FIXED_ASSET`](../moduller/17-varlik.md#fixed_asset) |
| Çalışma kaydı, kadro | [`EMPLOYMENT`](../moduller/20-ik.md#employment), [`EMPL_POSITION`](../moduller/20-ik.md#empl_position) |
| Kullanıcı, yetki | [`USER_LOGIN`](../moduller/24-sistem.md#user_login), [`SECURITY_GROUP`](../moduller/24-sistem.md#security_group), [`USER_LOGIN_SECURITY_GROUP`](../moduller/24-sistem.md#user_login_security_group) |
| Durum ve seçenek kodları | [`STATUS_ITEM`](../moduller/23-ortak.md#status_item), [`ENUMERATION`](../moduller/23-ortak.md#enumeration) |

## Temel kavramlar

### Tablo ve alan adları

OFBiz kaynak kodunda tabloya entity denir ve adı bitişik yazılır. Veritabanında büyük harflerin önüne alt çizgi gelir.

| Kaynak kodda | Veritabanında |
|---|---|
| `OrderHeader` | `ORDER_HEADER` |
| `statusId` | `STATUS_ID` |

PostgreSQL adları küçük harfle saklar; tırnaksız yazdığınız sürece büyük veya küçük harf fark etmez.

### Kişi ve kuruluş: `PARTY`

Müşteri, tedarikçi, çalışan ve şirketin kendisi [`PARTY`](../moduller/01-kisi.md#party) tablosundadır. Kişinin adı [`PERSON`](../moduller/01-kisi.md#person), kuruluşun adı [`PARTY_GROUP`](../moduller/01-kisi.md#party_group) tablosunda, rolü [`PARTY_ROLE`](../moduller/01-kisi.md#party_role) tablosundadır.

```sql
SELECT p.PARTY_ID, COALESCE(pg.GROUP_NAME, CONCAT(pr.FIRST_NAME, ' ', pr.LAST_NAME)) AS {{ad|name}}
FROM PARTY_ROLE p
LEFT JOIN PARTY_GROUP pg ON pg.PARTY_ID = p.PARTY_ID
LEFT JOIN PERSON pr ON pr.PARTY_ID = p.PARTY_ID
WHERE p.ROLE_TYPE_ID = 'CUSTOMER';
```

### Satış mı, alış mı?

| Tablo | Satış | Alış |
|---|---|---|
| [`ORDER_HEADER`](../moduller/10-siparis.md#order_header) | `ORDER_TYPE_ID = 'SALES_ORDER'` | `'PURCHASE_ORDER'` |
| [`INVOICE`](../moduller/14-fatura.md#invoice) | `INVOICE_TYPE_ID = 'SALES_INVOICE'` | `'PURCHASE_INVOICE'` |
| [`SHIPMENT`](../moduller/13-sevkiyat.md#shipment) | `SHIPMENT_TYPE_ID = 'SALES_SHIPMENT'` | `'PURCHASE_SHIPMENT'` |

### Geçerlilik tarihleri

Fiyat, ilişki ve rol gibi kayıtlar silinmez; `THRU_DATE` ile kapatılır. Güncel kayıt için şu koşulu ekleyin.

```sql
SELECT PRODUCT_ID, PRICE, CURRENCY_UOM_ID
FROM PRODUCT_PRICE
WHERE PRODUCT_PRICE_TYPE_ID = 'DEFAULT_PRICE'
  AND FROM_DATE <= CURRENT_TIMESTAMP
  AND (THRU_DATE IS NULL OR THRU_DATE > CURRENT_TIMESTAMP);
```

### Her tabloda bulunan alanlar

`LAST_UPDATED_STAMP`, `LAST_UPDATED_TX_STAMP`, `CREATED_STAMP` ve `CREATED_TX_STAMP` alanlarını OFBiz kendisi ekler: kaydın ve işlemin değişme ve oluşma zamanı. Tablolara tek tek yazılmadı.

## Kod listeleri

### `ORDER_HEADER.STATUS_ID`: sipariş durumu

| Kod | Anlamı |
|---|---|
| ORDER_CREATED | Oluşturuldu |
| ORDER_APPROVED | Onaylandı |
| ORDER_SENT | Gönderildi |
| ORDER_PROCESSING | İşleniyor |
| ORDER_HOLD | Bekletiliyor |
| ORDER_COMPLETED | Tamamlandı |
| ORDER_REJECTED | Reddedildi |
| ORDER_CANCELLED | İptal edildi |

### `ORDER_ITEM.STATUS_ID`: sipariş satırı durumu

| Kod | Anlamı |
|---|---|
| ITEM_CREATED | Oluşturuldu |
| ITEM_APPROVED | Onaylandı |
| ITEM_COMPLETED | Tamamlandı |
| ITEM_REJECTED | Reddedildi |
| ITEM_CANCELLED | İptal edildi |

### `INVOICE.STATUS_ID`: fatura durumu

| Kod | Anlamı |
|---|---|
| INVOICE_IN_PROCESS | Hazırlanıyor |
| INVOICE_APPROVED | Onaylandı |
| INVOICE_SENT | Gönderildi |
| INVOICE_RECEIVED | Alındı |
| INVOICE_READY | Deftere işlenmeye hazır |
| INVOICE_PAID | Ödendi |
| INVOICE_WRITEOFF | Silindi (tahsil edilemedi) |
| INVOICE_CANCELLED | İptal edildi |

### `INVOICE.INVOICE_TYPE_ID`: fatura türü

| Kod | Anlamı |
|---|---|
| SALES_INVOICE | Satış faturası |
| PURCHASE_INVOICE | Alış faturası |
| CUST_RTN_INVOICE | Müşteri iade faturası |
| PURC_RTN_INVOICE | Alış iade faturası |
| COMMISSION_INVOICE | Komisyon faturası |
| INTEREST_INVOICE | Faiz faturası |
| PAYROL_INVOICE | Bordro faturası |
| TEMPLATE | Şablon |

### `PAYMENT.STATUS_ID`: ödeme durumu

| Kod | Anlamı |
|---|---|
| PMNT_NOT_PAID | Ödenmedi |
| PMNT_SENT | Gönderildi |
| PMNT_RECEIVED | Alındı |
| PMNT_CONFIRMED | Doğrulandı |
| PMNT_CANCELLED | İptal edildi |
| PMNT_VOID | Geçersiz kılındı |

### `PAYMENT.PAYMENT_TYPE_ID`: ödeme türü

| Kod | Anlamı |
|---|---|
| CUSTOMER_PAYMENT | Müşteri tahsilatı |
| CUSTOMER_DEPOSIT | Müşteri avansı |
| CUSTOMER_REFUND | Müşteriye geri ödeme |
| VENDOR_PAYMENT | Tedarikçi ödemesi |
| VENDOR_PREPAY | Tedarikçi avansı |
| PAY_CHECK | Maaş ödemesi |
| SALES_TAX_PAYMENT | Satış vergisi ödemesi |
| INCOME_TAX_PAYMENT | Gelir vergisi ödemesi |

### `SHIPMENT.STATUS_ID`: giden sevkiyat durumu

| Kod | Anlamı |
|---|---|
| SHIPMENT_INPUT | Giriliyor |
| SHIPMENT_SCHEDULED | Planlandı |
| SHIPMENT_PICKED | Toplandı |
| SHIPMENT_PACKED | Paketlendi |
| SHIPMENT_SHIPPED | Sevk edildi |
| SHIPMENT_DELIVERED | Teslim edildi |
| SHIPMENT_CANCELLED | İptal edildi |

### `SHIPMENT.STATUS_ID`: gelen sevkiyat durumu

| Kod | Anlamı |
|---|---|
| PURCH_SHIP_CREATED | Oluşturuldu |
| PURCH_SHIP_SHIPPED | Yola çıktı |
| PURCH_SHIP_RECEIVED | Teslim alındı |

### `WORK_EFFORT.WORK_EFFORT_TYPE_ID`: iş türü

| Kod | Anlamı |
|---|---|
| PROD_ORDER_HEADER | Üretim emri |
| PROD_ORDER_TASK | Üretim emrinin operasyonu |
| ROUTING | Rota |
| ROU_TASK | Rotanın operasyonu |
| PROJECT | Proje |
| PHASE | Proje aşaması |
| TASK | Görev |
| EVENT | Etkinlik |
| MEETING | Toplantı |

### `WORK_EFFORT.CURRENT_STATUS_ID`: üretim emri durumu

| Kod | Anlamı |
|---|---|
| PRUN_CREATED | Oluşturuldu |
| PRUN_SCHEDULED | Planlandı |
| PRUN_DOC_PRINTED | Onaylandı (belgesi basıldı) |
| PRUN_RUNNING | Üretimde |
| PRUN_COMPLETED | Tamamlandı |
| PRUN_CLOSED | Kapatıldı |
| PRUN_CANCELLED | İptal edildi |

### `PRODUCT.PRODUCT_TYPE_ID`: ürün türü

| Kod | Anlamı |
|---|---|
| FINISHED_GOOD | Mamul |
| RAW_MATERIAL | Hammadde |
| SUBASSEMBLY | Yarı mamul |
| WIP | Üretimdeki ürün |
| DIGITAL_GOOD | Dijital ürün |
| SERVICE | Hizmet |
| MARKETING_PKG | Paket ürün |
| AGGREGATED | Yapılandırılabilen ürün |

### `PRODUCT_ASSOC.PRODUCT_ASSOC_TYPE_ID`: ürün ilişkisi türü

| Kod | Anlamı |
|---|---|
| MANUF_COMPONENT | Üretim ürün ağacı |
| ENGINEER_COMPONENT | Mühendislik ürün ağacı |
| PRODUCT_COMPONENT | Paketteki ürün |
| PRODUCT_VARIANT | Varyant |
| PRODUCT_SUBSTITUTE | Yerine geçen ürün |
| PRODUCT_COMPLEMENT | Birlikte satılan ürün |
| PRODUCT_UPGRADE | Üst model |
| PRODUCT_ACCESSORY | Aksesuar |

### `PRODUCT_PRICE.PRODUCT_PRICE_TYPE_ID`: fiyat türü

| Kod | Anlamı |
|---|---|
| LIST_PRICE | Liste fiyatı |
| DEFAULT_PRICE | Satış fiyatı |
| PROMO_PRICE | Promosyon fiyatı |
| SPECIAL_PROMO_PRICE | Özel promosyon fiyatı |
| WHOLESALE_PRICE | Toptan fiyat |
| MINIMUM_PRICE | En düşük fiyat |
| MAXIMUM_PRICE | En yüksek fiyat |
| AVERAGE_COST | Ortalama maliyet |

### `ORDER_ADJUSTMENT.ORDER_ADJUSTMENT_TYPE_ID`: sipariş düzeltmesi türü

| Kod | Anlamı |
|---|---|
| SALES_TAX | Satış vergisi |
| VAT_TAX | KDV (fiyata dahil) |
| SHIPPING_CHARGES | Kargo ücreti |
| PROMOTION_ADJUSTMENT | Kampanya |
| DISCOUNT_ADJUSTMENT | İskonto |
| SURCHARGE_ADJUSTMENT | Ek ücret |
| MISCELLANEOUS_CHARGE | Diğer ücret |

### `RETURN_HEADER.STATUS_ID`: müşteri iadesi durumu

| Kod | Anlamı |
|---|---|
| RETURN_REQUESTED | İstendi |
| RETURN_ACCEPTED | Kabul edildi |
| RETURN_RECEIVED | Teslim alındı |
| RETURN_COMPLETED | Tamamlandı |
| RETURN_MAN_REFUND | Elle geri ödeme gerekiyor |
| RETURN_CANCELLED | İptal edildi |

### `ACCTG_TRANS_ENTRY.DEBIT_CREDIT_FLAG`: borç veya alacak

| Kod | Anlamı |
|---|---|
| D | Borç |
| C | Alacak |
