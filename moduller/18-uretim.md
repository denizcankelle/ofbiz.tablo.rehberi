# Üretim ve Maliyet Modülü

[← Ana sayfa](../README.md) · 14 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`PRODUCT_MANUFACTURING_RULE`](#product_manufacturing_rule) | Üretimde malzeme değiştirme kuralları | 10 |
| [`TECH_DATA_CALENDAR`](#tech_data_calendar) | Üretim takvimleri | 3 |
| [`TECH_DATA_CALENDAR_WEEK`](#tech_data_calendar_week) | Haftalık çalışma saatleri | 16 |
| [`TECH_DATA_CALENDAR_EXC_DAY`](#tech_data_calendar_exc_day) | Takvimdeki istisna günler | 5 |
| [`TECH_DATA_CALENDAR_EXC_WEEK`](#tech_data_calendar_exc_week) | Takvimdeki istisna haftalar | 4 |
| [`MRP_EVENT`](#mrp_event) | Malzeme ihtiyaç planlama (MRP) sonuçları | 9 |
| [`MRP_RUN_LOG`](#mrp_run_log) | MRP çalıştırma kayıtları | 16 |
| [`COST_COMPONENT`](#cost_component) | Maliyet bileşenleri | 13 |
| [`COST_COMPONENT_TYPE_ATTR`](#cost_component_type_attr) | Maliyet bileşeni türünün ek özellikleri | 3 |
| [`COST_COMPONENT_TYPE`](#cost_component_type) | Maliyet bileşeni türleri | 4 |
| [`COST_COMPONENT_ATTRIBUTE`](#cost_component_attribute) | Maliyet bileşeni kaydının ek özellikleri | 4 |
| [`COST_COMPONENT_CALC`](#cost_component_calc) | Maliyet hesaplama yöntemleri | 5 |
| [`PRODUCT_COST_COMPONENT_CALC`](#product_cost_component_calc) | Ürünün maliyet hesapları | 6 |
| [`MRP_EVENT_TYPE`](#mrp_event_type) | MRP kaydı türleri | 2 |

## PRODUCT_MANUFACTURING_RULE

Üretimde malzeme değiştirme kuralları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `RULE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RULE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `PRODUCT_ID_FOR` | varchar | 20 | Kuralın geçerli olduğu ürün |
| `PRODUCT_ID_IN` | varchar | 20 | Değiştirilecek malzeme |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `PRODUCT_ID_IN_SUBST` | varchar | 20 | Yerine geçen malzeme |
| `RULE_OPERATOR` | varchar | 20 | Kural işleci |
| `QUANTITY` | float8 |  | Miktar |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `PRODUCT_ID_FOR` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `PRODUCT_ID_IN` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `PRODUCT_ID_IN_SUBST` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |

## TECH_DATA_CALENDAR

Üretim takvimleri

**Birincil anahtar:** `CALENDAR_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CALENDAR_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `CALENDAR_WEEK_ID` | varchar | 20 | Haftalık çalışma düzeni |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CALENDAR_WEEK_ID` | [`TECH_DATA_CALENDAR_WEEK`](#tech_data_calendar_week) | CALENDAR_WEEK_ID ile eşleşir |

## TECH_DATA_CALENDAR_WEEK

Haftalık çalışma saatleri

**Birincil anahtar:** `CALENDAR_WEEK_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CALENDAR_WEEK_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `MONDAY_START_TIME` | time |  | Pazartesi başlama saati |
| `MONDAY_CAPACITY` | float8 |  | Pazartesi kapasitesi |
| `TUESDAY_START_TIME` | time |  | Salı başlama saati |
| `TUESDAY_CAPACITY` | float8 |  | Salı kapasitesi |
| `WEDNESDAY_START_TIME` | time |  | Çarşamba başlama saati |
| `WEDNESDAY_CAPACITY` | float8 |  | Çarşamba kapasitesi |
| `THURSDAY_START_TIME` | time |  | Perşembe başlama saati |
| `THURSDAY_CAPACITY` | float8 |  | Perşembe kapasitesi |
| `FRIDAY_START_TIME` | time |  | Cuma başlama saati |
| `FRIDAY_CAPACITY` | float8 |  | Cuma kapasitesi |
| `SATURDAY_START_TIME` | time |  | Cumartesi başlama saati |
| `SATURDAY_CAPACITY` | float8 |  | Cumartesi kapasitesi |
| `SUNDAY_START_TIME` | time |  | Pazar başlama saati |
| `SUNDAY_CAPACITY` | float8 |  | Pazar kapasitesi |

## TECH_DATA_CALENDAR_EXC_DAY

Takvimdeki istisna günler

**Birincil anahtar:** `CALENDAR_ID + EXCEPTION_DATE_START_TIME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CALENDAR_ID` | varchar | 20 | Üretim takvimi |
| `EXCEPTION_DATE_START_TIME` | timestamptz |  | İstisna günü ve saati |
| `EXCEPTION_CAPACITY` | numeric | 18,6 | İstisna kapasitesi |
| `USED_CAPACITY` | numeric | 18,6 | Kullanılan kapasite |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CALENDAR_ID` | [`TECH_DATA_CALENDAR`](#tech_data_calendar) | CALENDAR_ID ile eşleşir |

## TECH_DATA_CALENDAR_EXC_WEEK

Takvimdeki istisna haftalar

**Birincil anahtar:** `CALENDAR_ID + EXCEPTION_DATE_START`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CALENDAR_ID` | varchar | 20 | Üretim takvimi |
| `EXCEPTION_DATE_START` | date |  | İstisna haftasının başlangıcı |
| `CALENDAR_WEEK_ID` | varchar | 20 | Haftalık çalışma düzeni |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CALENDAR_ID` | [`TECH_DATA_CALENDAR`](#tech_data_calendar) | CALENDAR_ID ile eşleşir |
| `CALENDAR_WEEK_ID` | [`TECH_DATA_CALENDAR_WEEK`](#tech_data_calendar_week) | CALENDAR_WEEK_ID ile eşleşir |

## MRP_EVENT

Malzeme ihtiyaç planlama (MRP) sonuçları

**Birincil anahtar:** `MRP_ID + PRODUCT_ID + EVENT_DATE + MRP_EVENT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `MRP_ID` | varchar | 20 | MRP çalıştırma numarası |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `EVENT_DATE` | timestamptz |  | Olay tarihi |
| `MRP_EVENT_TYPE_ID` | varchar | 20 | MRP kaydı türü |
| `FACILITY_ID` | varchar | 20 | Tesis |
| `QUANTITY` | float8 |  | Miktar |
| `EVENT_NAME` | text |  | Olay adı |
| `IS_LATE` | char | 1 | Gecikmiş mi? (`Y`, `N`) |
| `FACILITY_ID_TO` | varchar | 20 | Hedef tesis |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `MRP_EVENT_TYPE_ID` | [`MRP_EVENT_TYPE`](#mrp_event_type) | MRP_EVENT_TYPE_ID ile eşleşir |
| `FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | FACILITY_ID ile eşleşir |

## MRP_RUN_LOG

MRP çalıştırma kayıtları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `MRP_RUN_LOG_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `MRP_RUN_LOG_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `MRP_ID` | varchar | 20 | MRP çalıştırma numarası |
| `JOB_ID` | varchar | 20 | Arka plan işi |
| `MRP_NAME` | varchar | 100 | MRP adı |
| `FACILITY_ID` | varchar | 20 | Tesis |
| `FACILITY_GROUP_ID` | varchar | 20 | Tesis grubu |
| `RUN_BY_USER_LOGIN_ID` | varchar | 255 | Çalıştıran kullanıcı |
| `RUN_STATUS_ID` | varchar | 20 | Çalışma durumu |
| `OUTCOME_MESSAGE` | text |  | Sonuç mesajı |
| `MRP_EVENT_COUNT` | numeric | 20,0 | MRP kaydı sayısı |
| `PROPOSED_REQUIREMENT_COUNT` | numeric | 20,0 | Önerilen ihtiyaç sayısı |
| `FAILURE_REASON` | varchar | 100 | Hata nedeni |
| `FAILURE_MESSAGE` | text |  | Hata mesajı |
| `STARTED_AT` | timestamptz |  | Başlama zamanı |
| `FINISHED_AT` | timestamptz |  | Bitiş zamanı |
| `DURATION_MILLIS` | numeric | 20,0 | Süre (ms) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | FACILITY_ID ile eşleşir |
| `RUN_STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `RUN_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |

## COST_COMPONENT

Maliyet bileşenleri

**Birincil anahtar:** `COST_COMPONENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `COST_COMPONENT_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `COST_COMPONENT_TYPE_ID` | varchar | 20 | Maliyet bileşeni türü |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `PRODUCT_FEATURE_ID` | varchar | 20 | Ürün özelliği |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `GEO_ID` | varchar | 20 | Bölge |
| `WORK_EFFORT_ID` | varchar | 20 | İş |
| `FIXED_ASSET_ID` | varchar | 20 | Duran varlık |
| `COST_COMPONENT_CALC_ID` | varchar | 20 | Maliyet hesabı |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `COST` | numeric | 18,6 | Maliyet |
| `COST_UOM_ID` | varchar | 20 | Maliyetin para birimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `COST_COMPONENT_TYPE_ID` | [`COST_COMPONENT_TYPE`](#cost_component_type) | COST_COMPONENT_TYPE_ID ile eşleşir |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `PRODUCT_FEATURE_ID` | [`PRODUCT_FEATURE`](05-kategori.md#product_feature) | PRODUCT_FEATURE_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `GEO_ID` | [`GEO`](23-ortak.md#geo) | GEO_ID ile eşleşir |
| `WORK_EFFORT_ID` | [`WORK_EFFORT`](19-is.md#work_effort) | WORK_EFFORT_ID ile eşleşir |
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](17-varlik.md#fixed_asset) | FIXED_ASSET_ID ile eşleşir |
| `COST_COMPONENT_CALC_ID` | [`COST_COMPONENT_CALC`](#cost_component_calc) | COST_COMPONENT_CALC_ID ile eşleşir |
| `COST_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |

## COST_COMPONENT_TYPE_ATTR

Maliyet bileşeni türünün ek özellikleri

**Birincil anahtar:** `COST_COMPONENT_TYPE_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `COST_COMPONENT_TYPE_ID` | varchar | 20 | Maliyet bileşeni türü |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `COST_COMPONENT_TYPE_ID` | [`COST_COMPONENT_TYPE`](#cost_component_type) | COST_COMPONENT_TYPE_ID ile eşleşir |

## COST_COMPONENT_TYPE

Maliyet bileşeni türleri

**Birincil anahtar:** `COST_COMPONENT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `COST_COMPONENT_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## COST_COMPONENT_ATTRIBUTE

Maliyet bileşeni kaydının ek özellikleri

**Birincil anahtar:** `COST_COMPONENT_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `COST_COMPONENT_ID` | varchar | 20 | Maliyet bileşeni |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |
| `ATTR_DESCRIPTION` | varchar | 255 | Özellik açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `COST_COMPONENT_ID` | [`COST_COMPONENT`](#cost_component) | COST_COMPONENT_ID ile eşleşir |

## COST_COMPONENT_CALC

Maliyet hesaplama yöntemleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `COST_COMPONENT_CALC_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `COST_COMPONENT_CALC_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `FIXED_COST` | numeric | 18,2 | Sabit maliyet |
| `VARIABLE_COST` | numeric | 18,2 | Değişken maliyet |
| `CURRENCY_UOM_ID` | varchar | 20 | Para birimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |

## PRODUCT_COST_COMPONENT_CALC

Ürünün maliyet hesapları

**Birincil anahtar:** `PRODUCT_ID + COST_COMPONENT_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `COST_COMPONENT_TYPE_ID` | varchar | 20 | Maliyet bileşeni türü |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `COST_COMPONENT_CALC_ID` | varchar | 20 | Maliyet hesabı |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `COST_COMPONENT_TYPE_ID` | [`COST_COMPONENT_TYPE`](#cost_component_type) | COST_COMPONENT_TYPE_ID ile eşleşir |
| `COST_COMPONENT_CALC_ID` | [`COST_COMPONENT_CALC`](#cost_component_calc) | COST_COMPONENT_CALC_ID ile eşleşir |

## MRP_EVENT_TYPE

MRP kaydı türleri

**Birincil anahtar:** `MRP_EVENT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `MRP_EVENT_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
