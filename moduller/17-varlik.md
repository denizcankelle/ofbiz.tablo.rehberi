# Duran Varlık Modülü

[← Ana sayfa](../README.md) · 22 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`FIXED_ASSET`](#fixed_asset) | Duran varlıklar, makineler, araçlar | 22 |
| [`FIXED_ASSET_TYPE_ATTR`](#fixed_asset_type_attr) | Duran varlık türünün ek özellikleri | 3 |
| [`FIXED_ASSET_TYPE`](#fixed_asset_type) | Duran varlık türleri | 4 |
| [`FIXED_ASSET_ATTRIBUTE`](#fixed_asset_attribute) | Duran varlık kaydının ek özellikleri | 4 |
| [`FIXED_ASSET_DEP_METHOD`](#fixed_asset_dep_method) | Amortisman yöntemleri | 3 |
| [`FIXED_ASSET_GEO_POINT`](#fixed_asset_geo_point) | Duran varlığın konum kayıtları | 4 |
| [`FIXED_ASSET_IDENT`](#fixed_asset_ident) | Duran varlığın kimlik numaraları | 3 |
| [`FIXED_ASSET_IDENT_TYPE`](#fixed_asset_ident_type) | Duran varlık kimlik türleri | 2 |
| [`FIXED_ASSET_MAINT`](#fixed_asset_maint) | Duran varlık bakımları | 9 |
| [`FIXED_ASSET_MAINT_ORDER`](#fixed_asset_maint_order) | Bakım için verilen siparişler | 4 |
| [`FIXED_ASSET_METER`](#fixed_asset_meter) | Duran varlık sayaç okumaları | 6 |
| [`FIXED_ASSET_PRODUCT`](#fixed_asset_product) | Duran varlıkla ilgili ürünler | 9 |
| [`FIXED_ASSET_TYPE_GL_ACCOUNT`](#fixed_asset_type_gl_account) | Duran varlık türünün muhasebe hesapları | 8 |
| [`FIXED_ASSET_REGISTRATION`](#fixed_asset_registration) | Duran varlığın tescil kayıtları | 6 |
| [`FIXED_ASSET_STD_COST`](#fixed_asset_std_cost) | Duran varlığın standart maliyeti | 6 |
| [`PARTY_FIXED_ASSET_ASSIGNMENT`](#party_fixed_asset_assignment) | Duran varlık zimmetleri | 8 |
| [`ACCOMMODATION_CLASS`](#accommodation_class) | Konaklama sınıfları | 3 |
| [`ACCOMMODATION_MAP`](#accommodation_map) | Konaklama yerleşim planları | 5 |
| [`ACCOMMODATION_MAP_TYPE`](#accommodation_map_type) | Konaklama planı türleri | 2 |
| [`ACCOMMODATION_SPOT`](#accommodation_spot) | Konaklama yerleri | 5 |
| [`FIXED_ASSET_PRODUCT_TYPE`](#fixed_asset_product_type) | Duran varlık ile ürün ilişkisi türleri | 2 |
| [`FIXED_ASSET_STD_COST_TYPE`](#fixed_asset_std_cost_type) | Duran varlık standart maliyet türleri | 4 |

## FIXED_ASSET

Duran varlıklar, makineler, araçlar

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `FIXED_ASSET_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIXED_ASSET_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `FIXED_ASSET_TYPE_ID` | varchar | 20 | Duran varlık türü |
| `PARENT_FIXED_ASSET_ID` | varchar | 20 | Üst duran varlık |
| `INSTANCE_OF_PRODUCT_ID` | varchar | 20 | Ürün karşılığı |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `FIXED_ASSET_NAME` | varchar | 100 | Duran varlık adı |
| `ACQUIRE_ORDER_ID` | varchar | 20 | Satınalma siparişi |
| `DATE_ACQUIRED` | timestamptz |  | Alış tarihi |
| `DATE_LAST_SERVICED` | timestamptz |  | Son bakım tarihi |
| `DATE_NEXT_SERVICE` | timestamptz |  | Sonraki bakım tarihi |
| `EXPECTED_END_OF_LIFE` | date |  | Beklenen ömür bitişi |
| `ACTUAL_END_OF_LIFE` | date |  | Gerçek ömür bitişi |
| `PRODUCTION_CAPACITY` | numeric | 18,6 | Üretim kapasitesi |
| `UOM_ID` | varchar | 20 | Ölçü birimi |
| `CALENDAR_ID` | varchar | 20 | Üretim takvimi |
| `SERIAL_NUMBER` | varchar | 255 | Seri numarası |
| `LOCATED_AT_FACILITY_ID` | varchar | 20 | Bulunduğu tesis |
| `SALVAGE_VALUE` | numeric | 18,2 | Hurda değeri |
| `DEPRECIATION` | numeric | 18,2 | Birikmiş amortisman |
| `PURCHASE_COST` | numeric | 18,2 | Alış maliyeti |
| `PURCHASE_COST_UOM_ID` | varchar | 20 | Alış maliyetinin para birimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FIXED_ASSET_TYPE_ID` | [`FIXED_ASSET_TYPE`](#fixed_asset_type) | FIXED_ASSET_TYPE_ID ile eşleşir |
| `INSTANCE_OF_PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |
| `ACQUIRE_ORDER_ID` | [`ORDER_HEADER`](10-siparis.md#order_header) | ORDER_ID ile eşleşir |
| `UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `CALENDAR_ID` | [`TECH_DATA_CALENDAR`](18-uretim.md#tech_data_calendar) | CALENDAR_ID ile eşleşir |
| `LOCATED_AT_FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | FACILITY_ID ile eşleşir |

## FIXED_ASSET_TYPE_ATTR

Duran varlık türünün ek özellikleri

**Birincil anahtar:** `FIXED_ASSET_TYPE_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIXED_ASSET_TYPE_ID` | varchar | 20 | Duran varlık türü |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FIXED_ASSET_TYPE_ID` | [`FIXED_ASSET_TYPE`](#fixed_asset_type) | FIXED_ASSET_TYPE_ID ile eşleşir |

## FIXED_ASSET_TYPE

Duran varlık türleri

**Birincil anahtar:** `FIXED_ASSET_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIXED_ASSET_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## FIXED_ASSET_ATTRIBUTE

Duran varlık kaydının ek özellikleri

**Birincil anahtar:** `FIXED_ASSET_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIXED_ASSET_ID` | varchar | 20 | Duran varlık |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |
| `ATTR_DESCRIPTION` | varchar | 255 | Özellik açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](#fixed_asset) | FIXED_ASSET_ID ile eşleşir |

## FIXED_ASSET_DEP_METHOD

Amortisman yöntemleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `DEPRECIATION_CUSTOM_METHOD_ID + FIXED_ASSET_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIXED_ASSET_ID` | varchar | 20 | Duran varlık |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](#fixed_asset) | FIXED_ASSET_ID ile eşleşir |

## FIXED_ASSET_GEO_POINT

Duran varlığın konum kayıtları

**Birincil anahtar:** `FIXED_ASSET_ID + GEO_POINT_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIXED_ASSET_ID` | varchar | 20 | Duran varlık |
| `GEO_POINT_ID` | varchar | 20 | Konum |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](#fixed_asset) | FIXED_ASSET_ID ile eşleşir |
| `GEO_POINT_ID` | [`GEO_POINT`](23-ortak.md#geo_point) | GEO_POINT_ID ile eşleşir |

## FIXED_ASSET_IDENT

Duran varlığın kimlik numaraları

**Birincil anahtar:** `FIXED_ASSET_ID + FIXED_ASSET_IDENT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIXED_ASSET_ID` | varchar | 20 | Duran varlık |
| `FIXED_ASSET_IDENT_TYPE_ID` | varchar | 20 | Tür kodu |
| `ID_VALUE` | varchar | 255 | Kod değeri (barkod, vergi numarası) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](#fixed_asset) | FIXED_ASSET_ID ile eşleşir |
| `FIXED_ASSET_IDENT_TYPE_ID` | [`FIXED_ASSET_IDENT_TYPE`](#fixed_asset_ident_type) | FIXED_ASSET_IDENT_TYPE_ID ile eşleşir |

## FIXED_ASSET_IDENT_TYPE

Duran varlık kimlik türleri

**Birincil anahtar:** `FIXED_ASSET_IDENT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIXED_ASSET_IDENT_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## FIXED_ASSET_MAINT

Duran varlık bakımları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `FIXED_ASSET_ID + MAINT_HIST_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIXED_ASSET_ID` | varchar | 20 | Duran varlık |
| `MAINT_HIST_SEQ_ID` | varchar | 20 | Bakım numarası |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `PRODUCT_MAINT_TYPE_ID` | varchar | 20 | Bakım türü |
| `PRODUCT_MAINT_SEQ_ID` | varchar | 20 | Bakım planı sıra numarası |
| `SCHEDULE_WORK_EFFORT_ID` | varchar | 20 | Planlanan iş |
| `INTERVAL_QUANTITY` | numeric | 18,6 | Bakım aralığı |
| `INTERVAL_UOM_ID` | varchar | 20 | Aralığın birimi |
| `PURCHASE_ORDER_ID` | varchar | 20 | Satınalma siparişi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](#fixed_asset) | FIXED_ASSET_ID ile eşleşir |
| `PRODUCT_MAINT_TYPE_ID` | [`PRODUCT_MAINT_TYPE`](04-urun.md#product_maint_type) | PRODUCT_MAINT_TYPE_ID ile eşleşir |
| `SCHEDULE_WORK_EFFORT_ID` | [`WORK_EFFORT`](19-is.md#work_effort) | WORK_EFFORT_ID ile eşleşir |
| `INTERVAL_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `PURCHASE_ORDER_ID` | [`ORDER_HEADER`](10-siparis.md#order_header) | ORDER_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |

## FIXED_ASSET_MAINT_ORDER

Bakım için verilen siparişler

**Birincil anahtar:** `FIXED_ASSET_ID + MAINT_HIST_SEQ_ID + ORDER_ID + ORDER_ITEM_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIXED_ASSET_ID` | varchar | 20 | Duran varlık |
| `MAINT_HIST_SEQ_ID` | varchar | 20 | Bakım numarası |
| `ORDER_ID` | varchar | 20 | Sipariş |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Sipariş satır numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](#fixed_asset) | FIXED_ASSET_ID ile eşleşir |
| `ORDER_ID` | [`ORDER_HEADER`](10-siparis.md#order_header) | ORDER_ID ile eşleşir |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](10-siparis.md#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID birlikte eşleşir |

## FIXED_ASSET_METER

Duran varlık sayaç okumaları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `FIXED_ASSET_ID + PRODUCT_METER_TYPE_ID + READING_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIXED_ASSET_ID` | varchar | 20 | Duran varlık |
| `PRODUCT_METER_TYPE_ID` | varchar | 20 | Sayaç türü |
| `READING_DATE` | timestamptz |  | Okuma tarihi |
| `METER_VALUE` | numeric | 18,6 | Sayaç değeri |
| `MAINT_HIST_SEQ_ID` | varchar | 20 | Bakım numarası |
| `WORK_EFFORT_ID` | varchar | 20 | İş |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `MAINT_HIST_SEQ_ID` | [`FIXED_ASSET_MAINT`](#fixed_asset_maint) | FIXED_ASSET_ID, MAINT_HIST_SEQ_ID birlikte eşleşir |
| `PRODUCT_METER_TYPE_ID` | [`PRODUCT_METER_TYPE`](04-urun.md#product_meter_type) | PRODUCT_METER_TYPE_ID ile eşleşir |

## FIXED_ASSET_PRODUCT

Duran varlıkla ilgili ürünler

**Birincil anahtar:** `FIXED_ASSET_ID + PRODUCT_ID + FIXED_ASSET_PRODUCT_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIXED_ASSET_ID` | varchar | 20 | Duran varlık |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `FIXED_ASSET_PRODUCT_TYPE_ID` | varchar | 20 | Tür kodu |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `COMMENTS` | varchar | 255 | Yorum |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |
| `QUANTITY` | numeric | 18,6 | Miktar |
| `QUANTITY_UOM_ID` | varchar | 20 | Miktar birimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](#fixed_asset) | FIXED_ASSET_ID ile eşleşir |
| `FIXED_ASSET_PRODUCT_TYPE_ID` | [`FIXED_ASSET_PRODUCT_TYPE`](#fixed_asset_product_type) | FIXED_ASSET_PRODUCT_TYPE_ID ile eşleşir |
| `QUANTITY_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |

## FIXED_ASSET_TYPE_GL_ACCOUNT

Duran varlık türünün muhasebe hesapları

**Birincil anahtar:** `FIXED_ASSET_TYPE_ID + FIXED_ASSET_ID + ORGANIZATION_PARTY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIXED_ASSET_TYPE_ID` | varchar | 20 | Duran varlık türü |
| `FIXED_ASSET_ID` | varchar | 20 | Duran varlık |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Şirketin kodu (muhasebesi tutulan kuruluş) |
| `ASSET_GL_ACCOUNT_ID` | varchar | 20 | Varlık hesabı |
| `ACC_DEP_GL_ACCOUNT_ID` | varchar | 20 | Birikmiş amortisman hesabı |
| `DEP_GL_ACCOUNT_ID` | varchar | 20 | Amortisman gideri hesabı |
| `PROFIT_GL_ACCOUNT_ID` | varchar | 20 | Satış kârı hesabı |
| `LOSS_GL_ACCOUNT_ID` | varchar | 20 | Satış zararı hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FIXED_ASSET_TYPE_ID` | [`FIXED_ASSET_TYPE`](#fixed_asset_type) | FIXED_ASSET_TYPE_ID ile eşleşir |
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](#fixed_asset) | FIXED_ASSET_ID ile eşleşir |
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ASSET_GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | GL_ACCOUNT_ID ile eşleşir |
| `ACC_DEP_GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | GL_ACCOUNT_ID ile eşleşir |
| `DEP_GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | GL_ACCOUNT_ID ile eşleşir |
| `PROFIT_GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | GL_ACCOUNT_ID ile eşleşir |
| `LOSS_GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | GL_ACCOUNT_ID ile eşleşir |

## FIXED_ASSET_REGISTRATION

Duran varlığın tescil kayıtları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `FIXED_ASSET_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIXED_ASSET_ID` | varchar | 20 | Duran varlık |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `REGISTRATION_DATE` | timestamptz |  | Tescil tarihi |
| `REGISTRATION_NUMBER` | varchar | 255 | Tescil numarası |
| `LICENSE_NUMBER` | varchar | 255 | Ruhsat (plaka) numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](#fixed_asset) | FIXED_ASSET_ID ile eşleşir |

## FIXED_ASSET_STD_COST

Duran varlığın standart maliyeti

**Birincil anahtar:** `FIXED_ASSET_ID + FIXED_ASSET_STD_COST_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIXED_ASSET_ID` | varchar | 20 | Duran varlık |
| `FIXED_ASSET_STD_COST_TYPE_ID` | varchar | 20 | Tür kodu |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `AMOUNT_UOM_ID` | varchar | 20 | Tutarın para birimi |
| `AMOUNT` | numeric | 18,2 | Tutar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](#fixed_asset) | FIXED_ASSET_ID ile eşleşir |
| `FIXED_ASSET_STD_COST_TYPE_ID` | [`FIXED_ASSET_STD_COST_TYPE`](#fixed_asset_std_cost_type) | FIXED_ASSET_STD_COST_TYPE_ID ile eşleşir |
| `AMOUNT_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |

## PARTY_FIXED_ASSET_ASSIGNMENT

Duran varlık zimmetleri

**Birincil anahtar:** `PARTY_ID + ROLE_TYPE_ID + FIXED_ASSET_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `FIXED_ASSET_ID` | varchar | 20 | Duran varlık |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `ALLOCATED_DATE` | timestamptz |  | Zimmet tarihi |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `COMMENTS` | varchar | 255 | Yorum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](#fixed_asset) | FIXED_ASSET_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |

## ACCOMMODATION_CLASS

Konaklama sınıfları

**Birincil anahtar:** `ACCOMMODATION_CLASS_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ACCOMMODATION_CLASS_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_CLASS_ID` | varchar | 20 | Üst sınıf |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## ACCOMMODATION_MAP

Konaklama yerleşim planları

**Birincil anahtar:** `ACCOMMODATION_MAP_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ACCOMMODATION_MAP_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `ACCOMMODATION_CLASS_ID` | varchar | 20 | Konaklama sınıfı |
| `FIXED_ASSET_ID` | varchar | 20 | Duran varlık |
| `ACCOMMODATION_MAP_TYPE_ID` | varchar | 20 | Konaklama planı türü |
| `NUMBER_OF_SPACES` | numeric | 20,0 | Yer sayısı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ACCOMMODATION_CLASS_ID` | [`ACCOMMODATION_CLASS`](#accommodation_class) | ACCOMMODATION_CLASS_ID ile eşleşir |
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](#fixed_asset) | FIXED_ASSET_ID ile eşleşir |
| `ACCOMMODATION_MAP_TYPE_ID` | [`ACCOMMODATION_MAP_TYPE`](#accommodation_map_type) | ACCOMMODATION_MAP_TYPE_ID ile eşleşir |

## ACCOMMODATION_MAP_TYPE

Konaklama planı türleri

**Birincil anahtar:** `ACCOMMODATION_MAP_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ACCOMMODATION_MAP_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## ACCOMMODATION_SPOT

Konaklama yerleri

**Birincil anahtar:** `ACCOMMODATION_SPOT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ACCOMMODATION_SPOT_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `ACCOMMODATION_CLASS_ID` | varchar | 20 | Konaklama sınıfı |
| `FIXED_ASSET_ID` | varchar | 20 | Duran varlık |
| `NUMBER_OF_SPACES` | numeric | 20,0 | Yer sayısı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ACCOMMODATION_CLASS_ID` | [`ACCOMMODATION_CLASS`](#accommodation_class) | ACCOMMODATION_CLASS_ID ile eşleşir |
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](#fixed_asset) | FIXED_ASSET_ID ile eşleşir |

## FIXED_ASSET_PRODUCT_TYPE

Duran varlık ile ürün ilişkisi türleri

**Birincil anahtar:** `FIXED_ASSET_PRODUCT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIXED_ASSET_PRODUCT_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## FIXED_ASSET_STD_COST_TYPE

Duran varlık standart maliyet türleri

**Birincil anahtar:** `FIXED_ASSET_STD_COST_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIXED_ASSET_STD_COST_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
