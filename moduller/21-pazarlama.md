# Pazarlama ve Satış Fırsatı Modülü

[← Ana sayfa](../README.md) · 32 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`MARKETING_CAMPAIGN`](#marketing_campaign) | Pazarlama kampanyaları | 19 |
| [`MARKETING_CAMPAIGN_ROLE`](#marketing_campaign_role) | Pazarlama kampanyası ile ilgili kişiler ve rolleri | 5 |
| [`MARKETING_CAMPAIGN_NOTE`](#marketing_campaign_note) | Pazarlama kampanyası notları | 2 |
| [`MARKETING_CAMPAIGN_PRICE`](#marketing_campaign_price) | Pazarlama kampanyasının fiyat kuralları | 4 |
| [`MARKETING_CAMPAIGN_PROMO`](#marketing_campaign_promo) | Pazarlama kampanyasındaki indirim kampanyaları | 4 |
| [`CONTACT_LIST`](#contact_list) | İletişim listeleri | 11 |
| [`CONTACT_LIST_TYPE`](#contact_list_type) | İletişim listesi türleri | 2 |
| [`CONTACT_LIST_PARTY`](#contact_list_party) | Listedeki kişiler | 5 |
| [`CONTACT_LIST_PARTY_STATUS`](#contact_list_party_status) | Listedeki kişinin durum geçmişi | 6 |
| [`CONTACT_LIST_COMM_STATUS`](#contact_list_comm_status) | Listeye yapılan gönderimlerin durumu | 7 |
| [`WEB_SITE_CONTACT_LIST`](#web_site_contact_list) | Web sitesinin iletişim listeleri | 4 |
| [`SEGMENT_GROUP`](#segment_group) | Müşteri segmentleri | 4 |
| [`SEGMENT_GROUP_TYPE`](#segment_group_type) | Müşteri segmenti türleri | 2 |
| [`SEGMENT_GROUP_ROLE`](#segment_group_role) | Müşteri segmenti ile ilgili kişiler ve rolleri | 3 |
| [`SEGMENT_GROUP_CLASSIFICATION`](#segment_group_classification) | Segmentteki sınıflar | 2 |
| [`SEGMENT_GROUP_GEO`](#segment_group_geo) | Segmentteki bölgeler | 2 |
| [`TRACKING_CODE`](#tracking_code) | Reklam izleme kodları | 13 |
| [`TRACKING_CODE_TYPE`](#tracking_code_type) | İzleme kodu türleri | 2 |
| [`TRACKING_CODE_ORDER`](#tracking_code_order) | İzleme kodundan gelen siparişler | 5 |
| [`TRACKING_CODE_ORDER_RETURN`](#tracking_code_order_return) | İzleme kodundan gelen siparişlerin iadeleri | 7 |
| [`TRACKING_CODE_VISIT`](#tracking_code_visit) | İzleme kodundan gelen ziyaretler | 3 |
| [`SALES_OPPORTUNITY`](#sales_opportunity) | Satış fırsatları | 14 |
| [`SALES_OPPORTUNITY_ROLE`](#sales_opportunity_role) | Satış fırsatı ile ilgili kişiler ve rolleri | 3 |
| [`SALES_OPPORTUNITY_HISTORY`](#sales_opportunity_history) | Satış fırsatı değişiklik geçmişi | 12 |
| [`SALES_OPPORTUNITY_STAGE`](#sales_opportunity_stage) | Satış fırsatı aşamaları | 4 |
| [`SALES_OPPORTUNITY_WORK_EFFORT`](#sales_opportunity_work_effort) | Satış fırsatına bağlı işler | 2 |
| [`SALES_OPPORTUNITY_QUOTE`](#sales_opportunity_quote) | Satış fırsatına bağlı teklifler | 2 |
| [`SALES_OPPORTUNITY_COMPETITOR`](#sales_opportunity_competitor) | Satış fırsatındaki rakipler | 4 |
| [`SALES_OPPORTUNITY_TRCK_CODE`](#sales_opportunity_trck_code) | Satış fırsatının izleme kodları | 3 |
| [`SALES_FORECAST`](#sales_forecast) | Satış tahminleri | 15 |
| [`SALES_FORECAST_DETAIL`](#sales_forecast_detail) | Satış tahmini ayrıntıları | 6 |
| [`SALES_FORECAST_HISTORY`](#sales_forecast_history) | Satış tahmini değişiklik geçmişi | 16 |

## MARKETING_CAMPAIGN

Pazarlama kampanyaları

**Birincil anahtar:** `MARKETING_CAMPAIGN_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `MARKETING_CAMPAIGN_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_CAMPAIGN_ID` | varchar | 20 | Üst kampanya |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `CAMPAIGN_NAME` | varchar | 100 | Kampanya adı |
| `CAMPAIGN_SUMMARY` | text |  | Kampanya özeti |
| `BUDGETED_COST` | numeric | 18,2 | Bütçelenen maliyet |
| `ACTUAL_COST` | numeric | 18,2 | Gerçekleşen maliyet |
| `ESTIMATED_COST` | numeric | 18,2 | Tahmini maliyet |
| `CURRENCY_UOM_ID` | varchar | 20 | Para birimi |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `IS_ACTIVE` | char | 1 | Etkin mi? (`Y`, `N`) |
| `CONVERTED_LEADS` | varchar | 20 | Müşteriye dönüşen aday sayısı |
| `EXPECTED_RESPONSE_PERCENT` | float8 |  | Beklenen yanıt yüzdesi |
| `EXPECTED_REVENUE` | numeric | 18,2 | Beklenen gelir |
| `NUM_SENT` | numeric | 20,0 | Gönderim sayısı |
| `START_DATE` | timestamptz |  | Başlangıç tarihi |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Oluşturan kullanıcı |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |

## MARKETING_CAMPAIGN_ROLE

Pazarlama kampanyası ile ilgili kişiler ve rolleri

**Birincil anahtar:** `MARKETING_CAMPAIGN_ID + PARTY_ID + ROLE_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `MARKETING_CAMPAIGN_ID` | varchar | 20 | Pazarlama kampanyası |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `MARKETING_CAMPAIGN_ID` | [`MARKETING_CAMPAIGN`](#marketing_campaign) | MARKETING_CAMPAIGN_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |

## MARKETING_CAMPAIGN_NOTE

Pazarlama kampanyası notları

**Birincil anahtar:** `MARKETING_CAMPAIGN_ID + NOTE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `MARKETING_CAMPAIGN_ID` | varchar | 20 | Pazarlama kampanyası |
| `NOTE_ID` | varchar | 20 | Not |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `MARKETING_CAMPAIGN_ID` | [`MARKETING_CAMPAIGN`](#marketing_campaign) | MARKETING_CAMPAIGN_ID ile eşleşir |
| `NOTE_ID` | [`NOTE_DATA`](23-ortak.md#note_data) | NOTE_ID ile eşleşir |

## MARKETING_CAMPAIGN_PRICE

Pazarlama kampanyasının fiyat kuralları

**Birincil anahtar:** `MARKETING_CAMPAIGN_ID + PRODUCT_PRICE_RULE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `MARKETING_CAMPAIGN_ID` | varchar | 20 | Pazarlama kampanyası |
| `PRODUCT_PRICE_RULE_ID` | varchar | 20 | Fiyat kuralı |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `MARKETING_CAMPAIGN_ID` | [`MARKETING_CAMPAIGN`](#marketing_campaign) | MARKETING_CAMPAIGN_ID ile eşleşir |
| `PRODUCT_PRICE_RULE_ID` | [`PRODUCT_PRICE_RULE`](06-fiyat.md#product_price_rule) | PRODUCT_PRICE_RULE_ID ile eşleşir |

## MARKETING_CAMPAIGN_PROMO

Pazarlama kampanyasındaki indirim kampanyaları

**Birincil anahtar:** `MARKETING_CAMPAIGN_ID + PRODUCT_PROMO_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `MARKETING_CAMPAIGN_ID` | varchar | 20 | Pazarlama kampanyası |
| `PRODUCT_PROMO_ID` | varchar | 20 | Kampanya |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `MARKETING_CAMPAIGN_ID` | [`MARKETING_CAMPAIGN`](#marketing_campaign) | MARKETING_CAMPAIGN_ID ile eşleşir |
| `PRODUCT_PROMO_ID` | [`PRODUCT_PROMO`](06-fiyat.md#product_promo) | PRODUCT_PROMO_ID ile eşleşir |

## CONTACT_LIST

İletişim listeleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `CONTACT_LIST_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTACT_LIST_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `CONTACT_LIST_TYPE_ID` | varchar | 20 | İletişim listesi türü |
| `CONTACT_MECH_TYPE_ID` | varchar | 20 | İletişim bilgisi türü |
| `MARKETING_CAMPAIGN_ID` | varchar | 20 | Pazarlama kampanyası |
| `CONTACT_LIST_NAME` | varchar | 100 | Liste adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `COMMENTS` | varchar | 255 | Yorum |
| `IS_PUBLIC` | char | 1 | Herkese açık mı? (`Y`, `N`) |
| `OWNER_PARTY_ID` | varchar | 20 | Sahibi olan taraf |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Oluşturan kullanıcı |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `MARKETING_CAMPAIGN_ID` | [`MARKETING_CAMPAIGN`](#marketing_campaign) | MARKETING_CAMPAIGN_ID ile eşleşir |
| `CONTACT_LIST_TYPE_ID` | [`CONTACT_LIST_TYPE`](#contact_list_type) | CONTACT_LIST_TYPE_ID ile eşleşir |
| `CONTACT_MECH_TYPE_ID` | [`CONTACT_MECH_TYPE`](02-iletisim.md#contact_mech_type) | CONTACT_MECH_TYPE_ID ile eşleşir |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |
| `LAST_MODIFIED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |
| `OWNER_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |

## CONTACT_LIST_TYPE

İletişim listesi türleri

**Birincil anahtar:** `CONTACT_LIST_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTACT_LIST_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## CONTACT_LIST_PARTY

Listedeki kişiler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `CONTACT_LIST_ID + PARTY_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTACT_LIST_ID` | varchar | 20 | İletişim listesi |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `STATUS_ID` | varchar | 20 | Durum kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONTACT_LIST_ID` | [`CONTACT_LIST`](#contact_list) | CONTACT_LIST_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |

## CONTACT_LIST_PARTY_STATUS

Listedeki kişinin durum geçmişi

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `CONTACT_LIST_ID + PARTY_ID + FROM_DATE + STATUS_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTACT_LIST_ID` | varchar | 20 | İletişim listesi |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `STATUS_DATE` | timestamptz |  | Durum tarihi |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `SET_BY_USER_LOGIN_ID` | varchar | 255 | Durumu değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FROM_DATE` | [`CONTACT_LIST_PARTY`](#contact_list_party) | CONTACT_LIST_ID, PARTY_ID, FROM_DATE birlikte eşleşir |

## CONTACT_LIST_COMM_STATUS

Listeye yapılan gönderimlerin durumu

**Birincil anahtar:** `CONTACT_LIST_ID + COMMUNICATION_EVENT_ID + CONTACT_MECH_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTACT_LIST_ID` | varchar | 20 | İletişim listesi |
| `COMMUNICATION_EVENT_ID` | varchar | 20 | Görüşme |
| `CONTACT_MECH_ID` | varchar | 20 | İletişim bilgisi |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `MESSAGE_ID` | varchar | 255 | E-posta ileti kimliği |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `CHANGE_BY_USER_LOGIN_ID` | varchar | 255 | Değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONTACT_LIST_ID` | [`CONTACT_LIST`](#contact_list) | CONTACT_LIST_ID ile eşleşir |
| `COMMUNICATION_EVENT_ID` | [`COMMUNICATION_EVENT`](02-iletisim.md#communication_event) | COMMUNICATION_EVENT_ID ile eşleşir |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | CONTACT_MECH_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `CHANGE_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |

## WEB_SITE_CONTACT_LIST

Web sitesinin iletişim listeleri

**Birincil anahtar:** `WEB_SITE_ID + CONTACT_LIST_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WEB_SITE_ID` | varchar | 20 | Web sitesi |
| `CONTACT_LIST_ID` | varchar | 20 | İletişim listesi |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `WEB_SITE_ID` | [`WEB_SITE`](24-sistem.md#web_site) | WEB_SITE_ID ile eşleşir |
| `CONTACT_LIST_ID` | [`CONTACT_LIST`](#contact_list) | CONTACT_LIST_ID ile eşleşir |

## SEGMENT_GROUP

Müşteri segmentleri

**Birincil anahtar:** `SEGMENT_GROUP_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SEGMENT_GROUP_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `SEGMENT_GROUP_TYPE_ID` | varchar | 20 | Müşteri segmenti türü |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `PRODUCT_STORE_ID` | varchar | 20 | Mağaza |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SEGMENT_GROUP_TYPE_ID` | [`SEGMENT_GROUP_TYPE`](#segment_group_type) | SEGMENT_GROUP_TYPE_ID ile eşleşir |
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](07-magaza.md#product_store) | PRODUCT_STORE_ID ile eşleşir |

## SEGMENT_GROUP_TYPE

Müşteri segmenti türleri

**Birincil anahtar:** `SEGMENT_GROUP_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SEGMENT_GROUP_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## SEGMENT_GROUP_ROLE

Müşteri segmenti ile ilgili kişiler ve rolleri

**Birincil anahtar:** `SEGMENT_GROUP_ID + PARTY_ID + ROLE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SEGMENT_GROUP_ID` | varchar | 20 | Müşteri segmenti |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SEGMENT_GROUP_ID` | [`SEGMENT_GROUP`](#segment_group) | SEGMENT_GROUP_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |

## SEGMENT_GROUP_CLASSIFICATION

Segmentteki sınıflar

**Birincil anahtar:** `SEGMENT_GROUP_ID + PARTY_CLASSIFICATION_GROUP_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SEGMENT_GROUP_ID` | varchar | 20 | Müşteri segmenti |
| `PARTY_CLASSIFICATION_GROUP_ID` | varchar | 20 | Sınıf grubu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SEGMENT_GROUP_ID` | [`SEGMENT_GROUP`](#segment_group) | SEGMENT_GROUP_ID ile eşleşir |
| `PARTY_CLASSIFICATION_GROUP_ID` | [`PARTY_CLASSIFICATION_GROUP`](01-kisi.md#party_classification_group) | PARTY_CLASSIFICATION_GROUP_ID ile eşleşir |

## SEGMENT_GROUP_GEO

Segmentteki bölgeler

**Birincil anahtar:** `SEGMENT_GROUP_ID + GEO_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SEGMENT_GROUP_ID` | varchar | 20 | Müşteri segmenti |
| `GEO_ID` | varchar | 20 | Bölge |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SEGMENT_GROUP_ID` | [`SEGMENT_GROUP`](#segment_group) | SEGMENT_GROUP_ID ile eşleşir |
| `GEO_ID` | [`GEO`](23-ortak.md#geo) | GEO_ID ile eşleşir |

## TRACKING_CODE

Reklam izleme kodları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `TRACKING_CODE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TRACKING_CODE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `TRACKING_CODE_TYPE_ID` | varchar | 20 | İzleme kodu türü |
| `MARKETING_CAMPAIGN_ID` | varchar | 20 | Pazarlama kampanyası |
| `PROD_CATALOG_ID` | varchar | 20 | Katalog |
| `COMMENTS` | varchar | 255 | Yorum |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `GROUP_ID` | varchar | 20 | Grup kodu |
| `CREATED_DATE` | timestamptz |  | Oluşturma tarihi |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Oluşturan kullanıcı |
| `LAST_MODIFIED_DATE` | timestamptz |  | Son değişiklik tarihi |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `MARKETING_CAMPAIGN_ID` | [`MARKETING_CAMPAIGN`](#marketing_campaign) | MARKETING_CAMPAIGN_ID ile eşleşir |
| `TRACKING_CODE_TYPE_ID` | [`TRACKING_CODE_TYPE`](#tracking_code_type) | TRACKING_CODE_TYPE_ID ile eşleşir |

## TRACKING_CODE_TYPE

İzleme kodu türleri

**Birincil anahtar:** `TRACKING_CODE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TRACKING_CODE_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## TRACKING_CODE_ORDER

İzleme kodundan gelen siparişler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `ORDER_ID + TRACKING_CODE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Sipariş |
| `TRACKING_CODE_TYPE_ID` | varchar | 20 | İzleme kodu türü |
| `TRACKING_CODE_ID` | varchar | 20 | İzleme kodu |
| `IS_BILLABLE` | char | 1 | Faturalanabilir mi? (`Y`, `N`) |
| `HAS_EXPORTED` | char | 1 | Dışa aktarıldı mı? (`Y`, `N`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](10-siparis.md#order_header) | ORDER_ID ile eşleşir |
| `TRACKING_CODE_ID` | [`TRACKING_CODE`](#tracking_code) | TRACKING_CODE_ID ile eşleşir |
| `TRACKING_CODE_TYPE_ID` | [`TRACKING_CODE_TYPE`](#tracking_code_type) | TRACKING_CODE_TYPE_ID ile eşleşir |

## TRACKING_CODE_ORDER_RETURN

İzleme kodundan gelen siparişlerin iadeleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `RETURN_ID + ORDER_ID + TRACKING_CODE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RETURN_ID` | varchar | 20 | İade |
| `ORDER_ID` | varchar | 20 | Sipariş |
| `TRACKING_CODE_TYPE_ID` | varchar | 20 | İzleme kodu türü |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Sipariş satır numarası |
| `TRACKING_CODE_ID` | varchar | 20 | İzleme kodu |
| `IS_BILLABLE` | char | 1 | Faturalanabilir mi? (`Y`, `N`) |
| `HAS_EXPORTED` | char | 1 | Dışa aktarıldı mı? (`Y`, `N`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `RETURN_ID` | [`RETURN_HEADER`](12-iade.md#return_header) | RETURN_ID ile eşleşir |
| `ORDER_ID` | [`ORDER_HEADER`](10-siparis.md#order_header) | ORDER_ID ile eşleşir |
| `TRACKING_CODE_ID` | [`TRACKING_CODE`](#tracking_code) | TRACKING_CODE_ID ile eşleşir |
| `TRACKING_CODE_TYPE_ID` | [`TRACKING_CODE_TYPE`](#tracking_code_type) | TRACKING_CODE_TYPE_ID ile eşleşir |

## TRACKING_CODE_VISIT

İzleme kodundan gelen ziyaretler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `TRACKING_CODE_ID + VISIT_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TRACKING_CODE_ID` | varchar | 20 | İzleme kodu |
| `VISIT_ID` | varchar | 20 | Ziyaret |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TRACKING_CODE_ID` | [`TRACKING_CODE`](#tracking_code) | TRACKING_CODE_ID ile eşleşir |

## SALES_OPPORTUNITY

Satış fırsatları

**Birincil anahtar:** `SALES_OPPORTUNITY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SALES_OPPORTUNITY_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `OPPORTUNITY_NAME` | varchar | 100 | Fırsat adı |
| `DESCRIPTION` | text |  | Açıklama |
| `NEXT_STEP` | text |  | Sonraki adım |
| `NEXT_STEP_DATE` | timestamptz |  | Sonraki adımın tarihi |
| `ESTIMATED_AMOUNT` | numeric | 18,2 | Tahmini tutar |
| `ESTIMATED_PROBABILITY` | numeric | 18,6 | Tahmini olasılık |
| `CURRENCY_UOM_ID` | varchar | 20 | Para birimi |
| `MARKETING_CAMPAIGN_ID` | varchar | 20 | Pazarlama kampanyası |
| `DATA_SOURCE_ID` | varchar | 20 | Veri kaynağı tanımı |
| `ESTIMATED_CLOSE_DATE` | timestamptz |  | Tahmini kapanış tarihi |
| `OPPORTUNITY_STAGE_ID` | varchar | 20 | Fırsat aşaması |
| `TYPE_ENUM_ID` | varchar | 20 | Tür |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Oluşturan kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `OPPORTUNITY_STAGE_ID` | [`SALES_OPPORTUNITY_STAGE`](#sales_opportunity_stage) | OPPORTUNITY_STAGE_ID ile eşleşir |
| `TYPE_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | ENUM_ID ile eşleşir |
| `MARKETING_CAMPAIGN_ID` | [`MARKETING_CAMPAIGN`](#marketing_campaign) | MARKETING_CAMPAIGN_ID ile eşleşir |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |
| `DATA_SOURCE_ID` | [`DATA_SOURCE`](23-ortak.md#data_source) | DATA_SOURCE_ID ile eşleşir |

## SALES_OPPORTUNITY_ROLE

Satış fırsatı ile ilgili kişiler ve rolleri

**Birincil anahtar:** `SALES_OPPORTUNITY_ID + PARTY_ID + ROLE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SALES_OPPORTUNITY_ID` | varchar | 20 | Satış fırsatı |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SALES_OPPORTUNITY_ID` | [`SALES_OPPORTUNITY`](#sales_opportunity) | SALES_OPPORTUNITY_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |

## SALES_OPPORTUNITY_HISTORY

Satış fırsatı değişiklik geçmişi

**Birincil anahtar:** `SALES_OPPORTUNITY_HISTORY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SALES_OPPORTUNITY_HISTORY_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `SALES_OPPORTUNITY_ID` | varchar | 20 | Satış fırsatı |
| `DESCRIPTION` | text |  | Açıklama |
| `NEXT_STEP` | text |  | Sonraki adım |
| `ESTIMATED_AMOUNT` | numeric | 18,2 | Tahmini tutar |
| `ESTIMATED_PROBABILITY` | numeric | 18,6 | Tahmini olasılık |
| `CURRENCY_UOM_ID` | varchar | 20 | Para birimi |
| `ESTIMATED_CLOSE_DATE` | timestamptz |  | Tahmini kapanış tarihi |
| `OPPORTUNITY_STAGE_ID` | varchar | 20 | Fırsat aşaması |
| `CHANGE_NOTE` | text |  | Değişiklik notu |
| `MODIFIED_BY_USER_LOGIN` | varchar | 255 | Değiştiren kullanıcı |
| `MODIFIED_TIMESTAMP` | timestamptz |  | Değişiklik zamanı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `OPPORTUNITY_STAGE_ID` | [`SALES_OPPORTUNITY_STAGE`](#sales_opportunity_stage) | OPPORTUNITY_STAGE_ID ile eşleşir |
| `SALES_OPPORTUNITY_ID` | [`SALES_OPPORTUNITY`](#sales_opportunity) | SALES_OPPORTUNITY_ID ile eşleşir |
| `MODIFIED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |

## SALES_OPPORTUNITY_STAGE

Satış fırsatı aşamaları

**Birincil anahtar:** `OPPORTUNITY_STAGE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OPPORTUNITY_STAGE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `DEFAULT_PROBABILITY` | numeric | 18,6 | Varsayılan olasılık |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |

## SALES_OPPORTUNITY_WORK_EFFORT

Satış fırsatına bağlı işler

**Birincil anahtar:** `SALES_OPPORTUNITY_ID + WORK_EFFORT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SALES_OPPORTUNITY_ID` | varchar | 20 | Satış fırsatı |
| `WORK_EFFORT_ID` | varchar | 20 | İş |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SALES_OPPORTUNITY_ID` | [`SALES_OPPORTUNITY`](#sales_opportunity) | SALES_OPPORTUNITY_ID ile eşleşir |
| `WORK_EFFORT_ID` | [`WORK_EFFORT`](19-is.md#work_effort) | WORK_EFFORT_ID ile eşleşir |

## SALES_OPPORTUNITY_QUOTE

Satış fırsatına bağlı teklifler

**Birincil anahtar:** `SALES_OPPORTUNITY_ID + QUOTE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SALES_OPPORTUNITY_ID` | varchar | 20 | Satış fırsatı |
| `QUOTE_ID` | varchar | 20 | Teklif |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SALES_OPPORTUNITY_ID` | [`SALES_OPPORTUNITY`](#sales_opportunity) | SALES_OPPORTUNITY_ID ile eşleşir |
| `QUOTE_ID` | [`QUOTE`](11-teklif.md#quote) | QUOTE_ID ile eşleşir |

## SALES_OPPORTUNITY_COMPETITOR

Satış fırsatındaki rakipler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `SALES_OPPORTUNITY_ID + COMPETITOR_PARTY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SALES_OPPORTUNITY_ID` | varchar | 20 | Satış fırsatı |
| `COMPETITOR_PARTY_ID` | varchar | 20 | Rakip |
| `STRENGTHS` | text |  | Güçlü yönler |
| `WEAKNESSES` | text |  | Zayıf yönler |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SALES_OPPORTUNITY_ID` | [`SALES_OPPORTUNITY`](#sales_opportunity) | SALES_OPPORTUNITY_ID ile eşleşir |

## SALES_OPPORTUNITY_TRCK_CODE

Satış fırsatının izleme kodları

**Birincil anahtar:** `SALES_OPPORTUNITY_ID + TRACKING_CODE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SALES_OPPORTUNITY_ID` | varchar | 20 | Satış fırsatı |
| `TRACKING_CODE_ID` | varchar | 20 | İzleme kodu |
| `RECEIVED_DATE` | timestamptz |  | Alınma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SALES_OPPORTUNITY_ID` | [`SALES_OPPORTUNITY`](#sales_opportunity) | SALES_OPPORTUNITY_ID ile eşleşir |

## SALES_FORECAST

Satış tahminleri

**Birincil anahtar:** `SALES_FORECAST_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SALES_FORECAST_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_SALES_FORECAST_ID` | varchar | 20 | Üst satış tahmini |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Şirketin kodu (muhasebesi tutulan kuruluş) |
| `INTERNAL_PARTY_ID` | varchar | 20 | İç kuruluş veya temsilci |
| `CUSTOM_TIME_PERIOD_ID` | varchar | 20 | Mali dönem |
| `CURRENCY_UOM_ID` | varchar | 20 | Para birimi |
| `QUOTA_AMOUNT` | numeric | 18,2 | Kota tutarı |
| `FORECAST_AMOUNT` | numeric | 18,2 | Tahmin tutarı |
| `BEST_CASE_AMOUNT` | numeric | 18,2 | En iyi durum tutarı |
| `CLOSED_AMOUNT` | numeric | 18,2 | Kapanan tutar |
| `PERCENT_OF_QUOTA_FORECAST` | numeric | 18,6 | Tahminin kotaya oranı |
| `PERCENT_OF_QUOTA_CLOSED` | numeric | 18,6 | Kapananın kotaya oranı |
| `PIPELINE_AMOUNT` | numeric | 18,2 | Bekleyen fırsat tutarı |
| `CREATED_BY_USER_LOGIN_ID` | varchar | 255 | Oluşturan kullanıcı |
| `MODIFIED_BY_USER_LOGIN_ID` | varchar | 255 | Değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `INTERNAL_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `CUSTOM_TIME_PERIOD_ID` | [`CUSTOM_TIME_PERIOD`](23-ortak.md#custom_time_period) | CUSTOM_TIME_PERIOD_ID ile eşleşir |
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `CREATED_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |
| `MODIFIED_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |

## SALES_FORECAST_DETAIL

Satış tahmini ayrıntıları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `SALES_FORECAST_ID + SALES_FORECAST_DETAIL_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SALES_FORECAST_ID` | varchar | 20 | Satış tahmini |
| `AMOUNT` | numeric | 18,2 | Tutar |
| `QUANTITY_UOM_ID` | varchar | 20 | Miktar birimi |
| `QUANTITY` | numeric | 18,6 | Miktar |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Ürün kategorisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SALES_FORECAST_ID` | [`SALES_FORECAST`](#sales_forecast) | SALES_FORECAST_ID ile eşleşir |
| `QUANTITY_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](05-kategori.md#product_category) | PRODUCT_CATEGORY_ID ile eşleşir |

## SALES_FORECAST_HISTORY

Satış tahmini değişiklik geçmişi

**Birincil anahtar:** `SALES_FORECAST_HISTORY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SALES_FORECAST_HISTORY_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `SALES_FORECAST_ID` | varchar | 20 | Satış tahmini |
| `PARENT_SALES_FORECAST_ID` | varchar | 20 | Üst satış tahmini |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Şirketin kodu (muhasebesi tutulan kuruluş) |
| `INTERNAL_PARTY_ID` | varchar | 20 | İç kuruluş veya temsilci |
| `CUSTOM_TIME_PERIOD_ID` | varchar | 20 | Mali dönem |
| `CURRENCY_UOM_ID` | varchar | 20 | Para birimi |
| `QUOTA_AMOUNT` | numeric | 18,2 | Kota tutarı |
| `FORECAST_AMOUNT` | numeric | 18,2 | Tahmin tutarı |
| `BEST_CASE_AMOUNT` | numeric | 18,2 | En iyi durum tutarı |
| `CLOSED_AMOUNT` | numeric | 18,2 | Kapanan tutar |
| `PERCENT_OF_QUOTA_FORECAST` | numeric | 18,6 | Tahminin kotaya oranı |
| `PERCENT_OF_QUOTA_CLOSED` | numeric | 18,6 | Kapananın kotaya oranı |
| `CHANGE_NOTE` | text |  | Değişiklik notu |
| `MODIFIED_BY_USER_LOGIN_ID` | varchar | 255 | Değiştiren kullanıcı |
| `MODIFIED_TIMESTAMP` | timestamptz |  | Değişiklik zamanı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SALES_FORECAST_ID` | [`SALES_FORECAST`](#sales_forecast) | SALES_FORECAST_ID ile eşleşir |
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `INTERNAL_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `CUSTOM_TIME_PERIOD_ID` | [`CUSTOM_TIME_PERIOD`](23-ortak.md#custom_time_period) | CUSTOM_TIME_PERIOD_ID ile eşleşir |
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `MODIFIED_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |
