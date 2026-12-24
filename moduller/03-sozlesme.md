# Sözleşmeler Modülü

[← Ana sayfa](../README.md) · 24 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`AGREEMENT`](#agreement) | Sözleşmeler | 13 |
| [`AGREEMENT_TYPE_ATTR`](#agreement_type_attr) | Sözleşme türünün ek özellikleri | 3 |
| [`AGREEMENT_TYPE`](#agreement_type) | Sözleşme türleri | 4 |
| [`AGREEMENT_TERM`](#agreement_term) | Sözleşme koşulları | 13 |
| [`AGREEMENT_STATUS`](#agreement_status) | Sözleşme durum geçmişi | 5 |
| [`AGREEMENT_ROLE`](#agreement_role) | Sözleşme ile ilgili kişiler ve rolleri | 3 |
| [`AGREEMENT_CONTENT_TYPE`](#agreement_content_type) | Sözleşme içeriği türleri | 4 |
| [`AGREEMENT_CONTENT`](#agreement_content) | Sözleşme kaydına bağlı içerikler (belge, görsel, metin) | 6 |
| [`AGREEMENT_ATTRIBUTE`](#agreement_attribute) | Sözleşme kaydının ek özellikleri | 4 |
| [`AGREEMENT_ITEM`](#agreement_item) | Sözleşme maddeleri | 5 |
| [`AGREEMENT_ITEM_TYPE_ATTR`](#agreement_item_type_attr) | Sözleşme maddesi türünün ek özellikleri | 3 |
| [`AGREEMENT_ITEM_TYPE`](#agreement_item_type) | Sözleşme maddesi türleri | 4 |
| [`AGREEMENT_ITEM_ATTRIBUTE`](#agreement_item_attribute) | Sözleşme maddesi kaydının ek özellikleri | 5 |
| [`ADDENDUM`](#addendum) | Sözleşme ekleri | 6 |
| [`AGREEMENT_GEOGRAPHICAL_APPLIC`](#agreement_geographical_applic) | Sözleşmenin geçerli olduğu bölgeler | 3 |
| [`AGREEMENT_PARTY_APPLIC`](#agreement_party_applic) | Sözleşme maddesinin geçerli olduğu kişi ve kuruluşlar | 3 |
| [`AGREEMENT_PRODUCT_APPL`](#agreement_product_appl) | Sözleşmedeki ürünler ve fiyatları | 4 |
| [`AGREEMENT_PROMO_APPL`](#agreement_promo_appl) | Sözleşmedeki kampanyalar | 6 |
| [`AGREEMENT_FACILITY_APPL`](#agreement_facility_appl) | Sözleşmenin geçerli olduğu tesisler | 3 |
| [`AGREEMENT_WORK_EFFORT_APPLIC`](#agreement_work_effort_applic) | Sözleşmeye bağlı işler | 3 |
| [`AGREEMENT_EMPLOYMENT_APPL`](#agreement_employment_appl) | Çalışma kaydına bağlı sözleşmeler | 9 |
| [`TERM_TYPE`](#term_type) | Koşul türleri (ödeme, teslim, iskonto) | 4 |
| [`AGREEMENT_TERM_ATTRIBUTE`](#agreement_term_attribute) | Sözleşme koşullarının ek özellikleri | 4 |
| [`TERM_TYPE_ATTR`](#term_type_attr) | Koşul türünün ek özellikleri | 3 |

## AGREEMENT

Sözleşmeler

**Birincil anahtar:** `AGREEMENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AGREEMENT_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `PARTY_ID_FROM` | varchar | 20 | İlişkinin ilk tarafı |
| `PARTY_ID_TO` | varchar | 20 | İlişkinin ikinci tarafı |
| `ROLE_TYPE_ID_FROM` | varchar | 20 | İlk tarafın rolü |
| `ROLE_TYPE_ID_TO` | varchar | 20 | İkinci tarafın rolü |
| `AGREEMENT_TYPE_ID` | varchar | 20 | Sözleşme türü |
| `AGREEMENT_DATE` | timestamptz |  | Sözleşme tarihi |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `TEXT_DATA` | text |  | Metin |
| `STATUS_ID` | varchar | 20 | Durum kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `PARTY_ID_FROM` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID_FROM` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |
| `ROLE_TYPE_ID_FROM` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID_FROM, ROLE_TYPE_ID_FROM birlikte eşleşir |
| `PARTY_ID_TO` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID_TO` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |
| `ROLE_TYPE_ID_TO` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID_TO, ROLE_TYPE_ID_TO birlikte eşleşir |
| `AGREEMENT_TYPE_ID` | [`AGREEMENT_TYPE`](#agreement_type) | AGREEMENT_TYPE_ID ile eşleşir |

## AGREEMENT_TYPE_ATTR

Sözleşme türünün ek özellikleri

**Birincil anahtar:** `AGREEMENT_TYPE_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AGREEMENT_TYPE_ID` | varchar | 20 | Sözleşme türü |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AGREEMENT_TYPE_ID` | [`AGREEMENT_TYPE`](#agreement_type) | AGREEMENT_TYPE_ID ile eşleşir |

## AGREEMENT_TYPE

Sözleşme türleri

**Birincil anahtar:** `AGREEMENT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AGREEMENT_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## AGREEMENT_TERM

Sözleşme koşulları

**Birincil anahtar:** `AGREEMENT_TERM_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AGREEMENT_TERM_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `TERM_TYPE_ID` | varchar | 20 | Koşul türü |
| `AGREEMENT_ID` | varchar | 20 | Sözleşme |
| `AGREEMENT_ITEM_SEQ_ID` | varchar | 20 | Sözleşme madde numarası |
| `INVOICE_ITEM_TYPE_ID` | varchar | 20 | Fatura satırı türü |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `TERM_VALUE` | numeric | 18,3 | Koşulun değeri |
| `TERM_DAYS` | numeric | 20,0 | Koşuldaki gün sayısı |
| `TEXT_VALUE` | varchar | 255 | Metin değeri |
| `MIN_QUANTITY` | float8 |  | En az miktar |
| `MAX_QUANTITY` | float8 |  | En çok miktar |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TERM_TYPE_ID` | [`TERM_TYPE`](#term_type) | TERM_TYPE_ID ile eşleşir |
| `AGREEMENT_ID` | [`AGREEMENT`](#agreement) | AGREEMENT_ID ile eşleşir |
| `AGREEMENT_ITEM_SEQ_ID` | [`AGREEMENT_ITEM`](#agreement_item) | AGREEMENT_ID, AGREEMENT_ITEM_SEQ_ID birlikte eşleşir |
| `INVOICE_ITEM_TYPE_ID` | [`INVOICE_ITEM_TYPE`](14-fatura.md#invoice_item_type) | INVOICE_ITEM_TYPE_ID ile eşleşir |

## AGREEMENT_STATUS

Sözleşme durum geçmişi

**Birincil anahtar:** `AGREEMENT_ID + STATUS_ID + STATUS_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AGREEMENT_ID` | varchar | 20 | Sözleşme |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `STATUS_DATE` | timestamptz |  | Durum tarihi |
| `COMMENTS` | varchar | 255 | Yorum |
| `CHANGE_BY_USER_LOGIN_ID` | varchar | 255 | Değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AGREEMENT_ID` | [`AGREEMENT`](#agreement) | AGREEMENT_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `CHANGE_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |

## AGREEMENT_ROLE

Sözleşme ile ilgili kişiler ve rolleri

**Birincil anahtar:** `AGREEMENT_ID + PARTY_ID + ROLE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AGREEMENT_ID` | varchar | 20 | Sözleşme |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AGREEMENT_ID` | [`AGREEMENT`](#agreement) | AGREEMENT_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |

## AGREEMENT_CONTENT_TYPE

Sözleşme içeriği türleri

**Birincil anahtar:** `AGREEMENT_CONTENT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AGREEMENT_CONTENT_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## AGREEMENT_CONTENT

Sözleşme kaydına bağlı içerikler (belge, görsel, metin)

**Birincil anahtar:** `CONTENT_ID + AGREEMENT_ID + AGREEMENT_ITEM_SEQ_ID + AGREEMENT_CONTENT_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTENT_ID` | varchar | 20 | İçerik |
| `AGREEMENT_ID` | varchar | 20 | Sözleşme |
| `AGREEMENT_ITEM_SEQ_ID` | varchar | 20 | Sözleşme madde numarası |
| `AGREEMENT_CONTENT_TYPE_ID` | varchar | 20 | Sözleşme içeriği türü |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AGREEMENT_ID` | [`AGREEMENT`](#agreement) | AGREEMENT_ID ile eşleşir |
| `CONTENT_ID` | [`CONTENT`](22-icerik.md#content) | CONTENT_ID ile eşleşir |
| `AGREEMENT_CONTENT_TYPE_ID` | [`AGREEMENT_CONTENT_TYPE`](#agreement_content_type) | AGREEMENT_CONTENT_TYPE_ID ile eşleşir |

## AGREEMENT_ATTRIBUTE

Sözleşme kaydının ek özellikleri

**Birincil anahtar:** `AGREEMENT_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AGREEMENT_ID` | varchar | 20 | Sözleşme |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |
| `ATTR_DESCRIPTION` | varchar | 255 | Özellik açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AGREEMENT_ID` | [`AGREEMENT`](#agreement) | AGREEMENT_ID ile eşleşir |

## AGREEMENT_ITEM

Sözleşme maddeleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AGREEMENT_ID + AGREEMENT_ITEM_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AGREEMENT_ID` | varchar | 20 | Sözleşme |
| `AGREEMENT_ITEM_SEQ_ID` | varchar | 20 | Sözleşme madde numarası |
| `AGREEMENT_ITEM_TYPE_ID` | varchar | 20 | Sözleşme maddesi türü |
| `CURRENCY_UOM_ID` | varchar | 20 | Para birimi |
| `AGREEMENT_TEXT` | text |  | Sözleşme metni |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AGREEMENT_ID` | [`AGREEMENT`](#agreement) | AGREEMENT_ID ile eşleşir |
| `AGREEMENT_ITEM_TYPE_ID` | [`AGREEMENT_ITEM_TYPE`](#agreement_item_type) | AGREEMENT_ITEM_TYPE_ID ile eşleşir |

## AGREEMENT_ITEM_TYPE_ATTR

Sözleşme maddesi türünün ek özellikleri

**Birincil anahtar:** `AGREEMENT_ITEM_TYPE_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AGREEMENT_ITEM_TYPE_ID` | varchar | 20 | Sözleşme maddesi türü |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AGREEMENT_ITEM_TYPE_ID` | [`AGREEMENT_ITEM_TYPE`](#agreement_item_type) | AGREEMENT_ITEM_TYPE_ID ile eşleşir |

## AGREEMENT_ITEM_TYPE

Sözleşme maddesi türleri

**Birincil anahtar:** `AGREEMENT_ITEM_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AGREEMENT_ITEM_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## AGREEMENT_ITEM_ATTRIBUTE

Sözleşme maddesi kaydının ek özellikleri

**Birincil anahtar:** `AGREEMENT_ID + AGREEMENT_ITEM_SEQ_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AGREEMENT_ID` | varchar | 20 | Sözleşme |
| `AGREEMENT_ITEM_SEQ_ID` | varchar | 20 | Sözleşme madde numarası |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |
| `ATTR_DESCRIPTION` | varchar | 255 | Özellik açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AGREEMENT_ITEM_SEQ_ID` | [`AGREEMENT_ITEM`](#agreement_item) | AGREEMENT_ID, AGREEMENT_ITEM_SEQ_ID birlikte eşleşir |

## ADDENDUM

Sözleşme ekleri

**Birincil anahtar:** `ADDENDUM_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ADDENDUM_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `AGREEMENT_ID` | varchar | 20 | Sözleşme |
| `AGREEMENT_ITEM_SEQ_ID` | varchar | 20 | Sözleşme madde numarası |
| `ADDENDUM_CREATION_DATE` | timestamptz |  | Ekin düzenlenme tarihi |
| `ADDENDUM_EFFECTIVE_DATE` | timestamptz |  | Ekin geçerlilik tarihi |
| `ADDENDUM_TEXT` | varchar | 255 | Ek metni |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AGREEMENT_ID` | [`AGREEMENT`](#agreement) | AGREEMENT_ID ile eşleşir |
| `AGREEMENT_ITEM_SEQ_ID` | [`AGREEMENT_ITEM`](#agreement_item) | AGREEMENT_ID, AGREEMENT_ITEM_SEQ_ID birlikte eşleşir |

## AGREEMENT_GEOGRAPHICAL_APPLIC

Sözleşmenin geçerli olduğu bölgeler

**Birincil anahtar:** `AGREEMENT_ID + AGREEMENT_ITEM_SEQ_ID + GEO_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AGREEMENT_ID` | varchar | 20 | Sözleşme |
| `AGREEMENT_ITEM_SEQ_ID` | varchar | 20 | Sözleşme madde numarası |
| `GEO_ID` | varchar | 20 | Bölge |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AGREEMENT_ID` | [`AGREEMENT`](#agreement) | AGREEMENT_ID ile eşleşir |
| `AGREEMENT_ITEM_SEQ_ID` | [`AGREEMENT_ITEM`](#agreement_item) | AGREEMENT_ID, AGREEMENT_ITEM_SEQ_ID birlikte eşleşir |
| `GEO_ID` | [`GEO`](23-ortak.md#geo) | GEO_ID ile eşleşir |

## AGREEMENT_PARTY_APPLIC

Sözleşme maddesinin geçerli olduğu kişi ve kuruluşlar

**Birincil anahtar:** `AGREEMENT_ID + AGREEMENT_ITEM_SEQ_ID + PARTY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AGREEMENT_ID` | varchar | 20 | Sözleşme |
| `AGREEMENT_ITEM_SEQ_ID` | varchar | 20 | Sözleşme madde numarası |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AGREEMENT_ID` | [`AGREEMENT`](#agreement) | AGREEMENT_ID ile eşleşir |
| `AGREEMENT_ITEM_SEQ_ID` | [`AGREEMENT_ITEM`](#agreement_item) | AGREEMENT_ID, AGREEMENT_ITEM_SEQ_ID birlikte eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |

## AGREEMENT_PRODUCT_APPL

Sözleşmedeki ürünler ve fiyatları

**Birincil anahtar:** `AGREEMENT_ID + AGREEMENT_ITEM_SEQ_ID + PRODUCT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AGREEMENT_ID` | varchar | 20 | Sözleşme |
| `AGREEMENT_ITEM_SEQ_ID` | varchar | 20 | Sözleşme madde numarası |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `PRICE` | numeric | 18,3 | Fiyat |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AGREEMENT_ID` | [`AGREEMENT`](#agreement) | AGREEMENT_ID ile eşleşir |
| `AGREEMENT_ITEM_SEQ_ID` | [`AGREEMENT_ITEM`](#agreement_item) | AGREEMENT_ID, AGREEMENT_ITEM_SEQ_ID birlikte eşleşir |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |

## AGREEMENT_PROMO_APPL

Sözleşmedeki kampanyalar

**Birincil anahtar:** `AGREEMENT_ID + AGREEMENT_ITEM_SEQ_ID + PRODUCT_PROMO_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AGREEMENT_ID` | varchar | 20 | Sözleşme |
| `AGREEMENT_ITEM_SEQ_ID` | varchar | 20 | Sözleşme madde numarası |
| `PRODUCT_PROMO_ID` | varchar | 20 | Kampanya |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_PROMO_ID` | [`PRODUCT_PROMO`](06-fiyat.md#product_promo) | PRODUCT_PROMO_ID ile eşleşir |
| `AGREEMENT_ID` | [`AGREEMENT`](#agreement) | AGREEMENT_ID ile eşleşir |
| `AGREEMENT_ITEM_SEQ_ID` | [`AGREEMENT_ITEM`](#agreement_item) | AGREEMENT_ID, AGREEMENT_ITEM_SEQ_ID birlikte eşleşir |

## AGREEMENT_FACILITY_APPL

Sözleşmenin geçerli olduğu tesisler

**Birincil anahtar:** `AGREEMENT_ID + AGREEMENT_ITEM_SEQ_ID + FACILITY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AGREEMENT_ID` | varchar | 20 | Sözleşme |
| `AGREEMENT_ITEM_SEQ_ID` | varchar | 20 | Sözleşme madde numarası |
| `FACILITY_ID` | varchar | 20 | Tesis |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AGREEMENT_ID` | [`AGREEMENT`](#agreement) | AGREEMENT_ID ile eşleşir |
| `AGREEMENT_ITEM_SEQ_ID` | [`AGREEMENT_ITEM`](#agreement_item) | AGREEMENT_ID, AGREEMENT_ITEM_SEQ_ID birlikte eşleşir |
| `FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | FACILITY_ID ile eşleşir |

## AGREEMENT_WORK_EFFORT_APPLIC

Sözleşmeye bağlı işler

**Birincil anahtar:** `AGREEMENT_ID + AGREEMENT_ITEM_SEQ_ID + WORK_EFFORT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AGREEMENT_ID` | varchar | 20 | Sözleşme |
| `AGREEMENT_ITEM_SEQ_ID` | varchar | 20 | Sözleşme madde numarası |
| `WORK_EFFORT_ID` | varchar | 20 | İş |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AGREEMENT_ID` | [`AGREEMENT`](#agreement) | AGREEMENT_ID ile eşleşir |
| `AGREEMENT_ITEM_SEQ_ID` | [`AGREEMENT_ITEM`](#agreement_item) | AGREEMENT_ID, AGREEMENT_ITEM_SEQ_ID birlikte eşleşir |
| `WORK_EFFORT_ID` | [`WORK_EFFORT`](19-is.md#work_effort) | WORK_EFFORT_ID ile eşleşir |

## AGREEMENT_EMPLOYMENT_APPL

Çalışma kaydına bağlı sözleşmeler

**Birincil anahtar:** `AGREEMENT_ID + AGREEMENT_ITEM_SEQ_ID + PARTY_ID_TO + PARTY_ID_FROM + ROLE_TYPE_ID_TO + ROLE_TYPE_ID_FROM + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AGREEMENT_ID` | varchar | 20 | Sözleşme |
| `AGREEMENT_ITEM_SEQ_ID` | varchar | 20 | Sözleşme madde numarası |
| `PARTY_ID_TO` | varchar | 20 | İlişkinin ikinci tarafı |
| `PARTY_ID_FROM` | varchar | 20 | İlişkinin ilk tarafı |
| `ROLE_TYPE_ID_TO` | varchar | 20 | İkinci tarafın rolü |
| `ROLE_TYPE_ID_FROM` | varchar | 20 | İlk tarafın rolü |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `AGREEMENT_DATE` | timestamptz |  | Sözleşme tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FROM_DATE` | [`EMPLOYMENT`](20-ik.md#employment) | ROLE_TYPE_ID_FROM, ROLE_TYPE_ID_TO, PARTY_ID_FROM, PARTY_ID_TO, FROM_DATE birlikte eşleşir |
| `AGREEMENT_ITEM_SEQ_ID` | [`AGREEMENT_ITEM`](#agreement_item) | AGREEMENT_ID, AGREEMENT_ITEM_SEQ_ID birlikte eşleşir |

## TERM_TYPE

Koşul türleri (ödeme, teslim, iskonto)

**Birincil anahtar:** `TERM_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TERM_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## AGREEMENT_TERM_ATTRIBUTE

Sözleşme koşullarının ek özellikleri

**Birincil anahtar:** `AGREEMENT_TERM_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AGREEMENT_TERM_ID` | varchar | 20 | Sözleşme koşulu |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |
| `ATTR_DESCRIPTION` | varchar | 255 | Özellik açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AGREEMENT_TERM_ID` | [`AGREEMENT_TERM`](#agreement_term) | AGREEMENT_TERM_ID ile eşleşir |

## TERM_TYPE_ATTR

Koşul türünün ek özellikleri

**Birincil anahtar:** `TERM_TYPE_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TERM_TYPE_ID` | varchar | 20 | Koşul türü |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TERM_TYPE_ID` | [`TERM_TYPE`](#term_type) | TERM_TYPE_ID ile eşleşir |
