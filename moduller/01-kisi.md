# Kişi ve Kuruluş Modülü

[← Ana sayfa](../README.md) · 37 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`PARTY`](#party) | Kişi ve kuruluşların ana kaydı (müşteri, tedarikçi, çalışan, şirket) | 12 |
| [`PARTY_TYPE_ATTR`](#party_type_attr) | Kişi veya kuruluş türünün ek özellikleri | 3 |
| [`PARTY_TYPE`](#party_type) | Kişi veya kuruluş türleri | 4 |
| [`PARTY_NOTE`](#party_note) | Kişi veya kuruluş notları | 2 |
| [`PARTY_CONTENT_TYPE`](#party_content_type) | Kişi veya kuruluş içeriği türleri | 3 |
| [`PARTY_CONTENT`](#party_content) | Kişi veya kuruluş kaydına bağlı içerikler (belge, görsel, metin) | 5 |
| [`PARTY_ATTRIBUTE`](#party_attribute) | Kişi veya kuruluş kaydının ek özellikleri | 4 |
| [`PERSON`](#person) | Kişilerin adı, doğum tarihi ve kişisel bilgileri | 24 |
| [`PARTY_GROUP`](#party_group) | Kuruluşların adı ve bilgileri | 9 |
| [`PARTY_ROLE`](#party_role) | Kişi ve kuruluşların rolleri (müşteri, tedarikçi, satış temsilcisi) | 2 |
| [`ROLE_TYPE`](#role_type) | Rol türleri | 4 |
| [`ROLE_TYPE_ATTR`](#role_type_attr) | Rol türlerinin ek özellikleri | 3 |
| [`PARTY_RELATIONSHIP`](#party_relationship) | Kişi ve kuruluşlar arasındaki ilişkiler | 13 |
| [`PARTY_RELATIONSHIP_TYPE`](#party_relationship_type) | İlişki türleri | 5 |
| [`PARTY_IDENTIFICATION`](#party_identification) | Vergi numarası gibi kimlik numaraları | 3 |
| [`PARTY_IDENTIFICATION_TYPE`](#party_identification_type) | Kimlik numarası türleri | 4 |
| [`PARTY_STATUS`](#party_status) | Kişi ve kuruluşların durum geçmişi | 4 |
| [`PARTY_CLASSIFICATION`](#party_classification) | Kişi ve kuruluşların sınıfları | 4 |
| [`PARTY_CLASSIFICATION_GROUP`](#party_classification_group) | Sınıf grupları | 4 |
| [`PARTY_CLASSIFICATION_TYPE`](#party_classification_type) | Sınıf türleri | 4 |
| [`PARTY_CARRIER_ACCOUNT`](#party_carrier_account) | Taşıyıcılardaki hesap numaraları | 5 |
| [`PARTY_DATA_SOURCE`](#party_data_source) | Kaydın geldiği veri kaynakları | 5 |
| [`PARTY_NAME_HISTORY`](#party_name_history) | Ad değişikliği geçmişi | 8 |
| [`PARTY_PROFILE_DEFAULT`](#party_profile_default) | Mağaza bazında varsayılan adres, ödeme ve sevkiyat seçimleri | 6 |
| [`PARTY_ICS_AVS_OVERRIDE`](#party_ics_avs_override) | Kart adres doğrulamasında kişiye özel ayar | 2 |
| [`PARTY_INVITATION`](#party_invitation) | Davetler | 6 |
| [`PARTY_INVITATION_GROUP_ASSOC`](#party_invitation_group_assoc) | Davetin bağlı olduğu kuruluşlar | 2 |
| [`PARTY_INVITATION_ROLE_ASSOC`](#party_invitation_role_assoc) | Davetle verilecek roller | 2 |
| [`PARTY_NEED`](#party_need) | Kişilerin bildirdiği ihtiyaçlar | 10 |
| [`VENDOR`](#vendor) | Pazar yerinde satış yapan satıcıların bilgileri | 2 |
| [`AFFILIATE`](#affiliate) | Satış ortakları | 4 |
| [`ADDRESS_MATCH_MAP`](#address_match_map) | Adres karşılaştırmada kullanılan kısaltmalar | 2 |
| [`MARITAL_STATUS`](#marital_status) | Medeni durum kayıtları | 4 |
| [`NEED_TYPE`](#need_type) | İhtiyaç türleri | 2 |
| [`PARTY_GEO_POINT`](#party_geo_point) | Kişi ve kuruluşların konumları | 4 |
| [`PRIORITY_TYPE`](#priority_type) | Öncelik türleri | 2 |
| [`MARITAL_STATUS_TYPE`](#marital_status_type) | Medeni durum türleri | 4 |

## PARTY

Kişi ve kuruluşların ana kaydı (müşteri, tedarikçi, çalışan, şirket)

**Birincil anahtar:** `PARTY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARTY_TYPE_ID` | varchar | 20 | Kişi veya kuruluş türü |
| `EXTERNAL_ID` | varchar | 20 | Dış sistemdeki kod |
| `PREFERRED_CURRENCY_UOM_ID` | varchar | 20 | Tercih edilen para birimi |
| `DESCRIPTION` | text |  | Açıklama |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `CREATED_DATE` | timestamptz |  | Oluşturma tarihi |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Oluşturan kullanıcı |
| `LAST_MODIFIED_DATE` | timestamptz |  | Son değişiklik tarihi |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Son değiştiren kullanıcı |
| `DATA_SOURCE_ID` | varchar | 20 | Veri kaynağı tanımı |
| `IS_UNREAD` | char | 1 | Okunmadı mı? (`Y`, `N`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_TYPE_ID` | [`PARTY_TYPE`](#party_type) | PARTY_TYPE_ID ile eşleşir |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |
| `LAST_MODIFIED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |
| `PREFERRED_CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `DATA_SOURCE_ID` | [`DATA_SOURCE`](23-ortak.md#data_source) | DATA_SOURCE_ID ile eşleşir |

## PARTY_TYPE_ATTR

Kişi veya kuruluş türünün ek özellikleri

**Birincil anahtar:** `PARTY_TYPE_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_TYPE_ID` | varchar | 20 | Kişi veya kuruluş türü |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_TYPE_ID` | [`PARTY_TYPE`](#party_type) | PARTY_TYPE_ID ile eşleşir |

## PARTY_TYPE

Kişi veya kuruluş türleri

**Birincil anahtar:** `PARTY_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## PARTY_NOTE

Kişi veya kuruluş notları

**Birincil anahtar:** `PARTY_ID + NOTE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `NOTE_ID` | varchar | 20 | Not |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`PARTY`](#party) | PARTY_ID ile eşleşir |
| `NOTE_ID` | [`NOTE_DATA`](23-ortak.md#note_data) | NOTE_ID ile eşleşir |

## PARTY_CONTENT_TYPE

Kişi veya kuruluş içeriği türleri

**Birincil anahtar:** `PARTY_CONTENT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_CONTENT_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## PARTY_CONTENT

Kişi veya kuruluş kaydına bağlı içerikler (belge, görsel, metin)

**Birincil anahtar:** `PARTY_ID + CONTENT_ID + PARTY_CONTENT_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `CONTENT_ID` | varchar | 20 | İçerik |
| `PARTY_CONTENT_TYPE_ID` | varchar | 20 | Kişi veya kuruluş içeriği türü |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`PARTY`](#party) | PARTY_ID ile eşleşir |
| `CONTENT_ID` | [`CONTENT`](22-icerik.md#content) | CONTENT_ID ile eşleşir |
| `PARTY_CONTENT_TYPE_ID` | [`PARTY_CONTENT_TYPE`](#party_content_type) | PARTY_CONTENT_TYPE_ID ile eşleşir |

## PARTY_ATTRIBUTE

Kişi veya kuruluş kaydının ek özellikleri

**Birincil anahtar:** `PARTY_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |
| `ATTR_DESCRIPTION` | varchar | 255 | Özellik açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`PARTY`](#party) | PARTY_ID ile eşleşir |

## PERSON

Kişilerin adı, doğum tarihi ve kişisel bilgileri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PARTY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `SALUTATION` | varchar | 100 | Selamlama |
| `FIRST_NAME` | varchar | 100 | Ad |
| `MIDDLE_NAME` | varchar | 100 | İkinci ad |
| `LAST_NAME` | varchar | 100 | Soyadı |
| `PERSONAL_TITLE` | varchar | 100 | Hitap |
| `SUFFIX` | varchar | 100 | Son ek |
| `NICKNAME` | varchar | 100 | Takma ad |
| `FIRST_NAME_LOCAL` | varchar | 100 | Yerel yazımla ad |
| `MIDDLE_NAME_LOCAL` | varchar | 100 | Yerel yazımla ikinci ad |
| `LAST_NAME_LOCAL` | varchar | 100 | Yerel yazımla soyadı |
| `MEMBER_ID` | varchar | 20 | Üye numarası |
| `GENDER` | char | 1 | Cinsiyet |
| `BIRTH_DATE` | date |  | Doğum tarihi |
| `DECEASED_DATE` | date |  | Vefat tarihi |
| `HEIGHT` | float8 |  | Boy |
| `WEIGHT` | float8 |  | Ağırlık |
| `MOTHERS_MAIDEN_NAME` | varchar | 255 | Anne kızlık soyadı |
| `MARITAL_STATUS_TYPE_ID` | varchar | 20 | Tür kodu |
| `SOCIAL_SECURITY_NUMBER` | varchar | 255 | Sosyal güvenlik numarası |
| `PASSPORT_NUMBER` | varchar | 255 | Pasaport numarası |
| `PASSPORT_EXPIRE_DATE` | date |  | Pasaportun bitiş tarihi |
| `COMMENTS` | varchar | 255 | Yorum |
| `OCCUPATION` | varchar | 100 | Meslek |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`PARTY`](#party) | PARTY_ID ile eşleşir |
| `MARITAL_STATUS_TYPE_ID` | [`MARITAL_STATUS_TYPE`](#marital_status_type) | MARITAL_STATUS_TYPE_ID ile eşleşir |

## PARTY_GROUP

Kuruluşların adı ve bilgileri

**Birincil anahtar:** `PARTY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `GROUP_NAME` | varchar | 100 | Grup adı |
| `GROUP_NAME_LOCAL` | varchar | 100 | Yerel dildeki grup adı |
| `OFFICE_SITE_NAME` | varchar | 100 | Ofis veya şube adı |
| `ANNUAL_REVENUE` | numeric | 18,2 | Yıllık gelir |
| `NUM_EMPLOYEES` | numeric | 20,0 | Çalışan sayısı |
| `TICKER_SYMBOL` | varchar | 10 | Borsa kodu |
| `COMMENTS` | varchar | 255 | Yorum |
| `LOGO_IMAGE_URL` | varchar | 2000 | Logo görseli |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`PARTY`](#party) | PARTY_ID ile eşleşir |

## PARTY_ROLE

Kişi ve kuruluşların rolleri (müşteri, tedarikçi, satış temsilcisi)

**Birincil anahtar:** `PARTY_ID + ROLE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`PARTY`](#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](#role_type) | ROLE_TYPE_ID ile eşleşir |

## ROLE_TYPE

Rol türleri

**Birincil anahtar:** `ROLE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ROLE_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## ROLE_TYPE_ATTR

Rol türlerinin ek özellikleri

**Birincil anahtar:** `ROLE_TYPE_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](#role_type) | ROLE_TYPE_ID ile eşleşir |

## PARTY_RELATIONSHIP

Kişi ve kuruluşlar arasındaki ilişkiler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PARTY_ID_FROM + PARTY_ID_TO + ROLE_TYPE_ID_FROM + ROLE_TYPE_ID_TO + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_ID_FROM` | varchar | 20 | İlişkinin ilk tarafı |
| `PARTY_ID_TO` | varchar | 20 | İlişkinin ikinci tarafı |
| `ROLE_TYPE_ID_FROM` | varchar | 20 | İlk tarafın rolü |
| `ROLE_TYPE_ID_TO` | varchar | 20 | İkinci tarafın rolü |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `RELATIONSHIP_NAME` | varchar | 100 | İlişkinin adı |
| `SECURITY_GROUP_ID` | varchar | 20 | Yetki grubu |
| `PRIORITY_TYPE_ID` | varchar | 20 | Öncelik türü |
| `PARTY_RELATIONSHIP_TYPE_ID` | varchar | 20 | İlişki türü |
| `POSITION_TITLE` | varchar | 100 | Görev unvanı |
| `COMMENTS` | varchar | 255 | Yorum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID_FROM` | [`PARTY`](#party) | PARTY_ID ile eşleşir |
| `PARTY_ID_TO` | [`PARTY`](#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID_FROM` | [`ROLE_TYPE`](#role_type) | ROLE_TYPE_ID ile eşleşir |
| `ROLE_TYPE_ID_TO` | [`ROLE_TYPE`](#role_type) | ROLE_TYPE_ID ile eşleşir |
| `ROLE_TYPE_ID_FROM` | [`PARTY_ROLE`](#party_role) | PARTY_ID_FROM, ROLE_TYPE_ID_FROM birlikte eşleşir |
| `ROLE_TYPE_ID_TO` | [`PARTY_ROLE`](#party_role) | PARTY_ID_TO, ROLE_TYPE_ID_TO birlikte eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `PRIORITY_TYPE_ID` | [`PRIORITY_TYPE`](#priority_type) | PRIORITY_TYPE_ID ile eşleşir |
| `PARTY_RELATIONSHIP_TYPE_ID` | [`PARTY_RELATIONSHIP_TYPE`](#party_relationship_type) | PARTY_RELATIONSHIP_TYPE_ID ile eşleşir |
| `SECURITY_GROUP_ID` | [`SECURITY_GROUP`](24-sistem.md#security_group) | GROUP_ID ile eşleşir |

## PARTY_RELATIONSHIP_TYPE

İlişki türleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PARTY_RELATIONSHIP_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_RELATIONSHIP_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `PARTY_RELATIONSHIP_NAME` | varchar | 100 | İlişkinin adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## PARTY_IDENTIFICATION

Vergi numarası gibi kimlik numaraları

**Birincil anahtar:** `PARTY_ID + PARTY_IDENTIFICATION_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `PARTY_IDENTIFICATION_TYPE_ID` | varchar | 20 | Kimlik numarası türü |
| `ID_VALUE` | varchar | 60 | Kod değeri (barkod, vergi numarası) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_IDENTIFICATION_TYPE_ID` | [`PARTY_IDENTIFICATION_TYPE`](#party_identification_type) | PARTY_IDENTIFICATION_TYPE_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](#party) | PARTY_ID ile eşleşir |

## PARTY_IDENTIFICATION_TYPE

Kimlik numarası türleri

**Birincil anahtar:** `PARTY_IDENTIFICATION_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_IDENTIFICATION_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## PARTY_STATUS

Kişi ve kuruluşların durum geçmişi

**Birincil anahtar:** `STATUS_ID + PARTY_ID + STATUS_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `STATUS_DATE` | timestamptz |  | Durum tarihi |
| `CHANGE_BY_USER_LOGIN_ID` | varchar | 255 | Değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](#party) | PARTY_ID ile eşleşir |
| `CHANGE_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |

## PARTY_CLASSIFICATION

Kişi ve kuruluşların sınıfları

**Birincil anahtar:** `PARTY_ID + PARTY_CLASSIFICATION_GROUP_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `PARTY_CLASSIFICATION_GROUP_ID` | varchar | 20 | Sınıf grubu |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`PARTY`](#party) | PARTY_ID ile eşleşir |
| `PARTY_CLASSIFICATION_GROUP_ID` | [`PARTY_CLASSIFICATION_GROUP`](#party_classification_group) | PARTY_CLASSIFICATION_GROUP_ID ile eşleşir |

## PARTY_CLASSIFICATION_GROUP

Sınıf grupları

**Birincil anahtar:** `PARTY_CLASSIFICATION_GROUP_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_CLASSIFICATION_GROUP_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARTY_CLASSIFICATION_TYPE_ID` | varchar | 20 | Sınıf türü |
| `PARENT_GROUP_ID` | varchar | 20 | Üst grup |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_CLASSIFICATION_TYPE_ID` | [`PARTY_CLASSIFICATION_TYPE`](#party_classification_type) | PARTY_CLASSIFICATION_TYPE_ID ile eşleşir |

## PARTY_CLASSIFICATION_TYPE

Sınıf türleri

**Birincil anahtar:** `PARTY_CLASSIFICATION_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_CLASSIFICATION_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## PARTY_CARRIER_ACCOUNT

Taşıyıcılardaki hesap numaraları

**Birincil anahtar:** `PARTY_ID + CARRIER_PARTY_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `CARRIER_PARTY_ID` | varchar | 20 | Taşıyıcı |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `ACCOUNT_NUMBER` | varchar | 20 | Hesap numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`PARTY`](#party) | PARTY_ID ile eşleşir |
| `CARRIER_PARTY_ID` | [`PARTY`](#party) | PARTY_ID ile eşleşir |

## PARTY_DATA_SOURCE

Kaydın geldiği veri kaynakları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PARTY_ID + DATA_SOURCE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `DATA_SOURCE_ID` | varchar | 20 | Veri kaynağı tanımı |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `VISIT_ID` | varchar | 20 | Ziyaret |
| `COMMENTS` | varchar | 255 | Yorum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`PARTY`](#party) | PARTY_ID ile eşleşir |
| `DATA_SOURCE_ID` | [`DATA_SOURCE`](23-ortak.md#data_source) | DATA_SOURCE_ID ile eşleşir |

## PARTY_NAME_HISTORY

Ad değişikliği geçmişi

**Birincil anahtar:** `PARTY_ID + CHANGE_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `CHANGE_DATE` | timestamptz |  | Değişiklik tarihi |
| `GROUP_NAME` | varchar | 100 | Grup adı |
| `FIRST_NAME` | varchar | 100 | Ad |
| `MIDDLE_NAME` | varchar | 100 | İkinci ad |
| `LAST_NAME` | varchar | 100 | Soyadı |
| `PERSONAL_TITLE` | varchar | 100 | Hitap |
| `SUFFIX` | varchar | 100 | Son ek |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`PARTY`](#party) | PARTY_ID ile eşleşir |

## PARTY_PROFILE_DEFAULT

Mağaza bazında varsayılan adres, ödeme ve sevkiyat seçimleri

**Birincil anahtar:** `PARTY_ID + PRODUCT_STORE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `PRODUCT_STORE_ID` | varchar | 20 | Mağaza |
| `DEFAULT_SHIP_ADDR` | varchar | 20 | Varsayılan sevkiyat adresi |
| `DEFAULT_BILL_ADDR` | varchar | 20 | Varsayılan fatura adresi |
| `DEFAULT_PAY_METH` | varchar | 20 | Varsayılan ödeme yöntemi |
| `DEFAULT_SHIP_METH` | varchar | 20 | Varsayılan sevkiyat yöntemi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`PARTY`](#party) | PARTY_ID ile eşleşir |
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](07-magaza.md#product_store) | PRODUCT_STORE_ID ile eşleşir |

## PARTY_ICS_AVS_OVERRIDE

Kart adres doğrulamasında kişiye özel ayar

**Birincil anahtar:** `PARTY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `AVS_DECLINE_STRING` | varchar | 255 | Reddedilecek adres doğrulama kodları |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`PARTY`](#party) | PARTY_ID ile eşleşir |

## PARTY_INVITATION

Davetler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PARTY_INVITATION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_INVITATION_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARTY_ID_FROM` | varchar | 20 | İlişkinin ilk tarafı |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `TO_NAME` | varchar | 100 | Alıcı adı |
| `EMAIL_ADDRESS` | varchar | 255 | E-posta adresi |
| `STATUS_ID` | varchar | 20 | Durum kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID_FROM` | [`PARTY`](#party) | PARTY_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |

## PARTY_INVITATION_GROUP_ASSOC

Davetin bağlı olduğu kuruluşlar

**Birincil anahtar:** `PARTY_INVITATION_ID + PARTY_ID_TO`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_INVITATION_ID` | varchar | 20 | Davet |
| `PARTY_ID_TO` | varchar | 20 | İlişkinin ikinci tarafı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID_TO` | [`PARTY_GROUP`](#party_group) | PARTY_ID ile eşleşir |
| `PARTY_ID_TO` | [`PARTY`](#party) | PARTY_ID ile eşleşir |
| `PARTY_INVITATION_ID` | [`PARTY_INVITATION`](#party_invitation) | PARTY_INVITATION_ID ile eşleşir |

## PARTY_INVITATION_ROLE_ASSOC

Davetle verilecek roller

**Birincil anahtar:** `PARTY_INVITATION_ID + ROLE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_INVITATION_ID` | varchar | 20 | Davet |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](#role_type) | ROLE_TYPE_ID ile eşleşir |
| `PARTY_INVITATION_ID` | [`PARTY_INVITATION`](#party_invitation) | PARTY_INVITATION_ID ile eşleşir |

## PARTY_NEED

Kişilerin bildirdiği ihtiyaçlar

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PARTY_NEED_ID + PARTY_ID + ROLE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_NEED_ID` | varchar | 20 | İhtiyaç numarası |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `PARTY_TYPE_ID` | varchar | 20 | Kişi veya kuruluş türü |
| `NEED_TYPE_ID` | varchar | 20 | İhtiyaç türü |
| `COMMUNICATION_EVENT_ID` | varchar | 20 | Görüşme |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Ürün kategorisi |
| `VISIT_ID` | varchar | 20 | Ziyaret |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `NEED_TYPE_ID` | [`NEED_TYPE`](#need_type) | NEED_TYPE_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](#role_type) | ROLE_TYPE_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |
| `PARTY_TYPE_ID` | [`PARTY_TYPE`](#party_type) | PARTY_TYPE_ID ile eşleşir |
| `COMMUNICATION_EVENT_ID` | [`COMMUNICATION_EVENT`](02-iletisim.md#communication_event) | COMMUNICATION_EVENT_ID ile eşleşir |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](05-kategori.md#product_category) | PRODUCT_CATEGORY_ID ile eşleşir |

## VENDOR

Pazar yerinde satış yapan satıcıların bilgileri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PARTY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `MANIFEST_COMPANY_NAME` | varchar | 100 | Belgede görünen şirket adı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`PARTY`](#party) | PARTY_ID ile eşleşir |

## AFFILIATE

Satış ortakları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PARTY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `AFFILIATE_NAME` | varchar | 100 | Satış ortağının adı |
| `AFFILIATE_DESCRIPTION` | varchar | 255 | Satış ortağının açıklaması |
| `YEAR_ESTABLISHED` | varchar | 10 | Kuruluş yılı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`PARTY`](#party) | PARTY_ID ile eşleşir |
| `PARTY_ID` | [`PARTY_GROUP`](#party_group) | PARTY_ID ile eşleşir |

## ADDRESS_MATCH_MAP

Adres karşılaştırmada kullanılan kısaltmalar

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `MAP_KEY + MAP_VALUE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `MAP_KEY` | varchar | 255 | Eşleştirme anahtarı |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |

## MARITAL_STATUS

Medeni durum kayıtları

**Birincil anahtar:** `PARTY_ID + MARITAL_STATUS_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `MARITAL_STATUS_TYPE_ID` | varchar | 20 | Tür kodu |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`PARTY`](#party) | PARTY_ID ile eşleşir |
| `MARITAL_STATUS_TYPE_ID` | [`MARITAL_STATUS_TYPE`](#marital_status_type) | MARITAL_STATUS_TYPE_ID ile eşleşir |

## NEED_TYPE

İhtiyaç türleri

**Birincil anahtar:** `NEED_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `NEED_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## PARTY_GEO_POINT

Kişi ve kuruluşların konumları

**Birincil anahtar:** `PARTY_ID + GEO_POINT_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `GEO_POINT_ID` | varchar | 20 | Konum |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`PARTY`](#party) | PARTY_ID ile eşleşir |
| `GEO_POINT_ID` | [`GEO_POINT`](23-ortak.md#geo_point) | GEO_POINT_ID ile eşleşir |

## PRIORITY_TYPE

Öncelik türleri

**Birincil anahtar:** `PRIORITY_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRIORITY_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## MARITAL_STATUS_TYPE

Medeni durum türleri

**Birincil anahtar:** `MARITAL_STATUS_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `MARITAL_STATUS_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
