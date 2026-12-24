# Ortak Tanımlar Modülü

[← Ana sayfa](../README.md) · 48 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`ENUMERATION`](#enumeration) | Sabit seçenek listeleri | 5 |
| [`ENUMERATION_TYPE`](#enumeration_type) | Seçenek listesi türleri | 4 |
| [`STATUS_ITEM`](#status_item) | Durum kodları | 5 |
| [`STATUS_TYPE`](#status_type) | Durum türleri (hangi belgeye ait olduğu) | 4 |
| [`STATUS_VALID_CHANGE`](#status_valid_change) | İzin verilen durum geçişleri | 4 |
| [`UOM`](#uom) | Ölçü birimleri ve para birimleri | 5 |
| [`UOM_CONVERSION`](#uom_conversion) | Birim çevrimleri | 6 |
| [`UOM_CONVERSION_DATED`](#uom_conversion_dated) | Tarihli birim çevrimleri ve döviz kurları | 9 |
| [`UOM_GROUP`](#uom_group) | Birim grupları | 2 |
| [`UOM_TYPE`](#uom_type) | Birim türleri | 4 |
| [`GEO`](#geo) | Ülke, il ve bölgeler | 6 |
| [`GEO_TYPE`](#geo_type) | Bölge türleri | 4 |
| [`GEO_ASSOC`](#geo_assoc) | Bölgeler arası ilişkiler | 3 |
| [`GEO_POINT`](#geo_point) | Konumlar (enlem, boylam) | 8 |
| [`COUNTRY_CAPITAL`](#country_capital) | Ülkelerin başkentleri | 2 |
| [`COUNTRY_CODE`](#country_code) | Ülke kodları | 4 |
| [`COUNTRY_TELE_CODE`](#country_tele_code) | Ülke telefon kodları | 2 |
| [`COUNTRY_ADDRESS_FORMAT`](#country_address_format) | Ülkelerin adres biçimi | 2 |
| [`CUSTOM_TIME_PERIOD`](#custom_time_period) | Mali dönemler (yıl, çeyrek, ay) | 8 |
| [`PERIOD_TYPE`](#period_type) | Dönem türleri | 4 |
| [`CUSTOM_METHOD`](#custom_method) | Özel hesaplama yöntemleri | 4 |
| [`CUSTOM_METHOD_TYPE`](#custom_method_type) | Hesaplama yöntemi türleri | 4 |
| [`NOTE_DATA`](#note_data) | Notlar | 4 |
| [`DATA_SOURCE`](#data_source) | Verinin geldiği kaynaklar | 3 |
| [`DATA_SOURCE_TYPE`](#data_source_type) | Veri kaynağı tanımı türleri | 2 |
| [`KEYWORD_THESAURUS`](#keyword_thesaurus) | Aramada eş anlamlı sözcükler | 2 |
| [`STANDARD_LANGUAGE`](#standard_language) | Diller | 5 |
| [`EMAIL_TEMPLATE_SETTING`](#email_template_setting) | E-posta şablonları | 8 |
| [`MAIL_SMTP_CONFIG`](#mail_smtp_config) | E-posta gönderim (SMTP) ayarları | 4 |
| [`MAIL_DKIM_CONFIG`](#mail_dkim_config) | E-posta imza (DKIM) ayarları | 5 |
| [`USER_PREFERENCE`](#user_preference) | Kullanıcı tercihleri | 4 |
| [`USER_PREF_GROUP_TYPE`](#user_pref_group_type) | Kullanıcı tercihi grupları | 2 |
| [`CUSTOM_SCREEN`](#custom_screen) | Özel ekranlar | 5 |
| [`CUSTOM_SCREEN_TYPE`](#custom_screen_type) | Özel ekran türleri | 4 |
| [`VISUAL_THEME`](#visual_theme) | Görünüm temaları | 3 |
| [`VISUAL_THEME_SET`](#visual_theme_set) | Tema grupları | 2 |
| [`VISUAL_THEME_RESOURCE`](#visual_theme_resource) | Temanın dosyaları | 3 |
| [`PORTAL_PORTLET`](#portal_portlet) | Portal kutuları | 5 |
| [`PORTLET_CATEGORY`](#portlet_category) | Portal kutusu kategorileri | 2 |
| [`PORTLET_PORTLET_CATEGORY`](#portlet_portlet_category) | Kategorideki portal kutuları | 2 |
| [`PORTLET_ATTRIBUTE`](#portlet_attribute) | Portal kutusunun ayarları | 7 |
| [`PORTAL_PAGE`](#portal_page) | Portal sayfaları | 7 |
| [`PORTAL_PAGE_COLUMN`](#portal_page_column) | Portal sayfasının sütunları | 4 |
| [`PORTAL_PAGE_PORTLET`](#portal_page_portlet) | Sayfadaki portal kutuları | 5 |
| [`SYSTEM_PROPERTY`](#system_property) | Sistem ayarları | 4 |
| [`TELECOM_METHOD_TYPE`](#telecom_method_type) | Mesajlaşma yöntemi türleri | 2 |
| [`TELECOM_GATEWAY_CONFIG`](#telecom_gateway_config) | Mesaj servisi ayarları | 2 |
| [`GEO_ASSOC_TYPE`](#geo_assoc_type) | Bölge ilişkisi türleri | 2 |

## ENUMERATION

Sabit seçenek listeleri

**Birincil anahtar:** `ENUM_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ENUM_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `ENUM_TYPE_ID` | varchar | 20 | Seçenek listesinin türü |
| `ENUM_CODE` | varchar | 60 | Seçeneğin kısa kodu |
| `SEQUENCE_ID` | varchar | 20 | Sıra numarası |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ENUM_TYPE_ID` | [`ENUMERATION_TYPE`](#enumeration_type) | ENUM_TYPE_ID ile eşleşir |

## ENUMERATION_TYPE

Seçenek listesi türleri

**Birincil anahtar:** `ENUM_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ENUM_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## STATUS_ITEM

Durum kodları

**Birincil anahtar:** `STATUS_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `STATUS_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `STATUS_TYPE_ID` | varchar | 20 | Durum türü |
| `STATUS_CODE` | varchar | 60 | Durumun kısa kodu |
| `SEQUENCE_ID` | varchar | 20 | Sıra numarası |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `STATUS_TYPE_ID` | [`STATUS_TYPE`](#status_type) | STATUS_TYPE_ID ile eşleşir |

## STATUS_TYPE

Durum türleri (hangi belgeye ait olduğu)

**Birincil anahtar:** `STATUS_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `STATUS_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## STATUS_VALID_CHANGE

İzin verilen durum geçişleri

**Birincil anahtar:** `STATUS_ID + STATUS_ID_TO`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `STATUS_ID_TO` | varchar | 20 | Yeni durum |
| `CONDITION_EXPRESSION` | varchar | 255 | Geçiş koşulu |
| `TRANSITION_NAME` | varchar | 100 | Geçişin adı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `STATUS_ID` | [`STATUS_ITEM`](#status_item) | STATUS_ID ile eşleşir |
| `STATUS_ID_TO` | [`STATUS_ITEM`](#status_item) | STATUS_ID ile eşleşir |

## UOM

Ölçü birimleri ve para birimleri

**Birincil anahtar:** `UOM_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `UOM_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `UOM_TYPE_ID` | varchar | 20 | Birim türü |
| `ABBREVIATION` | varchar | 60 | Kısaltma |
| `NUMERIC_CODE` | numeric | 20,0 | Sayısal kod |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `UOM_TYPE_ID` | [`UOM_TYPE`](#uom_type) | UOM_TYPE_ID ile eşleşir |

## UOM_CONVERSION

Birim çevrimleri

**Birincil anahtar:** `UOM_ID + UOM_ID_TO`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `UOM_ID` | varchar | 20 | Ölçü birimi |
| `UOM_ID_TO` | varchar | 20 | Hedef birim |
| `CONVERSION_FACTOR` | float8 |  | Çevrim katsayısı (kur) |
| `CUSTOM_METHOD_ID` | varchar | 20 | Hesaplama yöntemi |
| `DECIMAL_SCALE` | numeric | 20,0 | Ondalık basamak sayısı |
| `ROUNDING_MODE` | varchar | 20 | Yuvarlama yöntemi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `UOM_ID` | [`UOM`](#uom) | UOM_ID ile eşleşir |
| `UOM_ID_TO` | [`UOM`](#uom) | UOM_ID ile eşleşir |
| `CUSTOM_METHOD_ID` | [`CUSTOM_METHOD`](#custom_method) | CUSTOM_METHOD_ID ile eşleşir |

## UOM_CONVERSION_DATED

Tarihli birim çevrimleri ve döviz kurları

**Birincil anahtar:** `UOM_ID + UOM_ID_TO + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `UOM_ID` | varchar | 20 | Ölçü birimi |
| `UOM_ID_TO` | varchar | 20 | Hedef birim |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `CONVERSION_FACTOR` | float8 |  | Çevrim katsayısı (kur) |
| `CUSTOM_METHOD_ID` | varchar | 20 | Hesaplama yöntemi |
| `DECIMAL_SCALE` | numeric | 20,0 | Ondalık basamak sayısı |
| `ROUNDING_MODE` | varchar | 20 | Yuvarlama yöntemi |
| `PURPOSE_ENUM_ID` | varchar | 20 | Amaç |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `UOM_ID` | [`UOM`](#uom) | UOM_ID ile eşleşir |
| `UOM_ID_TO` | [`UOM`](#uom) | UOM_ID ile eşleşir |
| `CUSTOM_METHOD_ID` | [`CUSTOM_METHOD`](#custom_method) | CUSTOM_METHOD_ID ile eşleşir |
| `PURPOSE_ENUM_ID` | [`ENUMERATION`](#enumeration) | ENUM_ID ile eşleşir |

## UOM_GROUP

Birim grupları

**Birincil anahtar:** `UOM_GROUP_ID + UOM_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `UOM_GROUP_ID` | varchar | 20 | Birim grubu |
| `UOM_ID` | varchar | 20 | Ölçü birimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `UOM_ID` | [`UOM`](#uom) | UOM_ID ile eşleşir |

## UOM_TYPE

Birim türleri

**Birincil anahtar:** `UOM_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `UOM_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## GEO

Ülke, il ve bölgeler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `GEO_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GEO_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `GEO_TYPE_ID` | varchar | 20 | Bölge türü |
| `GEO_NAME` | varchar | 100 | Bölge adı |
| `GEO_CODE` | varchar | 60 | Bölge kodu |
| `GEO_SEC_CODE` | varchar | 60 | Kısa bölge kodu |
| `ABBREVIATION` | varchar | 60 | Kısaltma |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `GEO_TYPE_ID` | [`GEO_TYPE`](#geo_type) | GEO_TYPE_ID ile eşleşir |

## GEO_TYPE

Bölge türleri

**Birincil anahtar:** `GEO_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GEO_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## GEO_ASSOC

Bölgeler arası ilişkiler

**Birincil anahtar:** `GEO_ID + GEO_ID_TO`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GEO_ID` | varchar | 20 | Bölge |
| `GEO_ID_TO` | varchar | 20 | İkinci bölge |
| `GEO_ASSOC_TYPE_ID` | varchar | 20 | Bölge ilişkisi türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `GEO_ID` | [`GEO`](#geo) | GEO_ID ile eşleşir |
| `GEO_ID_TO` | [`GEO`](#geo) | GEO_ID ile eşleşir |
| `GEO_ASSOC_TYPE_ID` | [`GEO_ASSOC_TYPE`](#geo_assoc_type) | GEO_ASSOC_TYPE_ID ile eşleşir |

## GEO_POINT

Konumlar (enlem, boylam)

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `GEO_POINT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GEO_POINT_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `DATA_SOURCE_ID` | varchar | 20 | Veri kaynağı tanımı |
| `LATITUDE` | numeric | 18,6 | Enlem |
| `LONGITUDE` | numeric | 18,6 | Boylam |
| `ELEVATION` | numeric | 18,6 | Yükseklik |
| `ELEVATION_UOM_ID` | varchar | 20 | Yükseklik (birim) |
| `INFORMATION` | varchar | 255 | Bilgi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DATA_SOURCE_ID` | [`DATA_SOURCE`](#data_source) | DATA_SOURCE_ID ile eşleşir |
| `ELEVATION_UOM_ID` | [`UOM`](#uom) | UOM_ID ile eşleşir |

## COUNTRY_CAPITAL

Ülkelerin başkentleri

**Birincil anahtar:** `COUNTRY_CODE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `COUNTRY_CODE` | varchar | 20 | Ülke kodu |
| `COUNTRY_CAPITAL` | varchar | 255 | Başkent |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `COUNTRY_CODE` | [`COUNTRY_CODE`](#country_code) | COUNTRY_CODE ile eşleşir |

## COUNTRY_CODE

Ülke kodları

**Birincil anahtar:** `COUNTRY_CODE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `COUNTRY_CODE` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `COUNTRY_ABBR` | varchar | 60 | Üç harfli ülke kodu |
| `COUNTRY_NUMBER` | varchar | 60 | Sayısal ülke kodu |
| `COUNTRY_NAME` | varchar | 255 | Ülke adı |

## COUNTRY_TELE_CODE

Ülke telefon kodları

**Birincil anahtar:** `COUNTRY_CODE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `COUNTRY_CODE` | varchar | 20 | Ülke kodu |
| `TELE_CODE` | varchar | 60 | Telefon kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `COUNTRY_CODE` | [`COUNTRY_CODE`](#country_code) | COUNTRY_CODE ile eşleşir |

## COUNTRY_ADDRESS_FORMAT

Ülkelerin adres biçimi

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `GEO_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GEO_ID` | varchar | 20 | Bölge |
| `GEO_ASSOC_TYPE_ID` | varchar | 20 | Bölge ilişkisi türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `GEO_ID` | [`GEO`](#geo) | GEO_ID ile eşleşir |
| `GEO_ASSOC_TYPE_ID` | [`GEO_ASSOC_TYPE`](#geo_assoc_type) | GEO_ASSOC_TYPE_ID ile eşleşir |

## CUSTOM_TIME_PERIOD

Mali dönemler (yıl, çeyrek, ay)

**Birincil anahtar:** `CUSTOM_TIME_PERIOD_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CUSTOM_TIME_PERIOD_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_PERIOD_ID` | varchar | 20 | Üst dönem |
| `PERIOD_TYPE_ID` | varchar | 20 | Dönem türü |
| `PERIOD_NUM` | numeric | 20,0 | Dönem numarası |
| `PERIOD_NAME` | varchar | 100 | Dönem adı |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `IS_CLOSED` | char | 1 | Kapalı mı? (`Y`, `N`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PERIOD_TYPE_ID` | [`PERIOD_TYPE`](#period_type) | PERIOD_TYPE_ID ile eşleşir |

## PERIOD_TYPE

Dönem türleri

**Birincil anahtar:** `PERIOD_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PERIOD_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `PERIOD_LENGTH` | numeric | 20,0 | Dönem uzunluğu |
| `UOM_ID` | varchar | 20 | Ölçü birimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `UOM_ID` | [`UOM`](#uom) | UOM_ID ile eşleşir |

## CUSTOM_METHOD

Özel hesaplama yöntemleri

**Birincil anahtar:** `CUSTOM_METHOD_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CUSTOM_METHOD_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `CUSTOM_METHOD_TYPE_ID` | varchar | 20 | Hesaplama yöntemi türü |
| `CUSTOM_METHOD_NAME` | varchar | 255 | Yöntemi hesaplayan servis |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CUSTOM_METHOD_TYPE_ID` | [`CUSTOM_METHOD_TYPE`](#custom_method_type) | CUSTOM_METHOD_TYPE_ID ile eşleşir |

## CUSTOM_METHOD_TYPE

Hesaplama yöntemi türleri

**Birincil anahtar:** `CUSTOM_METHOD_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CUSTOM_METHOD_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## NOTE_DATA

Notlar

**Birincil anahtar:** `NOTE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `NOTE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `NOTE_NAME` | varchar | 100 | Not başlığı |
| `NOTE_INFO` | text |  | Not metni |
| `NOTE_DATE_TIME` | timestamptz |  | Not tarihi |

## DATA_SOURCE

Verinin geldiği kaynaklar

**Birincil anahtar:** `DATA_SOURCE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DATA_SOURCE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DATA_SOURCE_TYPE_ID` | varchar | 20 | Veri kaynağı tanımı türü |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DATA_SOURCE_TYPE_ID` | [`DATA_SOURCE_TYPE`](#data_source_type) | DATA_SOURCE_TYPE_ID ile eşleşir |

## DATA_SOURCE_TYPE

Veri kaynağı tanımı türleri

**Birincil anahtar:** `DATA_SOURCE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DATA_SOURCE_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## KEYWORD_THESAURUS

Aramada eş anlamlı sözcükler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `ENTERED_KEYWORD + ALTERNATE_KEYWORD`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ENTERED_KEYWORD` | varchar | 255 | Girilen sözcük |
| `ALTERNATE_KEYWORD` | varchar | 255 | Karşılık gelen sözcük |

## STANDARD_LANGUAGE

Diller

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `STANDARD_LANGUAGE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `STANDARD_LANGUAGE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `LANG_CODE3T` | varchar | 10 | Üç harfli dil kodu (T) |
| `LANG_CODE3B` | varchar | 10 | Üç harfli dil kodu (B) |
| `LANG_CODE2` | varchar | 10 | İki harfli dil kodu |
| `LANG_NAME` | varchar | 60 | Dilin adı |

## EMAIL_TEMPLATE_SETTING

E-posta şablonları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `EMAIL_TEMPLATE_SETTING_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `EMAIL_TEMPLATE_SETTING_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `EMAIL_TYPE` | varchar | 20 | E-posta türü |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `FROM_ADDRESS` | varchar | 320 | Gönderen adresi |
| `CC_ADDRESS` | varchar | 320 | Bilgi (CC) adresi |
| `BCC_ADDRESS` | varchar | 320 | Gizli (BCC) adresi |
| `SUBJECT` | varchar | 255 | Konu |
| `CONTENT_TYPE` | varchar | 255 | İçerik türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `EMAIL_TYPE` | [`ENUMERATION`](#enumeration) | ENUM_ID ile eşleşir |

## MAIL_SMTP_CONFIG

E-posta gönderim (SMTP) ayarları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `MAIL_SMTP_CONFIG_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `MAIL_SMTP_CONFIG_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `RELAY_HOST` | varchar | 255 | Posta sunucusu |
| `PORT` | varchar | 255 | Bağlantı noktası |

## MAIL_DKIM_CONFIG

E-posta imza (DKIM) ayarları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `MAIL_DKIM_CONFIG_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `MAIL_DKIM_CONFIG_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `SIGNING_DOMAIN` | varchar | 255 | İmzalanan alan adı |
| `SELECTOR` | varchar | 255 | DKIM seçici adı |
| `PRIVATE_KEY` | text |  | Özel anahtar |
| `ENABLED` | char | 1 | Etkin mi? (`Y`, `N`) |

## USER_PREFERENCE

Kullanıcı tercihleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `USER_LOGIN_ID + USER_PREF_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `USER_LOGIN_ID` | varchar | 255 | Kullanıcı |
| `USER_PREF_TYPE_ID` | varchar | 60 | Tercih adı |
| `USER_PREF_GROUP_TYPE_ID` | varchar | 60 | Tür kodu |
| `USER_PREF_VALUE` | varchar | 255 | Tercih değeri |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |
| `USER_PREF_GROUP_TYPE_ID` | [`USER_PREF_GROUP_TYPE`](#user_pref_group_type) | USER_PREF_GROUP_TYPE_ID ile eşleşir |

## USER_PREF_GROUP_TYPE

Kullanıcı tercihi grupları

**Birincil anahtar:** `USER_PREF_GROUP_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `USER_PREF_GROUP_TYPE_ID` | varchar | 60 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## CUSTOM_SCREEN

Özel ekranlar

**Birincil anahtar:** `CUSTOM_SCREEN_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CUSTOM_SCREEN_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `CUSTOM_SCREEN_TYPE_ID` | varchar | 20 | Özel ekran türü |
| `CUSTOM_SCREEN_NAME` | varchar | 255 | Ekran adı |
| `CUSTOM_SCREEN_LOCATION` | varchar | 255 | Ekranın yeri |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CUSTOM_SCREEN_TYPE_ID` | [`CUSTOM_SCREEN_TYPE`](#custom_screen_type) | CUSTOM_SCREEN_TYPE_ID ile eşleşir |

## CUSTOM_SCREEN_TYPE

Özel ekran türleri

**Birincil anahtar:** `CUSTOM_SCREEN_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CUSTOM_SCREEN_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## VISUAL_THEME

Görünüm temaları

**Birincil anahtar:** `VISUAL_THEME_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `VISUAL_THEME_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `VISUAL_THEME_SET_ID` | varchar | 20 | Tema grubu |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `VISUAL_THEME_SET_ID` | [`VISUAL_THEME_SET`](#visual_theme_set) | VISUAL_THEME_SET_ID ile eşleşir |

## VISUAL_THEME_SET

Tema grupları

**Birincil anahtar:** `VISUAL_THEME_SET_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `VISUAL_THEME_SET_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## VISUAL_THEME_RESOURCE

Temanın dosyaları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `VISUAL_THEME_ID + RESOURCE_TYPE_ENUM_ID + SEQUENCE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `VISUAL_THEME_ID` | varchar | 20 | Görünüm teması |
| `SEQUENCE_ID` | varchar | 20 | Sıra numarası |
| `RESOURCE_VALUE` | varchar | 255 | Dosya yolu veya değer |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `VISUAL_THEME_ID` | [`VISUAL_THEME`](#visual_theme) | VISUAL_THEME_ID ile eşleşir |

## PORTAL_PORTLET

Portal kutuları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PORTAL_PORTLET_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PORTAL_PORTLET_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PORTLET_NAME` | varchar | 100 | Kutu adı |
| `SCREEN_NAME` | varchar | 255 | Ekran adı |
| `SCREEN_LOCATION` | varchar | 255 | Ekranın yeri |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## PORTLET_CATEGORY

Portal kutusu kategorileri

**Birincil anahtar:** `PORTLET_CATEGORY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PORTLET_CATEGORY_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## PORTLET_PORTLET_CATEGORY

Kategorideki portal kutuları

**Birincil anahtar:** `PORTAL_PORTLET_ID + PORTLET_CATEGORY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PORTAL_PORTLET_ID` | varchar | 20 | Portal kutusu |
| `PORTLET_CATEGORY_ID` | varchar | 20 | Portal kutusu kategorisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PORTAL_PORTLET_ID` | [`PORTAL_PORTLET`](#portal_portlet) | PORTAL_PORTLET_ID ile eşleşir |
| `PORTLET_CATEGORY_ID` | [`PORTLET_CATEGORY`](#portlet_category) | PORTLET_CATEGORY_ID ile eşleşir |

## PORTLET_ATTRIBUTE

Portal kutusunun ayarları

**Birincil anahtar:** `PORTAL_PAGE_ID + PORTAL_PORTLET_ID + PORTLET_SEQ_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PORTAL_PAGE_ID` | varchar | 20 | Portal sayfası |
| `PORTAL_PORTLET_ID` | varchar | 20 | Portal kutusu |
| `PORTLET_SEQ_ID` | varchar | 20 | Kutu sıra numarası |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |
| `ATTR_DESCRIPTION` | varchar | 255 | Özellik açıklaması |
| `ATTR_TYPE` | varchar | 255 | Özellik türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PORTAL_PORTLET_ID` | [`PORTAL_PORTLET`](#portal_portlet) | PORTAL_PORTLET_ID ile eşleşir |

## PORTAL_PAGE

Portal sayfaları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PORTAL_PAGE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PORTAL_PAGE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PORTAL_PAGE_NAME` | varchar | 100 | Portal sayfasının adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `OWNER_USER_LOGIN_ID` | varchar | 255 | Sahibi olan kullanıcı |
| `PARENT_PORTAL_PAGE_ID` | varchar | 20 | Üst portal sayfası |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |
| `SECURITY_GROUP_ID` | varchar | 20 | Yetki grubu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SECURITY_GROUP_ID` | [`SECURITY_GROUP`](24-sistem.md#security_group) | GROUP_ID ile eşleşir |

## PORTAL_PAGE_COLUMN

Portal sayfasının sütunları

**Birincil anahtar:** `PORTAL_PAGE_ID + COLUMN_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PORTAL_PAGE_ID` | varchar | 20 | Portal sayfası |
| `COLUMN_SEQ_ID` | varchar | 20 | Sütun numarası |
| `COLUMN_WIDTH_PIXELS` | numeric | 20,0 | Sütun genişliği (piksel) |
| `COLUMN_WIDTH_PERCENTAGE` | numeric | 20,0 | Sütun genişliği (yüzde) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PORTAL_PAGE_ID` | [`PORTAL_PAGE`](#portal_page) | PORTAL_PAGE_ID ile eşleşir |

## PORTAL_PAGE_PORTLET

Sayfadaki portal kutuları

**Birincil anahtar:** `PORTAL_PAGE_ID + PORTAL_PORTLET_ID + PORTLET_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PORTAL_PAGE_ID` | varchar | 20 | Portal sayfası |
| `PORTAL_PORTLET_ID` | varchar | 20 | Portal kutusu |
| `PORTLET_SEQ_ID` | varchar | 20 | Kutu sıra numarası |
| `COLUMN_SEQ_ID` | varchar | 20 | Sütun numarası |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PORTAL_PAGE_ID` | [`PORTAL_PAGE`](#portal_page) | PORTAL_PAGE_ID ile eşleşir |
| `PORTAL_PORTLET_ID` | [`PORTAL_PORTLET`](#portal_portlet) | PORTAL_PORTLET_ID ile eşleşir |
| `COLUMN_SEQ_ID` | [`PORTAL_PAGE_COLUMN`](#portal_page_column) | PORTAL_PAGE_ID, COLUMN_SEQ_ID birlikte eşleşir |

## SYSTEM_PROPERTY

Sistem ayarları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `SYSTEM_RESOURCE_ID + SYSTEM_PROPERTY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SYSTEM_RESOURCE_ID` | varchar | 60 | Ayar dosyasının adı |
| `SYSTEM_PROPERTY_ID` | varchar | 60 | Ayar adı |
| `SYSTEM_PROPERTY_VALUE` | varchar | 255 | Ayar değeri |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## TELECOM_METHOD_TYPE

Mesajlaşma yöntemi türleri

**Birincil anahtar:** `TELECOM_METHOD_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TELECOM_METHOD_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## TELECOM_GATEWAY_CONFIG

Mesaj servisi ayarları

**Birincil anahtar:** `TELECOM_GATEWAY_CONFIG_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TELECOM_GATEWAY_CONFIG_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## GEO_ASSOC_TYPE

Bölge ilişkisi türleri

**Birincil anahtar:** `GEO_ASSOC_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GEO_ASSOC_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
