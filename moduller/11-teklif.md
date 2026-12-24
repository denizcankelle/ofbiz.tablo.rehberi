# Teklif ve Müşteri Talebi Modülü

[← Ana sayfa](../README.md) · 28 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`QUOTE`](#quote) | Teklifler | 12 |
| [`QUOTE_TYPE_ATTR`](#quote_type_attr) | Teklif türünün ek özellikleri | 3 |
| [`QUOTE_TYPE`](#quote_type) | Teklif türleri | 4 |
| [`QUOTE_TERM`](#quote_term) | Teklif koşulları | 8 |
| [`QUOTE_ROLE`](#quote_role) | Teklif ile ilgili kişiler ve rolleri | 5 |
| [`QUOTE_NOTE`](#quote_note) | Teklif notları | 2 |
| [`QUOTE_ATTRIBUTE`](#quote_attribute) | Teklif kaydının ek özellikleri | 4 |
| [`QUOTE_ITEM`](#quote_item) | Teklif satırları | 21 |
| [`QUOTE_ADJUSTMENT`](#quote_adjustment) | Teklife eklenen vergi, kargo ve iskonto | 26 |
| [`QUOTE_COEFFICIENT`](#quote_coefficient) | Teklif hesabındaki katsayılar | 3 |
| [`QUOTE_WORK_EFFORT`](#quote_work_effort) | Teklife bağlı işler | 2 |
| [`CUST_REQUEST`](#cust_request) | Müşteri talepleri | 23 |
| [`CUST_REQUEST_TYPE_ATTR`](#cust_request_type_attr) | Müşteri talebi türünün ek özellikleri | 3 |
| [`CUST_REQUEST_TYPE`](#cust_request_type) | Müşteri talebi türleri | 5 |
| [`CUST_REQUEST_STATUS`](#cust_request_status) | Müşteri talebi durum geçmişi | 6 |
| [`CUST_REQUEST_NOTE`](#cust_request_note) | Müşteri talebi notları | 2 |
| [`CUST_REQUEST_CONTENT`](#cust_request_content) | Müşteri talebi kaydına bağlı içerikler (belge, görsel, metin) | 4 |
| [`CUST_REQUEST_ATTRIBUTE`](#cust_request_attribute) | Müşteri talebi kaydının ek özellikleri | 4 |
| [`CUST_REQUEST_ITEM`](#cust_request_item) | Müşteri talebi satırları | 16 |
| [`CUST_REQUEST_CATEGORY`](#cust_request_category) | Müşteri talebi kategorileri | 3 |
| [`CUST_REQUEST_COMM_EVENT`](#cust_request_comm_event) | Taleple ilgili görüşmeler | 2 |
| [`CUST_REQUEST_ITEM_WORK_EFFORT`](#cust_request_item_work_effort) | Talep satırına bağlı işler | 3 |
| [`CUST_REQUEST_RESOLUTION`](#cust_request_resolution) | Talep sonuçları | 3 |
| [`CUST_REQUEST_PARTY`](#cust_request_party) | Taleple ilgili kişi ve kuruluşlar | 5 |
| [`CUST_REQUEST_WORK_EFFORT`](#cust_request_work_effort) | Talebe bağlı işler | 2 |
| [`RESPONDING_PARTY`](#responding_party) | Teklif istenen tedarikçiler | 5 |
| [`QUOTE_TERM_ATTRIBUTE`](#quote_term_attribute) | Teklif koşullarının ek özellikleri | 6 |
| [`CUST_REQUEST_ITEM_NOTE`](#cust_request_item_note) | Talep satırı notları | 3 |

## QUOTE

Teklifler

**Birincil anahtar:** `QUOTE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `QUOTE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `QUOTE_TYPE_ID` | varchar | 20 | Teklif türü |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ISSUE_DATE` | timestamptz |  | Düzenleme tarihi |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `CURRENCY_UOM_ID` | varchar | 20 | Para birimi |
| `PRODUCT_STORE_ID` | varchar | 20 | Mağaza |
| `SALES_CHANNEL_ENUM_ID` | varchar | 20 | Satış kanalı |
| `VALID_FROM_DATE` | timestamptz |  | Geçerlilik başlangıcı |
| `VALID_THRU_DATE` | timestamptz |  | Geçerlilik bitişi |
| `QUOTE_NAME` | varchar | 100 | Teklif adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `QUOTE_TYPE_ID` | [`QUOTE_TYPE`](#quote_type) | QUOTE_TYPE_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](07-magaza.md#product_store) | PRODUCT_STORE_ID ile eşleşir |
| `SALES_CHANNEL_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | ENUM_ID ile eşleşir |

## QUOTE_TYPE_ATTR

Teklif türünün ek özellikleri

**Birincil anahtar:** `QUOTE_TYPE_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `QUOTE_TYPE_ID` | varchar | 20 | Teklif türü |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `QUOTE_TYPE_ID` | [`QUOTE_TYPE`](#quote_type) | QUOTE_TYPE_ID ile eşleşir |

## QUOTE_TYPE

Teklif türleri

**Birincil anahtar:** `QUOTE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `QUOTE_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## QUOTE_TERM

Teklif koşulları

**Birincil anahtar:** `TERM_TYPE_ID + QUOTE_ID + QUOTE_ITEM_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TERM_TYPE_ID` | varchar | 20 | Koşul türü |
| `QUOTE_ID` | varchar | 20 | Teklif |
| `QUOTE_ITEM_SEQ_ID` | varchar | 20 | Teklif satır numarası |
| `TERM_VALUE` | numeric | 20,0 | Koşulun değeri |
| `UOM_ID` | varchar | 20 | Ölçü birimi |
| `TERM_DAYS` | numeric | 20,0 | Koşuldaki gün sayısı |
| `TEXT_VALUE` | varchar | 255 | Metin değeri |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `QUOTE_ID` | [`QUOTE`](#quote) | QUOTE_ID ile eşleşir |
| `QUOTE_ITEM_SEQ_ID` | [`QUOTE_ITEM`](#quote_item) | QUOTE_ID, QUOTE_ITEM_SEQ_ID birlikte eşleşir |
| `TERM_TYPE_ID` | [`TERM_TYPE`](03-sozlesme.md#term_type) | TERM_TYPE_ID ile eşleşir |

## QUOTE_ROLE

Teklif ile ilgili kişiler ve rolleri

**Birincil anahtar:** `QUOTE_ID + PARTY_ID + ROLE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `QUOTE_ID` | varchar | 20 | Teklif |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `QUOTE_ID` | [`QUOTE`](#quote) | QUOTE_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |

## QUOTE_NOTE

Teklif notları

**Birincil anahtar:** `QUOTE_ID + NOTE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `QUOTE_ID` | varchar | 20 | Teklif |
| `NOTE_ID` | varchar | 20 | Not |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `QUOTE_ID` | [`QUOTE`](#quote) | QUOTE_ID ile eşleşir |
| `NOTE_ID` | [`NOTE_DATA`](23-ortak.md#note_data) | NOTE_ID ile eşleşir |

## QUOTE_ATTRIBUTE

Teklif kaydının ek özellikleri

**Birincil anahtar:** `QUOTE_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `QUOTE_ID` | varchar | 20 | Teklif |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |
| `ATTR_DESCRIPTION` | varchar | 255 | Özellik açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `QUOTE_ID` | [`QUOTE`](#quote) | QUOTE_ID ile eşleşir |

## QUOTE_ITEM

Teklif satırları

**Birincil anahtar:** `QUOTE_ID + QUOTE_ITEM_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `QUOTE_ID` | varchar | 20 | Teklif |
| `QUOTE_ITEM_SEQ_ID` | varchar | 20 | Teklif satır numarası |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `PRODUCT_FEATURE_ID` | varchar | 20 | Ürün özelliği |
| `DELIVERABLE_TYPE_ID` | varchar | 20 | İş çıktısı türü |
| `SKILL_TYPE_ID` | varchar | 20 | Beceri türü |
| `UOM_ID` | varchar | 20 | Ölçü birimi |
| `WORK_EFFORT_ID` | varchar | 20 | İş |
| `CUST_REQUEST_ID` | varchar | 20 | Müşteri talebi |
| `CUST_REQUEST_ITEM_SEQ_ID` | varchar | 20 | Talep satır numarası |
| `QUANTITY` | numeric | 18,6 | Miktar |
| `SELECTED_AMOUNT` | numeric | 18,6 | Seçilen miktar (kg, metre) |
| `QUOTE_UNIT_PRICE` | numeric | 18,2 | Teklif birim fiyatı |
| `RESERV_START` | timestamptz |  | Rezervasyon başlangıcı |
| `RESERV_LENGTH` | numeric | 18,6 | Rezervasyon süresi |
| `RESERV_PERSONS` | numeric | 18,6 | Rezervasyondaki kişi sayısı |
| `CONFIG_ID` | varchar | 20 | Yapılandırma kodu |
| `ESTIMATED_DELIVERY_DATE` | timestamptz |  | Tahmini teslim tarihi |
| `COMMENTS` | varchar | 255 | Yorum |
| `IS_PROMO` | char | 1 | Kampanya satırı mı? (`Y`, `N`) |
| `LEAD_TIME_DAYS` | numeric | 20,0 | Teslim süresi (gün) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `QUOTE_ID` | [`QUOTE`](#quote) | QUOTE_ID ile eşleşir |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `PRODUCT_FEATURE_ID` | [`PRODUCT_FEATURE`](05-kategori.md#product_feature) | PRODUCT_FEATURE_ID ile eşleşir |
| `DELIVERABLE_TYPE_ID` | [`DELIVERABLE_TYPE`](19-is.md#deliverable_type) | DELIVERABLE_TYPE_ID ile eşleşir |
| `SKILL_TYPE_ID` | [`SKILL_TYPE`](20-ik.md#skill_type) | SKILL_TYPE_ID ile eşleşir |
| `UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `WORK_EFFORT_ID` | [`WORK_EFFORT`](19-is.md#work_effort) | WORK_EFFORT_ID ile eşleşir |
| `CUST_REQUEST_ID` | [`CUST_REQUEST`](#cust_request) | CUST_REQUEST_ID ile eşleşir |
| `CUST_REQUEST_ITEM_SEQ_ID` | [`CUST_REQUEST_ITEM`](#cust_request_item) | CUST_REQUEST_ID, CUST_REQUEST_ITEM_SEQ_ID birlikte eşleşir |

## QUOTE_ADJUSTMENT

Teklife eklenen vergi, kargo ve iskonto

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `QUOTE_ADJUSTMENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `QUOTE_ADJUSTMENT_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `QUOTE_ID` | varchar | 20 | Teklif |
| `QUOTE_ITEM_SEQ_ID` | varchar | 20 | Teklif satır numarası |
| `COMMENTS` | varchar | 255 | Yorum |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `AMOUNT` | numeric | 18,2 | Tutar |
| `PRODUCT_PROMO_ID` | varchar | 20 | Kampanya |
| `PRODUCT_PROMO_RULE_ID` | varchar | 20 | Kampanya kuralı |
| `PRODUCT_PROMO_ACTION_SEQ_ID` | varchar | 20 | Kampanya sonucu sıra numarası |
| `PRODUCT_FEATURE_ID` | varchar | 20 | Ürün özelliği |
| `CORRESPONDING_PRODUCT_ID` | varchar | 20 | Karşılık gelen ürün |
| `SOURCE_REFERENCE_ID` | varchar | 60 | Kaynak kaydın kodu |
| `SOURCE_PERCENTAGE` | numeric | 18,6 | Kaynak yüzdesi |
| `CUSTOMER_REFERENCE_ID` | varchar | 60 | Müşterinin referans numarası |
| `PRIMARY_GEO_ID` | varchar | 20 | Ülke veya asıl bölge |
| `SECONDARY_GEO_ID` | varchar | 20 | İl veya ikincil bölge |
| `EXEMPT_AMOUNT` | numeric | 18,2 | Vergiden muaf tutar |
| `TAX_AUTH_GEO_ID` | varchar | 20 | Vergi bölgesi |
| `TAX_AUTH_PARTY_ID` | varchar | 20 | Vergi dairesinin kodu |
| `OVERRIDE_GL_ACCOUNT_ID` | varchar | 20 | Elle seçilen muhasebe hesabı |
| `INCLUDE_IN_TAX` | char | 1 | Vergi matrahına dahil mi? (`Y`, `N`) |
| `INCLUDE_IN_SHIPPING` | char | 1 | Kargo hesabına dahil mi? (`Y`, `N`) |
| `CREATED_DATE` | timestamptz |  | Oluşturma tarihi |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Oluşturan kullanıcı |
| `LAST_MODIFIED_DATE` | timestamptz |  | Son değişiklik tarihi |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `QUOTE_ID` | [`QUOTE`](#quote) | QUOTE_ID ile eşleşir |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |
| `QUOTE_ITEM_SEQ_ID` | [`QUOTE_ITEM`](#quote_item) | QUOTE_ID, QUOTE_ITEM_SEQ_ID birlikte eşleşir |
| `PRODUCT_PROMO_ID` | [`PRODUCT_PROMO`](06-fiyat.md#product_promo) | PRODUCT_PROMO_ID ile eşleşir |
| `PRODUCT_PROMO_RULE_ID` | [`PRODUCT_PROMO_RULE`](06-fiyat.md#product_promo_rule) | PRODUCT_PROMO_ID, PRODUCT_PROMO_RULE_ID birlikte eşleşir |
| `PRODUCT_PROMO_ACTION_SEQ_ID` | [`PRODUCT_PROMO_ACTION`](06-fiyat.md#product_promo_action) | PRODUCT_PROMO_ID, PRODUCT_PROMO_RULE_ID, PRODUCT_PROMO_ACTION_SEQ_ID birlikte eşleşir |
| `PRIMARY_GEO_ID` | [`GEO`](23-ortak.md#geo) | GEO_ID ile eşleşir |
| `SECONDARY_GEO_ID` | [`GEO`](23-ortak.md#geo) | GEO_ID ile eşleşir |
| `TAX_AUTH_PARTY_ID` | [`TAX_AUTHORITY`](14-fatura.md#tax_authority) | TAX_AUTH_GEO_ID, TAX_AUTH_PARTY_ID birlikte eşleşir |
| `OVERRIDE_GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | GL_ACCOUNT_ID ile eşleşir |

## QUOTE_COEFFICIENT

Teklif hesabındaki katsayılar

**Birincil anahtar:** `QUOTE_ID + COEFF_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `QUOTE_ID` | varchar | 20 | Teklif |
| `COEFF_NAME` | varchar | 60 | Katsayı adı |
| `COEFF_VALUE` | numeric | 18,6 | Katsayı değeri |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `QUOTE_ID` | [`QUOTE`](#quote) | QUOTE_ID ile eşleşir |

## QUOTE_WORK_EFFORT

Teklife bağlı işler

**Birincil anahtar:** `QUOTE_ID + WORK_EFFORT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `QUOTE_ID` | varchar | 20 | Teklif |
| `WORK_EFFORT_ID` | varchar | 20 | İş |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `QUOTE_ID` | [`QUOTE`](#quote) | QUOTE_ID ile eşleşir |
| `WORK_EFFORT_ID` | [`WORK_EFFORT`](19-is.md#work_effort) | WORK_EFFORT_ID ile eşleşir |

## CUST_REQUEST

Müşteri talepleri

**Birincil anahtar:** `CUST_REQUEST_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CUST_REQUEST_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `CUST_REQUEST_TYPE_ID` | varchar | 20 | Müşteri talebi türü |
| `CUST_REQUEST_CATEGORY_ID` | varchar | 20 | Talep kategorisi |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `FROM_PARTY_ID` | varchar | 20 | Gönderen veya talep eden taraf |
| `PRIORITY` | numeric | 20,0 | Öncelik |
| `CUST_REQUEST_DATE` | timestamptz |  | Talep tarihi |
| `RESPONSE_REQUIRED_DATE` | timestamptz |  | Yanıt istenen tarih |
| `CUST_REQUEST_NAME` | varchar | 100 | Talep adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `MAXIMUM_AMOUNT_UOM_ID` | varchar | 20 | En yüksek tutar (birim) |
| `PRODUCT_STORE_ID` | varchar | 20 | Mağaza |
| `SALES_CHANNEL_ENUM_ID` | varchar | 20 | Satış kanalı |
| `FULFILL_CONTACT_MECH_ID` | varchar | 20 | Karşılama adresi |
| `CURRENCY_UOM_ID` | varchar | 20 | Para birimi |
| `OPEN_DATE_TIME` | timestamptz |  | Açılma zamanı |
| `CLOSED_DATE_TIME` | timestamptz |  | Kapanma zamanı |
| `INTERNAL_COMMENT` | varchar | 255 | İç açıklama |
| `REASON` | varchar | 255 | Neden |
| `CREATED_DATE` | timestamptz |  | Oluşturma tarihi |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Oluşturan kullanıcı |
| `LAST_MODIFIED_DATE` | timestamptz |  | Son değişiklik tarihi |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CUST_REQUEST_TYPE_ID` | [`CUST_REQUEST_TYPE`](#cust_request_type) | CUST_REQUEST_TYPE_ID ile eşleşir |
| `CUST_REQUEST_CATEGORY_ID` | [`CUST_REQUEST_CATEGORY`](#cust_request_category) | CUST_REQUEST_CATEGORY_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `FROM_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `MAXIMUM_AMOUNT_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](07-magaza.md#product_store) | PRODUCT_STORE_ID ile eşleşir |
| `SALES_CHANNEL_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | ENUM_ID ile eşleşir |
| `FULFILL_CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | CONTACT_MECH_ID ile eşleşir |
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |

## CUST_REQUEST_TYPE_ATTR

Müşteri talebi türünün ek özellikleri

**Birincil anahtar:** `CUST_REQUEST_TYPE_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CUST_REQUEST_TYPE_ID` | varchar | 20 | Müşteri talebi türü |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CUST_REQUEST_TYPE_ID` | [`CUST_REQUEST_TYPE`](#cust_request_type) | CUST_REQUEST_TYPE_ID ile eşleşir |

## CUST_REQUEST_TYPE

Müşteri talebi türleri

**Birincil anahtar:** `CUST_REQUEST_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CUST_REQUEST_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |

## CUST_REQUEST_STATUS

Müşteri talebi durum geçmişi

**Birincil anahtar:** `CUST_REQUEST_STATUS_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CUST_REQUEST_STATUS_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `CUST_REQUEST_ID` | varchar | 20 | Müşteri talebi |
| `CUST_REQUEST_ITEM_SEQ_ID` | varchar | 20 | Talep satır numarası |
| `STATUS_DATE` | timestamptz |  | Durum tarihi |
| `CHANGE_BY_USER_LOGIN_ID` | varchar | 255 | Değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `CUST_REQUEST_ID` | [`CUST_REQUEST`](#cust_request) | CUST_REQUEST_ID ile eşleşir |
| `CUST_REQUEST_ITEM_SEQ_ID` | [`CUST_REQUEST_ITEM`](#cust_request_item) | CUST_REQUEST_ID, CUST_REQUEST_ITEM_SEQ_ID birlikte eşleşir |
| `CHANGE_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |

## CUST_REQUEST_NOTE

Müşteri talebi notları

**Birincil anahtar:** `CUST_REQUEST_ID + NOTE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CUST_REQUEST_ID` | varchar | 20 | Müşteri talebi |
| `NOTE_ID` | varchar | 20 | Not |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CUST_REQUEST_ID` | [`CUST_REQUEST`](#cust_request) | CUST_REQUEST_ID ile eşleşir |
| `NOTE_ID` | [`NOTE_DATA`](23-ortak.md#note_data) | NOTE_ID ile eşleşir |

## CUST_REQUEST_CONTENT

Müşteri talebi kaydına bağlı içerikler (belge, görsel, metin)

**Birincil anahtar:** `CUST_REQUEST_ID + CONTENT_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CUST_REQUEST_ID` | varchar | 20 | Müşteri talebi |
| `CONTENT_ID` | varchar | 20 | İçerik |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CUST_REQUEST_ID` | [`CUST_REQUEST`](#cust_request) | CUST_REQUEST_ID ile eşleşir |
| `CONTENT_ID` | [`CONTENT`](22-icerik.md#content) | CONTENT_ID ile eşleşir |

## CUST_REQUEST_ATTRIBUTE

Müşteri talebi kaydının ek özellikleri

**Birincil anahtar:** `CUST_REQUEST_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CUST_REQUEST_ID` | varchar | 20 | Müşteri talebi |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |
| `ATTR_DESCRIPTION` | varchar | 255 | Özellik açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CUST_REQUEST_ID` | [`CUST_REQUEST`](#cust_request) | CUST_REQUEST_ID ile eşleşir |

## CUST_REQUEST_ITEM

Müşteri talebi satırları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `CUST_REQUEST_ID + CUST_REQUEST_ITEM_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CUST_REQUEST_ID` | varchar | 20 | Müşteri talebi |
| `CUST_REQUEST_ITEM_SEQ_ID` | varchar | 20 | Talep satır numarası |
| `CUST_REQUEST_RESOLUTION_ID` | varchar | 20 | Talep sonucu |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `PRIORITY` | numeric | 20,0 | Öncelik |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |
| `REQUIRED_BY_DATE` | timestamptz |  | İstenen tarih |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `QUANTITY` | numeric | 18,6 | Miktar |
| `SELECTED_AMOUNT` | numeric | 18,6 | Seçilen miktar (kg, metre) |
| `MAXIMUM_AMOUNT` | numeric | 18,2 | En yüksek tutar |
| `RESERV_START` | timestamptz |  | Rezervasyon başlangıcı |
| `RESERV_LENGTH` | numeric | 18,6 | Rezervasyon süresi |
| `RESERV_PERSONS` | numeric | 18,6 | Rezervasyondaki kişi sayısı |
| `CONFIG_ID` | varchar | 20 | Yapılandırma kodu |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CUST_REQUEST_ID` | [`CUST_REQUEST`](#cust_request) | CUST_REQUEST_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `CUST_REQUEST_RESOLUTION_ID` | [`CUST_REQUEST_RESOLUTION`](#cust_request_resolution) | CUST_REQUEST_RESOLUTION_ID ile eşleşir |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |

## CUST_REQUEST_CATEGORY

Müşteri talebi kategorileri

**Birincil anahtar:** `CUST_REQUEST_CATEGORY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CUST_REQUEST_CATEGORY_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `CUST_REQUEST_TYPE_ID` | varchar | 20 | Müşteri talebi türü |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CUST_REQUEST_TYPE_ID` | [`CUST_REQUEST_TYPE`](#cust_request_type) | CUST_REQUEST_TYPE_ID ile eşleşir |

## CUST_REQUEST_COMM_EVENT

Taleple ilgili görüşmeler

**Birincil anahtar:** `CUST_REQUEST_ID + COMMUNICATION_EVENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CUST_REQUEST_ID` | varchar | 20 | Müşteri talebi |
| `COMMUNICATION_EVENT_ID` | varchar | 20 | Görüşme |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CUST_REQUEST_ID` | [`CUST_REQUEST`](#cust_request) | CUST_REQUEST_ID ile eşleşir |
| `COMMUNICATION_EVENT_ID` | [`COMMUNICATION_EVENT`](02-iletisim.md#communication_event) | COMMUNICATION_EVENT_ID ile eşleşir |

## CUST_REQUEST_ITEM_WORK_EFFORT

Talep satırına bağlı işler

**Birincil anahtar:** `CUST_REQUEST_ID + CUST_REQUEST_ITEM_SEQ_ID + WORK_EFFORT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CUST_REQUEST_ID` | varchar | 20 | Müşteri talebi |
| `CUST_REQUEST_ITEM_SEQ_ID` | varchar | 20 | Talep satır numarası |
| `WORK_EFFORT_ID` | varchar | 20 | İş |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CUST_REQUEST_ITEM_SEQ_ID` | [`CUST_REQUEST_ITEM`](#cust_request_item) | CUST_REQUEST_ID, CUST_REQUEST_ITEM_SEQ_ID birlikte eşleşir |
| `CUST_REQUEST_ID` | [`CUST_REQUEST`](#cust_request) | CUST_REQUEST_ID ile eşleşir |
| `WORK_EFFORT_ID` | [`WORK_EFFORT`](19-is.md#work_effort) | WORK_EFFORT_ID ile eşleşir |

## CUST_REQUEST_RESOLUTION

Talep sonuçları

**Birincil anahtar:** `CUST_REQUEST_RESOLUTION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CUST_REQUEST_RESOLUTION_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `CUST_REQUEST_TYPE_ID` | varchar | 20 | Müşteri talebi türü |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CUST_REQUEST_TYPE_ID` | [`CUST_REQUEST_TYPE`](#cust_request_type) | CUST_REQUEST_TYPE_ID ile eşleşir |

## CUST_REQUEST_PARTY

Taleple ilgili kişi ve kuruluşlar

**Birincil anahtar:** `CUST_REQUEST_ID + PARTY_ID + ROLE_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CUST_REQUEST_ID` | varchar | 20 | Müşteri talebi |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CUST_REQUEST_ID` | [`CUST_REQUEST`](#cust_request) | CUST_REQUEST_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |

## CUST_REQUEST_WORK_EFFORT

Talebe bağlı işler

**Birincil anahtar:** `CUST_REQUEST_ID + WORK_EFFORT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CUST_REQUEST_ID` | varchar | 20 | Müşteri talebi |
| `WORK_EFFORT_ID` | varchar | 20 | İş |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CUST_REQUEST_ID` | [`CUST_REQUEST`](#cust_request) | CUST_REQUEST_ID ile eşleşir |
| `WORK_EFFORT_ID` | [`WORK_EFFORT`](19-is.md#work_effort) | WORK_EFFORT_ID ile eşleşir |

## RESPONDING_PARTY

Teklif istenen tedarikçiler

**Birincil anahtar:** `RESPONDING_PARTY_SEQ_ID + CUST_REQUEST_ID + PARTY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RESPONDING_PARTY_SEQ_ID` | varchar | 20 | Yanıt veren taraf sıra numarası |
| `CUST_REQUEST_ID` | varchar | 20 | Müşteri talebi |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `CONTACT_MECH_ID` | varchar | 20 | İletişim bilgisi |
| `DATE_SENT` | timestamptz |  | Gönderim tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CUST_REQUEST_ID` | [`CUST_REQUEST`](#cust_request) | CUST_REQUEST_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | CONTACT_MECH_ID ile eşleşir |

## QUOTE_TERM_ATTRIBUTE

Teklif koşullarının ek özellikleri

**Birincil anahtar:** `TERM_TYPE_ID + QUOTE_ID + QUOTE_ITEM_SEQ_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TERM_TYPE_ID` | varchar | 20 | Koşul türü |
| `QUOTE_ID` | varchar | 20 | Teklif |
| `QUOTE_ITEM_SEQ_ID` | varchar | 20 | Teklif satır numarası |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |
| `ATTR_DESCRIPTION` | varchar | 255 | Özellik açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `QUOTE_ITEM_SEQ_ID` | [`QUOTE_TERM`](#quote_term) | TERM_TYPE_ID, QUOTE_ID, QUOTE_ITEM_SEQ_ID birlikte eşleşir |

## CUST_REQUEST_ITEM_NOTE

Talep satırı notları

**Birincil anahtar:** `CUST_REQUEST_ID + CUST_REQUEST_ITEM_SEQ_ID + NOTE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CUST_REQUEST_ID` | varchar | 20 | Müşteri talebi |
| `CUST_REQUEST_ITEM_SEQ_ID` | varchar | 20 | Talep satır numarası |
| `NOTE_ID` | varchar | 20 | Not |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CUST_REQUEST_ITEM_SEQ_ID` | [`CUST_REQUEST_ITEM`](#cust_request_item) | CUST_REQUEST_ID, CUST_REQUEST_ITEM_SEQ_ID birlikte eşleşir |
| `NOTE_ID` | [`NOTE_DATA`](23-ortak.md#note_data) | NOTE_ID ile eşleşir |
