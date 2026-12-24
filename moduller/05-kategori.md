# Kategori, Katalog ve Özellik Modülü

[← Ana sayfa](../README.md) · 29 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`PRODUCT_CATEGORY`](#product_category) | Ürün kategorileri | 10 |
| [`PRODUCT_CATEGORY_TYPE_ATTR`](#product_category_type_attr) | Ürün kategorisi türünün ek özellikleri | 3 |
| [`PRODUCT_CATEGORY_TYPE`](#product_category_type) | Ürün kategorisi türleri | 4 |
| [`PRODUCT_CATEGORY_ROLE`](#product_category_role) | Ürün kategorisi ile ilgili kişiler ve rolleri | 6 |
| [`PRODUCT_CATEGORY_CONTENT_TYPE`](#product_category_content_type) | Ürün kategorisi içeriği türleri | 4 |
| [`PRODUCT_CATEGORY_CONTENT`](#product_category_content) | Ürün kategorisi kaydına bağlı içerikler (belge, görsel, metin) | 9 |
| [`PRODUCT_CATEGORY_ATTRIBUTE`](#product_category_attribute) | Ürün kategorisi kaydının ek özellikleri | 4 |
| [`PRODUCT_CATEGORY_MEMBER`](#product_category_member) | Kategorideki ürünler | 7 |
| [`PRODUCT_CATEGORY_ROLLUP`](#product_category_rollup) | Kategorilerin üst kategorileri | 5 |
| [`PRODUCT_CATEGORY_LINK`](#product_category_link) | Kategori sayfasındaki bağlantılar | 10 |
| [`PRODUCT_CATEGORY_GL_ACCOUNT`](#product_category_gl_account) | Kategorinin muhasebe hesapları | 4 |
| [`PROD_CATALOG`](#prod_catalog) | Ürün katalogları | 3 |
| [`PROD_CATALOG_ROLE`](#prod_catalog_role) | Katalog ile ilgili kişiler ve rolleri | 6 |
| [`PROD_CATALOG_CATEGORY`](#prod_catalog_category) | Katalogdaki kategoriler | 6 |
| [`PROD_CATALOG_INV_FACILITY`](#prod_catalog_inv_facility) | Kataloğun stok aldığı tesisler | 5 |
| [`PRODUCT_FEATURE`](#product_feature) | Renk ve beden gibi ürün özellikleri | 9 |
| [`PRODUCT_FEATURE_TYPE`](#product_feature_type) | Ürün özelliği türleri | 4 |
| [`PRODUCT_FEATURE_APPL`](#product_feature_appl) | Ürüne atanan özellikler | 8 |
| [`PRODUCT_FEATURE_CATEGORY`](#product_feature_category) | Özellik kategorileri | 3 |
| [`PRODUCT_FEATURE_CATEGORY_APPL`](#product_feature_category_appl) | Ürün kategorisine atanan özellik kategorileri | 4 |
| [`PRODUCT_FEATURE_CAT_GRP_APPL`](#product_feature_cat_grp_appl) | Ürün kategorisine atanan özellik grupları | 4 |
| [`PRODUCT_FEATURE_DATA_RESOURCE`](#product_feature_data_resource) | Özelliğe bağlı görsel ve veriler | 2 |
| [`PRODUCT_FEATURE_GROUP`](#product_feature_group) | Özellik grupları | 2 |
| [`PRODUCT_FEATURE_GROUP_APPL`](#product_feature_group_appl) | Özellik grubundaki özellikler | 5 |
| [`PRODUCT_FEATURE_IACTN`](#product_feature_iactn) | Birbirini etkileyen özellikler | 4 |
| [`PROD_CATALOG_CATEGORY_TYPE`](#prod_catalog_category_type) | Katalog kategorisi türleri | 3 |
| [`PRODUCT_FEATURE_APPL_TYPE`](#product_feature_appl_type) | Özellik atama türleri (standart, seçilebilir, zorunlu) | 4 |
| [`PRODUCT_FEATURE_APPL_ATTR`](#product_feature_appl_attr) | Atanan özelliğin ek özellikleri | 5 |
| [`PRODUCT_FEATURE_IACTN_TYPE`](#product_feature_iactn_type) | Özellik etkileşimi türleri | 4 |

## PRODUCT_CATEGORY

Ürün kategorileri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PRODUCT_CATEGORY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PRODUCT_CATEGORY_TYPE_ID` | varchar | 20 | Ürün kategorisi türü |
| `PRIMARY_PARENT_CATEGORY_ID` | varchar | 20 | Asıl üst kategori |
| `CATEGORY_NAME` | varchar | 100 | Kategori adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `LONG_DESCRIPTION` | text |  | Uzun açıklama |
| `CATEGORY_IMAGE_URL` | varchar | 2000 | Kategori görseli |
| `LINK_ONE_IMAGE_URL` | varchar | 2000 | Birinci bağlantı görseli |
| `LINK_TWO_IMAGE_URL` | varchar | 2000 | İkinci bağlantı görseli |
| `DETAIL_SCREEN` | varchar | 255 | Ayrıntı ekranı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_CATEGORY_TYPE_ID` | [`PRODUCT_CATEGORY_TYPE`](#product_category_type) | PRODUCT_CATEGORY_TYPE_ID ile eşleşir |

## PRODUCT_CATEGORY_TYPE_ATTR

Ürün kategorisi türünün ek özellikleri

**Birincil anahtar:** `PRODUCT_CATEGORY_TYPE_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_CATEGORY_TYPE_ID` | varchar | 20 | Ürün kategorisi türü |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_CATEGORY_TYPE_ID` | [`PRODUCT_CATEGORY_TYPE`](#product_category_type) | PRODUCT_CATEGORY_TYPE_ID ile eşleşir |

## PRODUCT_CATEGORY_TYPE

Ürün kategorisi türleri

**Birincil anahtar:** `PRODUCT_CATEGORY_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_CATEGORY_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## PRODUCT_CATEGORY_ROLE

Ürün kategorisi ile ilgili kişiler ve rolleri

**Birincil anahtar:** `PRODUCT_CATEGORY_ID + PARTY_ID + ROLE_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Ürün kategorisi |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `COMMENTS` | varchar | 255 | Yorum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](#product_category) | PRODUCT_CATEGORY_ID ile eşleşir |

## PRODUCT_CATEGORY_CONTENT_TYPE

Ürün kategorisi içeriği türleri

**Birincil anahtar:** `PROD_CAT_CONTENT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PROD_CAT_CONTENT_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## PRODUCT_CATEGORY_CONTENT

Ürün kategorisi kaydına bağlı içerikler (belge, görsel, metin)

**Birincil anahtar:** `PRODUCT_CATEGORY_ID + CONTENT_ID + PROD_CAT_CONTENT_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Ürün kategorisi |
| `CONTENT_ID` | varchar | 20 | İçerik |
| `PROD_CAT_CONTENT_TYPE_ID` | varchar | 20 | Ürün kategorisi içeriği türü |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `PURCHASE_FROM_DATE` | timestamptz |  | Satın alınabildiği ilk tarih |
| `PURCHASE_THRU_DATE` | timestamptz |  | Satın alınabildiği son tarih |
| `USE_COUNT_LIMIT` | numeric | 20,0 | Kullanım sayısı sınırı |
| `USE_DAYS_LIMIT` | numeric | 18,6 | Gün sınırı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](#product_category) | PRODUCT_CATEGORY_ID ile eşleşir |
| `CONTENT_ID` | [`CONTENT`](22-icerik.md#content) | CONTENT_ID ile eşleşir |
| `PROD_CAT_CONTENT_TYPE_ID` | [`PRODUCT_CATEGORY_CONTENT_TYPE`](#product_category_content_type) | PROD_CAT_CONTENT_TYPE_ID ile eşleşir |

## PRODUCT_CATEGORY_ATTRIBUTE

Ürün kategorisi kaydının ek özellikleri

**Birincil anahtar:** `PRODUCT_CATEGORY_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Ürün kategorisi |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |
| `ATTR_DESCRIPTION` | varchar | 255 | Özellik açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](#product_category) | PRODUCT_CATEGORY_ID ile eşleşir |

## PRODUCT_CATEGORY_MEMBER

Kategorideki ürünler

**Birincil anahtar:** `PRODUCT_CATEGORY_ID + PRODUCT_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Ürün kategorisi |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `COMMENTS` | varchar | 255 | Yorum |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |
| `QUANTITY` | numeric | 18,6 | Miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](#product_category) | PRODUCT_CATEGORY_ID ile eşleşir |

## PRODUCT_CATEGORY_ROLLUP

Kategorilerin üst kategorileri

**Birincil anahtar:** `PRODUCT_CATEGORY_ID + PARENT_PRODUCT_CATEGORY_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Ürün kategorisi |
| `PARENT_PRODUCT_CATEGORY_ID` | varchar | 20 | Üst kategori |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](#product_category) | PRODUCT_CATEGORY_ID ile eşleşir |
| `PARENT_PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](#product_category) | PRODUCT_CATEGORY_ID ile eşleşir |

## PRODUCT_CATEGORY_LINK

Kategori sayfasındaki bağlantılar

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PRODUCT_CATEGORY_ID + LINK_SEQ_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Ürün kategorisi |
| `LINK_SEQ_ID` | varchar | 20 | Bağlantı sıra numarası |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `COMMENTS` | varchar | 255 | Yorum |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |
| `TITLE_TEXT` | varchar | 255 | Başlık metni |
| `DETAIL_TEXT` | text |  | Ayrıntı metni |
| `IMAGE_URL` | varchar | 2000 | Görsel adresi |
| `IMAGE_TWO_URL` | varchar | 2000 | İkinci görsel adresi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](#product_category) | PRODUCT_CATEGORY_ID ile eşleşir |

## PRODUCT_CATEGORY_GL_ACCOUNT

Kategorinin muhasebe hesapları

**Birincil anahtar:** `PRODUCT_CATEGORY_ID + ORGANIZATION_PARTY_ID + GL_ACCOUNT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Ürün kategorisi |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Şirketin kodu (muhasebesi tutulan kuruluş) |
| `GL_ACCOUNT_TYPE_ID` | varchar | 20 | Muhasebe hesabı türü |
| `GL_ACCOUNT_ID` | varchar | 20 | Muhasebe hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](#product_category) | PRODUCT_CATEGORY_ID ile eşleşir |
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `GL_ACCOUNT_TYPE_ID` | [`GL_ACCOUNT_TYPE`](16-muhasebe.md#gl_account_type) | GL_ACCOUNT_TYPE_ID ile eşleşir |
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | GL_ACCOUNT_ID ile eşleşir |

## PROD_CATALOG

Ürün katalogları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PROD_CATALOG_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PROD_CATALOG_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `CATALOG_NAME` | varchar | 100 | Katalog adı |
| `USE_QUICK_ADD` | char | 1 | Hızlı ekleme kullanılır mı? (`Y`, `N`) |

## PROD_CATALOG_ROLE

Katalog ile ilgili kişiler ve rolleri

**Birincil anahtar:** `PARTY_ID + ROLE_TYPE_ID + PROD_CATALOG_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `PROD_CATALOG_ID` | varchar | 20 | Katalog |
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
| `PROD_CATALOG_ID` | [`PROD_CATALOG`](#prod_catalog) | PROD_CATALOG_ID ile eşleşir |

## PROD_CATALOG_CATEGORY

Katalogdaki kategoriler

**Birincil anahtar:** `PROD_CATALOG_ID + PRODUCT_CATEGORY_ID + PROD_CATALOG_CATEGORY_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PROD_CATALOG_ID` | varchar | 20 | Katalog |
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Ürün kategorisi |
| `PROD_CATALOG_CATEGORY_TYPE_ID` | varchar | 20 | Katalog kategorisi türü |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PROD_CATALOG_ID` | [`PROD_CATALOG`](#prod_catalog) | PROD_CATALOG_ID ile eşleşir |
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](#product_category) | PRODUCT_CATEGORY_ID ile eşleşir |
| `PROD_CATALOG_CATEGORY_TYPE_ID` | [`PROD_CATALOG_CATEGORY_TYPE`](#prod_catalog_category_type) | PROD_CATALOG_CATEGORY_TYPE_ID ile eşleşir |

## PROD_CATALOG_INV_FACILITY

Kataloğun stok aldığı tesisler

**Birincil anahtar:** `PROD_CATALOG_ID + FACILITY_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PROD_CATALOG_ID` | varchar | 20 | Katalog |
| `FACILITY_ID` | varchar | 20 | Tesis |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PROD_CATALOG_ID` | [`PROD_CATALOG`](#prod_catalog) | PROD_CATALOG_ID ile eşleşir |
| `FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | FACILITY_ID ile eşleşir |

## PRODUCT_FEATURE

Renk ve beden gibi ürün özellikleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PRODUCT_FEATURE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_FEATURE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PRODUCT_FEATURE_TYPE_ID` | varchar | 20 | Ürün özelliği türü |
| `PRODUCT_FEATURE_CATEGORY_ID` | varchar | 20 | Özellik kategorisi |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `UOM_ID` | varchar | 20 | Ölçü birimi |
| `NUMBER_SPECIFIED` | numeric | 18,6 | Belirtilen sayı |
| `DEFAULT_AMOUNT` | numeric | 18,2 | Varsayılan tutar |
| `ABBREV` | varchar | 20 | Kısaltma |
| `ID_CODE` | varchar | 60 | Kısa kod |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_FEATURE_CATEGORY_ID` | [`PRODUCT_FEATURE_CATEGORY`](#product_feature_category) | PRODUCT_FEATURE_CATEGORY_ID ile eşleşir |
| `PRODUCT_FEATURE_TYPE_ID` | [`PRODUCT_FEATURE_TYPE`](#product_feature_type) | PRODUCT_FEATURE_TYPE_ID ile eşleşir |
| `UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |

## PRODUCT_FEATURE_TYPE

Ürün özelliği türleri

**Birincil anahtar:** `PRODUCT_FEATURE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_FEATURE_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## PRODUCT_FEATURE_APPL

Ürüne atanan özellikler

**Birincil anahtar:** `PRODUCT_ID + PRODUCT_FEATURE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `PRODUCT_FEATURE_ID` | varchar | 20 | Ürün özelliği |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `PRODUCT_FEATURE_APPL_TYPE_ID` | varchar | 20 | Özellik atama türü |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |
| `AMOUNT` | numeric | 18,2 | Tutar |
| `RECURRING_AMOUNT` | numeric | 18,2 | Yinelenen tutar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_FEATURE_APPL_TYPE_ID` | [`PRODUCT_FEATURE_APPL_TYPE`](#product_feature_appl_type) | PRODUCT_FEATURE_APPL_TYPE_ID ile eşleşir |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `PRODUCT_FEATURE_ID` | [`PRODUCT_FEATURE`](#product_feature) | PRODUCT_FEATURE_ID ile eşleşir |

## PRODUCT_FEATURE_CATEGORY

Özellik kategorileri

**Birincil anahtar:** `PRODUCT_FEATURE_CATEGORY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_FEATURE_CATEGORY_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_CATEGORY_ID` | varchar | 20 | Üst kategori |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## PRODUCT_FEATURE_CATEGORY_APPL

Ürün kategorisine atanan özellik kategorileri

**Birincil anahtar:** `PRODUCT_CATEGORY_ID + PRODUCT_FEATURE_CATEGORY_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Ürün kategorisi |
| `PRODUCT_FEATURE_CATEGORY_ID` | varchar | 20 | Özellik kategorisi |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](#product_category) | PRODUCT_CATEGORY_ID ile eşleşir |
| `PRODUCT_FEATURE_CATEGORY_ID` | [`PRODUCT_FEATURE_CATEGORY`](#product_feature_category) | PRODUCT_FEATURE_CATEGORY_ID ile eşleşir |

## PRODUCT_FEATURE_CAT_GRP_APPL

Ürün kategorisine atanan özellik grupları

**Birincil anahtar:** `PRODUCT_CATEGORY_ID + PRODUCT_FEATURE_GROUP_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Ürün kategorisi |
| `PRODUCT_FEATURE_GROUP_ID` | varchar | 20 | Özellik grubu |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](#product_category) | PRODUCT_CATEGORY_ID ile eşleşir |
| `PRODUCT_FEATURE_GROUP_ID` | [`PRODUCT_FEATURE_GROUP`](#product_feature_group) | PRODUCT_FEATURE_GROUP_ID ile eşleşir |

## PRODUCT_FEATURE_DATA_RESOURCE

Özelliğe bağlı görsel ve veriler

**Birincil anahtar:** `DATA_RESOURCE_ID + PRODUCT_FEATURE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DATA_RESOURCE_ID` | varchar | 20 | Veri kaynağı |
| `PRODUCT_FEATURE_ID` | varchar | 20 | Ürün özelliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DATA_RESOURCE_ID` | [`DATA_RESOURCE`](22-icerik.md#data_resource) | DATA_RESOURCE_ID ile eşleşir |
| `PRODUCT_FEATURE_ID` | [`PRODUCT_FEATURE`](#product_feature) | PRODUCT_FEATURE_ID ile eşleşir |

## PRODUCT_FEATURE_GROUP

Özellik grupları

**Birincil anahtar:** `PRODUCT_FEATURE_GROUP_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_FEATURE_GROUP_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## PRODUCT_FEATURE_GROUP_APPL

Özellik grubundaki özellikler

**Birincil anahtar:** `PRODUCT_FEATURE_GROUP_ID + PRODUCT_FEATURE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_FEATURE_GROUP_ID` | varchar | 20 | Özellik grubu |
| `PRODUCT_FEATURE_ID` | varchar | 20 | Ürün özelliği |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_FEATURE_GROUP_ID` | [`PRODUCT_FEATURE_GROUP`](#product_feature_group) | PRODUCT_FEATURE_GROUP_ID ile eşleşir |
| `PRODUCT_FEATURE_ID` | [`PRODUCT_FEATURE`](#product_feature) | PRODUCT_FEATURE_ID ile eşleşir |

## PRODUCT_FEATURE_IACTN

Birbirini etkileyen özellikler

**Birincil anahtar:** `PRODUCT_FEATURE_ID + PRODUCT_FEATURE_ID_TO`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_FEATURE_ID` | varchar | 20 | Ürün özelliği |
| `PRODUCT_FEATURE_ID_TO` | varchar | 20 | İkinci özellik |
| `PRODUCT_FEATURE_IACTN_TYPE_ID` | varchar | 20 | Tür kodu |
| `PRODUCT_ID` | varchar | 20 | Ürün |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_FEATURE_IACTN_TYPE_ID` | [`PRODUCT_FEATURE_IACTN_TYPE`](#product_feature_iactn_type) | PRODUCT_FEATURE_IACTN_TYPE_ID ile eşleşir |
| `PRODUCT_FEATURE_ID` | [`PRODUCT_FEATURE`](#product_feature) | PRODUCT_FEATURE_ID ile eşleşir |
| `PRODUCT_FEATURE_ID_TO` | [`PRODUCT_FEATURE`](#product_feature) | PRODUCT_FEATURE_ID ile eşleşir |

## PROD_CATALOG_CATEGORY_TYPE

Katalog kategorisi türleri

**Birincil anahtar:** `PROD_CATALOG_CATEGORY_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PROD_CATALOG_CATEGORY_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## PRODUCT_FEATURE_APPL_TYPE

Özellik atama türleri (standart, seçilebilir, zorunlu)

**Birincil anahtar:** `PRODUCT_FEATURE_APPL_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_FEATURE_APPL_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## PRODUCT_FEATURE_APPL_ATTR

Atanan özelliğin ek özellikleri

**Birincil anahtar:** `PRODUCT_ID + PRODUCT_FEATURE_ID + FROM_DATE + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `PRODUCT_FEATURE_ID` | varchar | 20 | Ürün özelliği |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `PRODUCT_FEATURE_ID` | [`PRODUCT_FEATURE`](#product_feature) | PRODUCT_FEATURE_ID ile eşleşir |
| `FROM_DATE` | [`PRODUCT_FEATURE_APPL`](#product_feature_appl) | PRODUCT_ID, PRODUCT_FEATURE_ID, FROM_DATE birlikte eşleşir |

## PRODUCT_FEATURE_IACTN_TYPE

Özellik etkileşimi türleri

**Birincil anahtar:** `PRODUCT_FEATURE_IACTN_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_FEATURE_IACTN_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
