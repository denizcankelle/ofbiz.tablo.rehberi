# İçerik, Web Sitesi ve Anket Modülü

[← Ana sayfa](../README.md) · 63 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`CONTENT`](#content) | İçerik kayıtları (sayfa, belge, görsel) | 17 |
| [`CONTENT_KEYWORD`](#content_keyword) | İçerik aramasında kullanılan sözcükler | 3 |
| [`CONTENT_TYPE_ATTR`](#content_type_attr) | İçerik türünün ek özellikleri | 3 |
| [`CONTENT_TYPE`](#content_type) | İçerik türleri | 4 |
| [`CONTENT_ROLE`](#content_role) | İçerik ile ilgili kişiler ve rolleri | 5 |
| [`CONTENT_ATTRIBUTE`](#content_attribute) | İçerik kaydının ek özellikleri | 4 |
| [`CONTENT_APPROVAL`](#content_approval) | İçerik onayları | 9 |
| [`CONTENT_ASSOC`](#content_assoc) | İçerikler arası ilişkiler | 12 |
| [`CONTENT_ASSOC_PREDICATE`](#content_assoc_predicate) | İçerik ilişkisinin anlamı | 2 |
| [`CONTENT_META_DATA`](#content_meta_data) | İçeriğin üst verileri | 3 |
| [`CONTENT_OPERATION`](#content_operation) | İçerik işlemleri | 2 |
| [`CONTENT_PURPOSE`](#content_purpose) | İçeriğin amacı | 3 |
| [`CONTENT_PURPOSE_TYPE`](#content_purpose_type) | İçerik amacı türleri | 2 |
| [`CONTENT_PURPOSE_OPERATION`](#content_purpose_operation) | İçerik amacına göre izinli işlemler | 4 |
| [`CONTENT_REVISION`](#content_revision) | İçerik sürümleri | 3 |
| [`CONTENT_REVISION_ITEM`](#content_revision_item) | Sürümde değişen içerikler | 2 |
| [`CONTENT_SEARCH_CONSTRAINT`](#content_search_constraint) | Yapılan içerik aramalarının süzgeçleri | 8 |
| [`CONTENT_SEARCH_RESULT`](#content_search_result) | Yapılan içerik aramaları | 7 |
| [`DATA_RESOURCE`](#data_resource) | İçeriğin veri kaynağı (metin, dosya, bağlantı) | 18 |
| [`DATA_RESOURCE_TYPE_ATTR`](#data_resource_type_attr) | Veri kaynağı türünün ek özellikleri | 3 |
| [`DATA_RESOURCE_TYPE`](#data_resource_type) | Veri kaynağı türleri | 4 |
| [`DATA_RESOURCE_ROLE`](#data_resource_role) | Veri kaynağı ile ilgili kişiler ve rolleri | 5 |
| [`DATA_RESOURCE_ATTRIBUTE`](#data_resource_attribute) | Veri kaynağı kaydının ek özellikleri | 4 |
| [`AUDIO_DATA_RESOURCE`](#audio_data_resource) | Ses verileri | 2 |
| [`IMAGE_DATA_RESOURCE`](#image_data_resource) | Görsel verileri | 2 |
| [`VIDEO_DATA_RESOURCE`](#video_data_resource) | Video verileri | 2 |
| [`OTHER_DATA_RESOURCE`](#other_data_resource) | Diğer ikili veriler | 2 |
| [`ELECTRONIC_TEXT`](#electronic_text) | Metin verileri | 2 |
| [`DATA_RESOURCE_META_DATA`](#data_resource_meta_data) | Veri kaynağının üst verileri | 3 |
| [`DATA_RESOURCE_PURPOSE`](#data_resource_purpose) | Veri kaynağının amacı | 2 |
| [`DATA_CATEGORY`](#data_category) | Veri kategorileri | 3 |
| [`DATA_TEMPLATE_TYPE`](#data_template_type) | Veri şablonu türleri | 3 |
| [`CHARACTER_SET`](#character_set) | Karakter kümeleri | 2 |
| [`FILE_EXTENSION`](#file_extension) | Dosya uzantıları | 2 |
| [`MIME_TYPE`](#mime_type) | Dosya (MIME) türleri | 2 |
| [`MIME_TYPE_HTML_TEMPLATE`](#mime_type_html_template) | Dosya türünün HTML şablonu | 2 |
| [`META_DATA_PREDICATE`](#meta_data_predicate) | Üst veri tanımları | 2 |
| [`DOCUMENT`](#document) | Belgeler | 7 |
| [`DOCUMENT_TYPE_ATTR`](#document_type_attr) | Belge türünün ek özellikleri | 3 |
| [`DOCUMENT_TYPE`](#document_type) | Belge türleri | 4 |
| [`DOCUMENT_ATTRIBUTE`](#document_attribute) | Belge kaydının ek özellikleri | 4 |
| [`WEB_PREFERENCE_TYPE`](#web_preference_type) | Web tercih türleri | 2 |
| [`WEB_USER_PREFERENCE`](#web_user_preference) | Ziyaretçinin web tercihleri | 5 |
| [`SURVEY`](#survey) | Anketler | 7 |
| [`SURVEY_APPL_TYPE`](#survey_appl_type) | Anket kullanım türleri | 2 |
| [`SURVEY_MULTI_RESP`](#survey_multi_resp) | Çok seçenekli yanıt grupları | 2 |
| [`SURVEY_MULTI_RESP_COLUMN`](#survey_multi_resp_column) | Çok seçenekli yanıt sütunları | 4 |
| [`SURVEY_PAGE`](#survey_page) | Anket sayfaları | 4 |
| [`SURVEY_QUESTION`](#survey_question) | Anket soruları | 8 |
| [`SURVEY_QUESTION_TYPE`](#survey_question_type) | Anket sorusu türleri | 2 |
| [`SURVEY_QUESTION_APPL`](#survey_question_appl) | Ankette kullanılan sorular | 9 |
| [`SURVEY_QUESTION_CATEGORY`](#survey_question_category) | Soru kategorileri | 3 |
| [`SURVEY_QUESTION_OPTION`](#survey_question_option) | Soru seçenekleri | 9 |
| [`SURVEY_RESPONSE`](#survey_response) | Anket yanıtları | 9 |
| [`SURVEY_RESPONSE_ANSWER`](#survey_response_answer) | Sorulara verilen yanıtlar | 18 |
| [`SURVEY_TRIGGER`](#survey_trigger) | Anketin gösterildiği anlar | 4 |
| [`WEB_SITE_CONTENT`](#web_site_content) | Web sitesindeki içerikler | 5 |
| [`WEB_SITE_PATH_ALIAS`](#web_site_path_alias) | Web adresi yönlendirmeleri | 7 |
| [`WEB_SITE_PUBLISH_POINT`](#web_site_publish_point) | Web sitesinin yayın bilgileri | 5 |
| [`WEB_ANALYTICS_CONFIG`](#web_analytics_config) | Web analiz ayarları | 2 |
| [`WEB_ANALYTICS_TYPE`](#web_analytics_type) | Web analiz türleri | 4 |
| [`WEB_SITE_ROLE`](#web_site_role) | Web sitesinin sorumluları ve rolleri | 6 |
| [`CONTENT_ASSOC_TYPE`](#content_assoc_type) | İçerik ilişkisi türleri | 2 |

## CONTENT

İçerik kayıtları (sayfa, belge, görsel)

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `CONTENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTENT_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `CONTENT_TYPE_ID` | varchar | 20 | İçerik türü |
| `OWNER_CONTENT_ID` | varchar | 20 | Bağlı olduğu içerik |
| `DATA_RESOURCE_ID` | varchar | 20 | Veri kaynağı |
| `DATA_SOURCE_ID` | varchar | 20 | Veri kaynağı tanımı |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `SERVICE_NAME` | varchar | 255 | Çalıştırılan servis |
| `CUSTOM_METHOD_ID` | varchar | 20 | Hesaplama yöntemi |
| `CONTENT_NAME` | varchar | 255 | İçerik adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `LOCALE_STRING` | varchar | 10 | Dil kodu |
| `MIME_TYPE_ID` | varchar | 255 | Dosya (MIME) türü |
| `CHARACTER_SET_ID` | varchar | 60 | Karakter kümesi |
| `CREATED_DATE` | timestamptz |  | Oluşturma tarihi |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Oluşturan kullanıcı |
| `LAST_MODIFIED_DATE` | timestamptz |  | Son değişiklik tarihi |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONTENT_TYPE_ID` | [`CONTENT_TYPE`](#content_type) | CONTENT_TYPE_ID ile eşleşir |
| `DATA_RESOURCE_ID` | [`DATA_RESOURCE`](#data_resource) | DATA_RESOURCE_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `CUSTOM_METHOD_ID` | [`CUSTOM_METHOD`](23-ortak.md#custom_method) | CUSTOM_METHOD_ID ile eşleşir |
| `MIME_TYPE_ID` | [`MIME_TYPE`](#mime_type) | MIME_TYPE_ID ile eşleşir |
| `CHARACTER_SET_ID` | [`CHARACTER_SET`](#character_set) | CHARACTER_SET_ID ile eşleşir |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |
| `LAST_MODIFIED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |
| `DATA_SOURCE_ID` | [`DATA_SOURCE`](23-ortak.md#data_source) | DATA_SOURCE_ID ile eşleşir |

## CONTENT_KEYWORD

İçerik aramasında kullanılan sözcükler

**Birincil anahtar:** `CONTENT_ID + KEYWORD`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTENT_ID` | varchar | 20 | İçerik |
| `KEYWORD` | varchar | 60 | Anahtar sözcük |
| `RELEVANCY_WEIGHT` | numeric | 20,0 | Arama ağırlığı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONTENT_ID` | [`CONTENT`](#content) | CONTENT_ID ile eşleşir |

## CONTENT_TYPE_ATTR

İçerik türünün ek özellikleri

**Birincil anahtar:** `CONTENT_TYPE_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTENT_TYPE_ID` | varchar | 20 | İçerik türü |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONTENT_TYPE_ID` | [`CONTENT_TYPE`](#content_type) | CONTENT_TYPE_ID ile eşleşir |

## CONTENT_TYPE

İçerik türleri

**Birincil anahtar:** `CONTENT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTENT_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## CONTENT_ROLE

İçerik ile ilgili kişiler ve rolleri

**Birincil anahtar:** `CONTENT_ID + PARTY_ID + ROLE_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTENT_ID` | varchar | 20 | İçerik |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONTENT_ID` | [`CONTENT`](#content) | CONTENT_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |

## CONTENT_ATTRIBUTE

İçerik kaydının ek özellikleri

**Birincil anahtar:** `CONTENT_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTENT_ID` | varchar | 20 | İçerik |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |
| `ATTR_DESCRIPTION` | varchar | 255 | Özellik açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONTENT_ID` | [`CONTENT`](#content) | CONTENT_ID ile eşleşir |

## CONTENT_APPROVAL

İçerik onayları

**Birincil anahtar:** `CONTENT_APPROVAL_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTENT_APPROVAL_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `CONTENT_ID` | varchar | 20 | İçerik |
| `CONTENT_REVISION_SEQ_ID` | varchar | 20 | Sürüm numarası |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `APPROVAL_STATUS_ID` | varchar | 20 | Onay durumu |
| `APPROVAL_DATE` | timestamptz |  | Onay tarihi |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |
| `COMMENTS` | varchar | 255 | Yorum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONTENT_ID` | [`CONTENT`](#content) | CONTENT_ID ile eşleşir |
| `CONTENT_REVISION_SEQ_ID` | [`CONTENT_REVISION`](#content_revision) | CONTENT_ID, CONTENT_REVISION_SEQ_ID birlikte eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |
| `APPROVAL_STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |

## CONTENT_ASSOC

İçerikler arası ilişkiler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `CONTENT_ID + CONTENT_ID_TO + CONTENT_ASSOC_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTENT_ID` | varchar | 20 | İçerik |
| `CONTENT_ID_TO` | varchar | 20 | İlişkili içerik |
| `CONTENT_ASSOC_TYPE_ID` | varchar | 20 | İçerik ilişkisi türü |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `DATA_SOURCE_ID` | varchar | 20 | Veri kaynağı tanımı |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |
| `MAP_KEY` | varchar | 100 | Eşleştirme anahtarı |
| `CREATED_DATE` | timestamptz |  | Oluşturma tarihi |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Oluşturan kullanıcı |
| `LAST_MODIFIED_DATE` | timestamptz |  | Son değişiklik tarihi |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONTENT_ID` | [`CONTENT`](#content) | CONTENT_ID ile eşleşir |
| `CONTENT_ID_TO` | [`CONTENT`](#content) | CONTENT_ID ile eşleşir |
| `CONTENT_ASSOC_TYPE_ID` | [`CONTENT_ASSOC_TYPE`](#content_assoc_type) | CONTENT_ASSOC_TYPE_ID ile eşleşir |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |
| `LAST_MODIFIED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |
| `DATA_SOURCE_ID` | [`DATA_SOURCE`](23-ortak.md#data_source) | DATA_SOURCE_ID ile eşleşir |

## CONTENT_ASSOC_PREDICATE

İçerik ilişkisinin anlamı

**Birincil anahtar:** `CONTENT_ASSOC_PREDICATE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTENT_ASSOC_PREDICATE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## CONTENT_META_DATA

İçeriğin üst verileri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `CONTENT_ID + META_DATA_PREDICATE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTENT_ID` | varchar | 20 | İçerik |
| `META_DATA_VALUE` | varchar | 255 | Üst veri değeri |
| `DATA_SOURCE_ID` | varchar | 20 | Veri kaynağı tanımı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONTENT_ID` | [`CONTENT`](#content) | CONTENT_ID ile eşleşir |
| `DATA_SOURCE_ID` | [`DATA_SOURCE`](23-ortak.md#data_source) | DATA_SOURCE_ID ile eşleşir |

## CONTENT_OPERATION

İçerik işlemleri

**Birincil anahtar:** `CONTENT_OPERATION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTENT_OPERATION_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## CONTENT_PURPOSE

İçeriğin amacı

**Birincil anahtar:** `CONTENT_ID + CONTENT_PURPOSE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTENT_ID` | varchar | 20 | İçerik |
| `CONTENT_PURPOSE_TYPE_ID` | varchar | 20 | İçerik amacı |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONTENT_ID` | [`CONTENT`](#content) | CONTENT_ID ile eşleşir |
| `CONTENT_PURPOSE_TYPE_ID` | [`CONTENT_PURPOSE_TYPE`](#content_purpose_type) | CONTENT_PURPOSE_TYPE_ID ile eşleşir |

## CONTENT_PURPOSE_TYPE

İçerik amacı türleri

**Birincil anahtar:** `CONTENT_PURPOSE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTENT_PURPOSE_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## CONTENT_PURPOSE_OPERATION

İçerik amacına göre izinli işlemler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `CONTENT_PURPOSE_TYPE_ID + CONTENT_OPERATION_ID + ROLE_TYPE_ID + STATUS_ID + PRIVILEGE_ENUM_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTENT_PURPOSE_TYPE_ID` | varchar | 20 | İçerik amacı |
| `CONTENT_OPERATION_ID` | varchar | 20 | İçerik işlemi |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `STATUS_ID` | varchar | 20 | Durum kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONTENT_PURPOSE_TYPE_ID` | [`CONTENT_PURPOSE_TYPE`](#content_purpose_type) | CONTENT_PURPOSE_TYPE_ID ile eşleşir |
| `CONTENT_OPERATION_ID` | [`CONTENT_OPERATION`](#content_operation) | CONTENT_OPERATION_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |

## CONTENT_REVISION

İçerik sürümleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `CONTENT_ID + CONTENT_REVISION_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTENT_ID` | varchar | 20 | İçerik |
| `CONTENT_REVISION_SEQ_ID` | varchar | 20 | Sürüm numarası |
| `COMMENTS` | varchar | 255 | Yorum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONTENT_ID` | [`CONTENT`](#content) | CONTENT_ID ile eşleşir |

## CONTENT_REVISION_ITEM

Sürümde değişen içerikler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `CONTENT_ID + CONTENT_REVISION_SEQ_ID + ITEM_CONTENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTENT_ID` | varchar | 20 | İçerik |
| `CONTENT_REVISION_SEQ_ID` | varchar | 20 | Sürüm numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONTENT_REVISION_SEQ_ID` | [`CONTENT_REVISION`](#content_revision) | CONTENT_ID, CONTENT_REVISION_SEQ_ID birlikte eşleşir |

## CONTENT_SEARCH_CONSTRAINT

Yapılan içerik aramalarının süzgeçleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `CONTENT_SEARCH_RESULT_ID + CONSTRAINT_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTENT_SEARCH_RESULT_ID` | varchar | 20 | İçerik araması |
| `CONSTRAINT_SEQ_ID` | varchar | 20 | Süzgeç sıra numarası |
| `CONSTRAINT_NAME` | varchar | 255 | Süzgeç adı |
| `INFO_STRING` | varchar | 255 | Bilgi metni (adres, telefon veya e-posta) |
| `INCLUDE_SUB_CATEGORIES` | char | 1 | Alt kategoriler dahil mi? (`Y`, `N`) |
| `IS_AND` | char | 1 | Bütün koşullar mı aranıyor? (`Y`, `N`) |
| `LOW_VALUE` | varchar | 60 | Alt değer |
| `HIGH_VALUE` | varchar | 60 | Üst değer |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONTENT_SEARCH_RESULT_ID` | [`CONTENT_SEARCH_RESULT`](#content_search_result) | CONTENT_SEARCH_RESULT_ID ile eşleşir |

## CONTENT_SEARCH_RESULT

Yapılan içerik aramaları

**Birincil anahtar:** `CONTENT_SEARCH_RESULT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTENT_SEARCH_RESULT_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `VISIT_ID` | varchar | 20 | Ziyaret |
| `ORDER_BY_NAME` | varchar | 255 | Sıralama alanı |
| `IS_ASCENDING` | char | 1 | Artan sıralama mı? (`Y`, `N`) |
| `NUM_RESULTS` | numeric | 20,0 | Sonuç sayısı |
| `SECONDS_TOTAL` | float8 |  | Geçen süre (saniye) |
| `SEARCH_DATE` | timestamptz |  | Arama tarihi |

## DATA_RESOURCE

İçeriğin veri kaynağı (metin, dosya, bağlantı)

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `DATA_RESOURCE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DATA_RESOURCE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DATA_RESOURCE_TYPE_ID` | varchar | 20 | Veri kaynağı türü |
| `DATA_TEMPLATE_TYPE_ID` | varchar | 20 | Veri şablonu türü |
| `DATA_CATEGORY_ID` | varchar | 20 | Veri kategorisi |
| `DATA_SOURCE_ID` | varchar | 20 | Veri kaynağı tanımı |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `DATA_RESOURCE_NAME` | varchar | 255 | Veri kaynağının adı |
| `LOCALE_STRING` | varchar | 10 | Dil kodu |
| `MIME_TYPE_ID` | varchar | 255 | Dosya (MIME) türü |
| `CHARACTER_SET_ID` | varchar | 60 | Karakter kümesi |
| `OBJECT_INFO` | varchar | 255 | Dosya yolu veya adres |
| `SURVEY_ID` | varchar | 20 | Anket |
| `SURVEY_RESPONSE_ID` | varchar | 20 | Anket yanıtı |
| `IS_PUBLIC` | char | 1 | Herkese açık mı? (`Y`, `N`) |
| `CREATED_DATE` | timestamptz |  | Oluşturma tarihi |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Oluşturan kullanıcı |
| `LAST_MODIFIED_DATE` | timestamptz |  | Son değişiklik tarihi |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `DATA_RESOURCE_TYPE_ID` | [`DATA_RESOURCE_TYPE`](#data_resource_type) | DATA_RESOURCE_TYPE_ID ile eşleşir |
| `DATA_TEMPLATE_TYPE_ID` | [`DATA_TEMPLATE_TYPE`](#data_template_type) | DATA_TEMPLATE_TYPE_ID ile eşleşir |
| `DATA_CATEGORY_ID` | [`DATA_CATEGORY`](#data_category) | DATA_CATEGORY_ID ile eşleşir |
| `DATA_SOURCE_ID` | [`DATA_SOURCE`](23-ortak.md#data_source) | DATA_SOURCE_ID ile eşleşir |
| `MIME_TYPE_ID` | [`MIME_TYPE`](#mime_type) | MIME_TYPE_ID ile eşleşir |
| `CHARACTER_SET_ID` | [`CHARACTER_SET`](#character_set) | CHARACTER_SET_ID ile eşleşir |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |
| `LAST_MODIFIED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |
| `SURVEY_ID` | [`SURVEY`](#survey) | SURVEY_ID ile eşleşir |
| `SURVEY_RESPONSE_ID` | [`SURVEY_RESPONSE`](#survey_response) | SURVEY_RESPONSE_ID ile eşleşir |

## DATA_RESOURCE_TYPE_ATTR

Veri kaynağı türünün ek özellikleri

**Birincil anahtar:** `DATA_RESOURCE_TYPE_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DATA_RESOURCE_TYPE_ID` | varchar | 20 | Veri kaynağı türü |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DATA_RESOURCE_TYPE_ID` | [`DATA_RESOURCE_TYPE`](#data_resource_type) | DATA_RESOURCE_TYPE_ID ile eşleşir |

## DATA_RESOURCE_TYPE

Veri kaynağı türleri

**Birincil anahtar:** `DATA_RESOURCE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DATA_RESOURCE_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## DATA_RESOURCE_ROLE

Veri kaynağı ile ilgili kişiler ve rolleri

**Birincil anahtar:** `DATA_RESOURCE_ID + PARTY_ID + ROLE_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DATA_RESOURCE_ID` | varchar | 20 | Veri kaynağı |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DATA_RESOURCE_ID` | [`DATA_RESOURCE`](#data_resource) | DATA_RESOURCE_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |

## DATA_RESOURCE_ATTRIBUTE

Veri kaynağı kaydının ek özellikleri

**Birincil anahtar:** `DATA_RESOURCE_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DATA_RESOURCE_ID` | varchar | 20 | Veri kaynağı |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |
| `ATTR_DESCRIPTION` | varchar | 255 | Özellik açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DATA_RESOURCE_ID` | [`DATA_RESOURCE`](#data_resource) | DATA_RESOURCE_ID ile eşleşir |

## AUDIO_DATA_RESOURCE

Ses verileri

**Birincil anahtar:** `DATA_RESOURCE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DATA_RESOURCE_ID` | varchar | 20 | Veri kaynağı |
| `AUDIO_DATA` | bytea |  | Ses verisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DATA_RESOURCE_ID` | [`DATA_RESOURCE`](#data_resource) | DATA_RESOURCE_ID ile eşleşir |

## IMAGE_DATA_RESOURCE

Görsel verileri

**Birincil anahtar:** `DATA_RESOURCE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DATA_RESOURCE_ID` | varchar | 20 | Veri kaynağı |
| `IMAGE_DATA` | bytea |  | Görsel verisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DATA_RESOURCE_ID` | [`DATA_RESOURCE`](#data_resource) | DATA_RESOURCE_ID ile eşleşir |

## VIDEO_DATA_RESOURCE

Video verileri

**Birincil anahtar:** `DATA_RESOURCE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DATA_RESOURCE_ID` | varchar | 20 | Veri kaynağı |
| `VIDEO_DATA` | bytea |  | Video verisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DATA_RESOURCE_ID` | [`DATA_RESOURCE`](#data_resource) | DATA_RESOURCE_ID ile eşleşir |

## OTHER_DATA_RESOURCE

Diğer ikili veriler

**Birincil anahtar:** `DATA_RESOURCE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DATA_RESOURCE_ID` | varchar | 20 | Veri kaynağı |
| `DATA_RESOURCE_CONTENT` | bytea |  | İkili veri |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DATA_RESOURCE_ID` | [`DATA_RESOURCE`](#data_resource) | DATA_RESOURCE_ID ile eşleşir |

## ELECTRONIC_TEXT

Metin verileri

**Birincil anahtar:** `DATA_RESOURCE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DATA_RESOURCE_ID` | varchar | 20 | Veri kaynağı |
| `TEXT_DATA` | text |  | Metin |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DATA_RESOURCE_ID` | [`DATA_RESOURCE`](#data_resource) | DATA_RESOURCE_ID ile eşleşir |

## DATA_RESOURCE_META_DATA

Veri kaynağının üst verileri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `DATA_RESOURCE_ID + META_DATA_PREDICATE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DATA_RESOURCE_ID` | varchar | 20 | Veri kaynağı |
| `META_DATA_VALUE` | varchar | 255 | Üst veri değeri |
| `DATA_SOURCE_ID` | varchar | 20 | Veri kaynağı tanımı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DATA_RESOURCE_ID` | [`DATA_RESOURCE`](#data_resource) | DATA_RESOURCE_ID ile eşleşir |
| `DATA_SOURCE_ID` | [`DATA_SOURCE`](23-ortak.md#data_source) | DATA_SOURCE_ID ile eşleşir |

## DATA_RESOURCE_PURPOSE

Veri kaynağının amacı

**Birincil anahtar:** `DATA_RESOURCE_ID + CONTENT_PURPOSE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DATA_RESOURCE_ID` | varchar | 20 | Veri kaynağı |
| `CONTENT_PURPOSE_TYPE_ID` | varchar | 20 | İçerik amacı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DATA_RESOURCE_ID` | [`DATA_RESOURCE`](#data_resource) | DATA_RESOURCE_ID ile eşleşir |
| `CONTENT_PURPOSE_TYPE_ID` | [`CONTENT_PURPOSE_TYPE`](#content_purpose_type) | CONTENT_PURPOSE_TYPE_ID ile eşleşir |

## DATA_CATEGORY

Veri kategorileri

**Birincil anahtar:** `DATA_CATEGORY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DATA_CATEGORY_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_CATEGORY_ID` | varchar | 20 | Üst kategori |
| `CATEGORY_NAME` | varchar | 100 | Kategori adı |

## DATA_TEMPLATE_TYPE

Veri şablonu türleri

**Birincil anahtar:** `DATA_TEMPLATE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DATA_TEMPLATE_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `EXTENSION` | varchar | 60 | Uzantı veya dahili numara |

## CHARACTER_SET

Karakter kümeleri

**Birincil anahtar:** `CHARACTER_SET_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CHARACTER_SET_ID` | varchar | 60 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## FILE_EXTENSION

Dosya uzantıları

**Birincil anahtar:** `FILE_EXTENSION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FILE_EXTENSION_ID` | varchar | 60 | Kaydın kodu (birincil anahtar) |
| `MIME_TYPE_ID` | varchar | 255 | Dosya (MIME) türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `MIME_TYPE_ID` | [`MIME_TYPE`](#mime_type) | MIME_TYPE_ID ile eşleşir |

## MIME_TYPE

Dosya (MIME) türleri

**Birincil anahtar:** `MIME_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `MIME_TYPE_ID` | varchar | 255 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## MIME_TYPE_HTML_TEMPLATE

Dosya türünün HTML şablonu

**Birincil anahtar:** `MIME_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `MIME_TYPE_ID` | varchar | 255 | Dosya (MIME) türü |
| `TEMPLATE_LOCATION` | varchar | 255 | Şablon dosyası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `MIME_TYPE_ID` | [`MIME_TYPE`](#mime_type) | MIME_TYPE_ID ile eşleşir |

## META_DATA_PREDICATE

Üst veri tanımları

**Birincil anahtar:** `META_DATA_PREDICATE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `META_DATA_PREDICATE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## DOCUMENT

Belgeler

**Birincil anahtar:** `DOCUMENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DOCUMENT_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DOCUMENT_TYPE_ID` | varchar | 20 | Belge türü |
| `DATE_CREATED` | timestamptz |  | Oluşturma tarihi |
| `COMMENTS` | varchar | 255 | Yorum |
| `DOCUMENT_LOCATION` | varchar | 255 | Belgenin yeri |
| `DOCUMENT_TEXT` | varchar | 255 | Belge metni |
| `IMAGE_DATA` | bytea |  | Görsel verisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DOCUMENT_TYPE_ID` | [`DOCUMENT_TYPE`](#document_type) | DOCUMENT_TYPE_ID ile eşleşir |

## DOCUMENT_TYPE_ATTR

Belge türünün ek özellikleri

**Birincil anahtar:** `DOCUMENT_TYPE_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DOCUMENT_TYPE_ID` | varchar | 20 | Belge türü |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DOCUMENT_TYPE_ID` | [`DOCUMENT_TYPE`](#document_type) | DOCUMENT_TYPE_ID ile eşleşir |

## DOCUMENT_TYPE

Belge türleri

**Birincil anahtar:** `DOCUMENT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DOCUMENT_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## DOCUMENT_ATTRIBUTE

Belge kaydının ek özellikleri

**Birincil anahtar:** `DOCUMENT_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DOCUMENT_ID` | varchar | 20 | Belge |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |
| `ATTR_DESCRIPTION` | varchar | 255 | Özellik açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DOCUMENT_ID` | [`DOCUMENT`](#document) | DOCUMENT_ID ile eşleşir |

## WEB_PREFERENCE_TYPE

Web tercih türleri

**Birincil anahtar:** `WEB_PREFERENCE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WEB_PREFERENCE_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## WEB_USER_PREFERENCE

Ziyaretçinin web tercihleri

**Birincil anahtar:** `USER_LOGIN_ID + PARTY_ID + VISIT_ID + WEB_PREFERENCE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `USER_LOGIN_ID` | varchar | 255 | Kullanıcı |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `VISIT_ID` | varchar | 20 | Ziyaret |
| `WEB_PREFERENCE_TYPE_ID` | varchar | 20 | Web tercih türü |
| `WEB_PREFERENCE_VALUE` | varchar | 255 | Tercih değeri |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `WEB_PREFERENCE_TYPE_ID` | [`WEB_PREFERENCE_TYPE`](#web_preference_type) | WEB_PREFERENCE_TYPE_ID ile eşleşir |
| `USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |

## SURVEY

Anketler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `SURVEY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SURVEY_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `SURVEY_NAME` | varchar | 100 | Anket adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `COMMENTS` | varchar | 255 | Yorum |
| `IS_ANONYMOUS` | char | 1 | Adsız mı? (`Y`, `N`) |
| `ALLOW_MULTIPLE` | char | 1 | Birden çok yanıt verilebilir mi? (`Y`, `N`) |
| `ALLOW_UPDATE` | char | 1 | Yanıt değiştirilebilir mi? (`Y`, `N`) |

## SURVEY_APPL_TYPE

Anket kullanım türleri

**Birincil anahtar:** `SURVEY_APPL_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SURVEY_APPL_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## SURVEY_MULTI_RESP

Çok seçenekli yanıt grupları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `SURVEY_ID + SURVEY_MULTI_RESP_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SURVEY_ID` | varchar | 20 | Anket |
| `SURVEY_MULTI_RESP_ID` | varchar | 20 | Yanıt grubu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SURVEY_ID` | [`SURVEY`](#survey) | SURVEY_ID ile eşleşir |

## SURVEY_MULTI_RESP_COLUMN

Çok seçenekli yanıt sütunları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `SURVEY_ID + SURVEY_MULTI_RESP_ID + SURVEY_MULTI_RESP_COL_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SURVEY_ID` | varchar | 20 | Anket |
| `SURVEY_MULTI_RESP_ID` | varchar | 20 | Yanıt grubu |
| `SURVEY_MULTI_RESP_COL_ID` | varchar | 20 | Yanıt sütunu |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SURVEY_MULTI_RESP_ID` | [`SURVEY_MULTI_RESP`](#survey_multi_resp) | SURVEY_ID, SURVEY_MULTI_RESP_ID birlikte eşleşir |

## SURVEY_PAGE

Anket sayfaları

**Birincil anahtar:** `SURVEY_ID + SURVEY_PAGE_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SURVEY_ID` | varchar | 20 | Anket |
| `SURVEY_PAGE_SEQ_ID` | varchar | 20 | Sayfa numarası |
| `PAGE_NAME` | varchar | 100 | Sayfa adı |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SURVEY_ID` | [`SURVEY`](#survey) | SURVEY_ID ile eşleşir |

## SURVEY_QUESTION

Anket soruları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `SURVEY_QUESTION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SURVEY_QUESTION_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `SURVEY_QUESTION_CATEGORY_ID` | varchar | 20 | Soru kategorisi |
| `SURVEY_QUESTION_TYPE_ID` | varchar | 20 | Anket sorusu türü |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `QUESTION` | text |  | Soru |
| `HINT` | text |  | İpucu |
| `ENUM_TYPE_ID` | varchar | 20 | Seçenek listesinin türü |
| `GEO_ID` | varchar | 20 | Bölge |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SURVEY_QUESTION_TYPE_ID` | [`SURVEY_QUESTION_TYPE`](#survey_question_type) | SURVEY_QUESTION_TYPE_ID ile eşleşir |
| `SURVEY_QUESTION_CATEGORY_ID` | [`SURVEY_QUESTION_CATEGORY`](#survey_question_category) | SURVEY_QUESTION_CATEGORY_ID ile eşleşir |
| `GEO_ID` | [`GEO`](23-ortak.md#geo) | GEO_ID ile eşleşir |

## SURVEY_QUESTION_TYPE

Anket sorusu türleri

**Birincil anahtar:** `SURVEY_QUESTION_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SURVEY_QUESTION_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## SURVEY_QUESTION_APPL

Ankette kullanılan sorular

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `SURVEY_ID + SURVEY_QUESTION_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SURVEY_ID` | varchar | 20 | Anket |
| `SURVEY_QUESTION_ID` | varchar | 20 | Anket sorusu |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `SURVEY_PAGE_SEQ_ID` | varchar | 20 | Sayfa numarası |
| `SURVEY_MULTI_RESP_ID` | varchar | 20 | Yanıt grubu |
| `SURVEY_MULTI_RESP_COL_ID` | varchar | 20 | Yanıt sütunu |
| `REQUIRED_FIELD` | char | 1 | Zorunlu mu? (`Y`, `N`) |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SURVEY_ID` | [`SURVEY`](#survey) | SURVEY_ID ile eşleşir |
| `SURVEY_QUESTION_ID` | [`SURVEY_QUESTION`](#survey_question) | SURVEY_QUESTION_ID ile eşleşir |
| `SURVEY_PAGE_SEQ_ID` | [`SURVEY_PAGE`](#survey_page) | SURVEY_ID, SURVEY_PAGE_SEQ_ID birlikte eşleşir |
| `SURVEY_MULTI_RESP_ID` | [`SURVEY_MULTI_RESP`](#survey_multi_resp) | SURVEY_ID, SURVEY_MULTI_RESP_ID birlikte eşleşir |
| `SURVEY_MULTI_RESP_COL_ID` | [`SURVEY_MULTI_RESP_COLUMN`](#survey_multi_resp_column) | SURVEY_ID, SURVEY_MULTI_RESP_ID, SURVEY_MULTI_RESP_COL_ID birlikte eşleşir |

## SURVEY_QUESTION_CATEGORY

Soru kategorileri

**Birincil anahtar:** `SURVEY_QUESTION_CATEGORY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SURVEY_QUESTION_CATEGORY_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_CATEGORY_ID` | varchar | 20 | Üst kategori |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## SURVEY_QUESTION_OPTION

Soru seçenekleri

**Birincil anahtar:** `SURVEY_QUESTION_ID + SURVEY_OPTION_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SURVEY_QUESTION_ID` | varchar | 20 | Anket sorusu |
| `SURVEY_OPTION_SEQ_ID` | varchar | 20 | Seçenek numarası |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |
| `AMOUNT_BASE` | numeric | 18,2 | Temel tutar |
| `AMOUNT_BASE_UOM_ID` | varchar | 20 | Temel tutar (birim) |
| `WEIGHT_FACTOR` | float8 |  | Ağırlık katsayısı |
| `DURATION` | numeric | 20,0 | Süre |
| `DURATION_UOM_ID` | varchar | 20 | Süre birimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SURVEY_QUESTION_ID` | [`SURVEY_QUESTION`](#survey_question) | SURVEY_QUESTION_ID ile eşleşir |

## SURVEY_RESPONSE

Anket yanıtları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `SURVEY_RESPONSE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SURVEY_RESPONSE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `SURVEY_ID` | varchar | 20 | Anket |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `RESPONSE_DATE` | timestamptz |  | Yanıt tarihi |
| `LAST_MODIFIED_DATE` | timestamptz |  | Son değişiklik tarihi |
| `GENERAL_FEEDBACK` | text |  | Genel görüş |
| `ORDER_ID` | varchar | 20 | Sipariş |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Sipariş satır numarası |
| `STATUS_ID` | varchar | 20 | Durum kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](10-siparis.md#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID birlikte eşleşir |
| `ORDER_ID` | [`ORDER_HEADER`](10-siparis.md#order_header) | ORDER_ID ile eşleşir |
| `SURVEY_ID` | [`SURVEY`](#survey) | SURVEY_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |

## SURVEY_RESPONSE_ANSWER

Sorulara verilen yanıtlar

**Birincil anahtar:** `SURVEY_RESPONSE_ID + SURVEY_QUESTION_ID + SURVEY_MULTI_RESP_COL_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SURVEY_RESPONSE_ID` | varchar | 20 | Anket yanıtı |
| `SURVEY_QUESTION_ID` | varchar | 20 | Anket sorusu |
| `SURVEY_MULTI_RESP_COL_ID` | varchar | 20 | Yanıt sütunu |
| `SURVEY_MULTI_RESP_ID` | varchar | 20 | Yanıt grubu |
| `BOOLEAN_RESPONSE` | char | 1 | Evet veya hayır yanıtı |
| `CURRENCY_RESPONSE` | numeric | 18,2 | Tutar yanıtı |
| `FLOAT_RESPONSE` | float8 |  | Ondalık yanıt |
| `NUMERIC_RESPONSE` | numeric | 20,0 | Sayı yanıtı |
| `TEXT_RESPONSE` | text |  | Metin yanıtı |
| `SURVEY_OPTION_SEQ_ID` | varchar | 20 | Seçenek numarası |
| `CONTENT_ID` | varchar | 20 | İçerik |
| `ANSWERED_DATE` | timestamptz |  | Yanıtlanma tarihi |
| `AMOUNT_BASE` | numeric | 18,2 | Temel tutar |
| `AMOUNT_BASE_UOM_ID` | varchar | 20 | Temel tutar (birim) |
| `WEIGHT_FACTOR` | float8 |  | Ağırlık katsayısı |
| `DURATION` | numeric | 20,0 | Süre |
| `DURATION_UOM_ID` | varchar | 20 | Süre birimi |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SURVEY_RESPONSE_ID` | [`SURVEY_RESPONSE`](#survey_response) | SURVEY_RESPONSE_ID ile eşleşir |
| `SURVEY_QUESTION_ID` | [`SURVEY_QUESTION`](#survey_question) | SURVEY_QUESTION_ID ile eşleşir |
| `SURVEY_OPTION_SEQ_ID` | [`SURVEY_QUESTION_OPTION`](#survey_question_option) | SURVEY_QUESTION_ID, SURVEY_OPTION_SEQ_ID birlikte eşleşir |
| `CONTENT_ID` | [`CONTENT`](#content) | CONTENT_ID ile eşleşir |

## SURVEY_TRIGGER

Anketin gösterildiği anlar

**Birincil anahtar:** `SURVEY_ID + SURVEY_APPL_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SURVEY_ID` | varchar | 20 | Anket |
| `SURVEY_APPL_TYPE_ID` | varchar | 20 | Anket kullanım türü |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SURVEY_ID` | [`SURVEY`](#survey) | SURVEY_ID ile eşleşir |
| `SURVEY_APPL_TYPE_ID` | [`SURVEY_APPL_TYPE`](#survey_appl_type) | SURVEY_APPL_TYPE_ID ile eşleşir |

## WEB_SITE_CONTENT

Web sitesindeki içerikler

**Birincil anahtar:** `WEB_SITE_ID + CONTENT_ID + WEB_SITE_CONTENT_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WEB_SITE_ID` | varchar | 20 | Web sitesi |
| `CONTENT_ID` | varchar | 20 | İçerik |
| `WEB_SITE_CONTENT_TYPE_ID` | varchar | 20 | Web sitesi içeriği türü |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `WEB_SITE_ID` | [`WEB_SITE`](24-sistem.md#web_site) | WEB_SITE_ID ile eşleşir |
| `CONTENT_ID` | [`CONTENT`](#content) | CONTENT_ID ile eşleşir |
| `WEB_SITE_CONTENT_TYPE_ID` | [`WEB_SITE_CONTENT_TYPE`](24-sistem.md#web_site_content_type) | WEB_SITE_CONTENT_TYPE_ID ile eşleşir |

## WEB_SITE_PATH_ALIAS

Web adresi yönlendirmeleri

**Birincil anahtar:** `WEB_SITE_ID + PATH_ALIAS + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WEB_SITE_ID` | varchar | 20 | Web sitesi |
| `PATH_ALIAS` | varchar | 255 | Yönlendirilen yol |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `ALIAS_TO` | varchar | 255 | Hedef yol |
| `CONTENT_ID` | varchar | 20 | İçerik |
| `MAP_KEY` | varchar | 100 | Eşleştirme anahtarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `WEB_SITE_ID` | [`WEB_SITE`](24-sistem.md#web_site) | WEB_SITE_ID ile eşleşir |
| `CONTENT_ID` | [`CONTENT`](#content) | CONTENT_ID ile eşleşir |

## WEB_SITE_PUBLISH_POINT

Web sitesinin yayın bilgileri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `CONTENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTENT_ID` | varchar | 20 | İçerik |
| `TEMPLATE_TITLE` | varchar | 255 | Şablon başlığı |
| `STYLE_SHEET_FILE` | varchar | 255 | Biçim (CSS) dosyası |
| `LOGO` | varchar | 255 | Logo |
| `CONTENT_DEPT` | varchar | 20 | Bölüm adı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONTENT_ID` | [`CONTENT`](#content) | CONTENT_ID ile eşleşir |

## WEB_ANALYTICS_CONFIG

Web analiz ayarları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `WEB_SITE_ID + WEB_ANALYTICS_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WEB_SITE_ID` | varchar | 20 | Web sitesi |
| `WEB_ANALYTICS_TYPE_ID` | varchar | 20 | Web analiz türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `WEB_ANALYTICS_TYPE_ID` | [`WEB_ANALYTICS_TYPE`](#web_analytics_type) | WEB_ANALYTICS_TYPE_ID ile eşleşir |
| `WEB_SITE_ID` | [`WEB_SITE`](24-sistem.md#web_site) | WEB_SITE_ID ile eşleşir |

## WEB_ANALYTICS_TYPE

Web analiz türleri

**Birincil anahtar:** `WEB_ANALYTICS_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WEB_ANALYTICS_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## WEB_SITE_ROLE

Web sitesinin sorumluları ve rolleri

**Birincil anahtar:** `PARTY_ID + ROLE_TYPE_ID + WEB_SITE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `WEB_SITE_ID` | varchar | 20 | Web sitesi |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |
| `PARTY_ID` | [`PERSON`](01-kisi.md#person) | PARTY_ID ile eşleşir |
| `PARTY_ID` | [`PARTY_GROUP`](01-kisi.md#party_group) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |
| `WEB_SITE_ID` | [`WEB_SITE`](24-sistem.md#web_site) | WEB_SITE_ID ile eşleşir |

## CONTENT_ASSOC_TYPE

İçerik ilişkisi türleri

**Birincil anahtar:** `CONTENT_ASSOC_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTENT_ASSOC_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
