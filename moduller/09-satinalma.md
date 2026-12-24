# Satınalma ve İhtiyaç Modülü

[← Ana sayfa](../README.md) · 18 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`SUPPLIER_PRODUCT`](#supplier_product) | Tedarikçinin ürün fiyatı ve teslim süresi | 20 |
| [`SUPPLIER_PRODUCT_FEATURE`](#supplier_product_feature) | Tedarikçinin ürün özellikleri | 5 |
| [`SUPPLIER_PREF_ORDER`](#supplier_pref_order) | Tedarikçi tercih sıraları | 2 |
| [`SUPPLIER_RATING_TYPE`](#supplier_rating_type) | Tedarikçi puan türleri | 2 |
| [`REORDER_GUIDELINE`](#reorder_guideline) | Yeniden sipariş kuralları | 10 |
| [`MARKET_INTEREST`](#market_interest) | Müşteri sınıfının ilgilendiği kategoriler | 4 |
| [`REQUIREMENT`](#requirement) | Satınalma ve üretim ihtiyaçları | 19 |
| [`REQUIREMENT_TYPE_ATTR`](#requirement_type_attr) | İhtiyaç kaydı türünün ek özellikleri | 3 |
| [`REQUIREMENT_TYPE`](#requirement_type) | İhtiyaç kaydı türleri | 4 |
| [`REQUIREMENT_STATUS`](#requirement_status) | İhtiyaç kaydı durum geçmişi | 4 |
| [`REQUIREMENT_ROLE`](#requirement_role) | İhtiyaç kaydı ile ilgili kişiler ve rolleri | 5 |
| [`REQUIREMENT_ATTRIBUTE`](#requirement_attribute) | İhtiyaç kaydı kaydının ek özellikleri | 4 |
| [`REQUIREMENT_BUDGET_ALLOCATION`](#requirement_budget_allocation) | İhtiyaca ayrılan bütçe | 4 |
| [`REQUIREMENT_CUST_REQUEST`](#requirement_cust_request) | Müşteri talebinden doğan ihtiyaçlar | 3 |
| [`ORDER_REQUIREMENT_COMMITMENT`](#order_requirement_commitment) | İhtiyacı karşılayan sipariş satırları | 4 |
| [`DESIRED_FEATURE`](#desired_feature) | İhtiyaçta istenen özellikler | 2 |
| [`WORK_REQUIREMENT_FULFILLMENT`](#work_requirement_fulfillment) | İhtiyacı karşılayan işler | 3 |
| [`WORK_REQ_FULF_TYPE`](#work_req_fulf_type) | İhtiyacı karşılama türleri | 2 |

## SUPPLIER_PRODUCT

Tedarikçinin ürün fiyatı ve teslim süresi

**Birincil anahtar:** `PRODUCT_ID + PARTY_ID + CURRENCY_UOM_ID + MINIMUM_ORDER_QUANTITY + AVAILABLE_FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `CURRENCY_UOM_ID` | varchar | 20 | Para birimi |
| `MINIMUM_ORDER_QUANTITY` | numeric | 18,6 | En az sipariş miktarı |
| `AVAILABLE_FROM_DATE` | timestamptz |  | Satın alınabildiği ilk tarih |
| `AVAILABLE_THRU_DATE` | timestamptz |  | Satın alınabildiği son tarih |
| `SUPPLIER_PREF_ORDER_ID` | varchar | 20 | Tedarikçi tercih sırası |
| `SUPPLIER_RATING_TYPE_ID` | varchar | 20 | Tedarikçi puan türü |
| `STANDARD_LEAD_TIME_DAYS` | numeric | 18,6 | Standart teslim süresi (gün) |
| `ORDER_QTY_INCREMENTS` | numeric | 18,6 | Sipariş miktarı katı |
| `UNITS_INCLUDED` | numeric | 18,6 | İçerdiği birim |
| `QUANTITY_UOM_ID` | varchar | 20 | Miktar birimi |
| `AGREEMENT_ID` | varchar | 20 | Sözleşme |
| `AGREEMENT_ITEM_SEQ_ID` | varchar | 20 | Sözleşme madde numarası |
| `LAST_PRICE` | numeric | 18,3 | Son alış fiyatı |
| `SHIPPING_PRICE` | numeric | 18,3 | Kargo fiyatı |
| `SUPPLIER_PRODUCT_NAME` | varchar | 100 | Tedarikçinin ürün adı |
| `SUPPLIER_PRODUCT_ID` | varchar | 60 | Tedarikçinin ürün kodu |
| `CAN_DROP_SHIP` | char | 1 | Doğrudan sevk edebilir mi? (`Y`, `N`) |
| `COMMENTS` | varchar | 255 | Yorum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `SUPPLIER_PREF_ORDER_ID` | [`SUPPLIER_PREF_ORDER`](#supplier_pref_order) | SUPPLIER_PREF_ORDER_ID ile eşleşir |
| `SUPPLIER_RATING_TYPE_ID` | [`SUPPLIER_RATING_TYPE`](#supplier_rating_type) | SUPPLIER_RATING_TYPE_ID ile eşleşir |
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `QUANTITY_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `AGREEMENT_ITEM_SEQ_ID` | [`AGREEMENT_ITEM`](03-sozlesme.md#agreement_item) | AGREEMENT_ID, AGREEMENT_ITEM_SEQ_ID birlikte eşleşir |

## SUPPLIER_PRODUCT_FEATURE

Tedarikçinin ürün özellikleri

**Birincil anahtar:** `PARTY_ID + PRODUCT_FEATURE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `PRODUCT_FEATURE_ID` | varchar | 20 | Ürün özelliği |
| `DESCRIPTION` | varchar | 100 | Açıklama |
| `UOM_ID` | varchar | 20 | Ölçü birimi |
| `ID_CODE` | varchar | 20 | Kısa kod |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `PRODUCT_FEATURE_ID` | [`PRODUCT_FEATURE`](05-kategori.md#product_feature) | PRODUCT_FEATURE_ID ile eşleşir |
| `UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |

## SUPPLIER_PREF_ORDER

Tedarikçi tercih sıraları

**Birincil anahtar:** `SUPPLIER_PREF_ORDER_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SUPPLIER_PREF_ORDER_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## SUPPLIER_RATING_TYPE

Tedarikçi puan türleri

**Birincil anahtar:** `SUPPLIER_RATING_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SUPPLIER_RATING_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## REORDER_GUIDELINE

Yeniden sipariş kuralları

**Birincil anahtar:** `REORDER_GUIDELINE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `REORDER_GUIDELINE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `FACILITY_ID` | varchar | 20 | Tesis |
| `GEO_ID` | varchar | 20 | Bölge |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `REORDER_QUANTITY` | numeric | 18,6 | Yeniden sipariş miktarı |
| `REORDER_LEVEL` | numeric | 18,6 | Yeniden sipariş düzeyi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | FACILITY_ID ile eşleşir |
| `GEO_ID` | [`GEO`](23-ortak.md#geo) | GEO_ID ile eşleşir |

## MARKET_INTEREST

Müşteri sınıfının ilgilendiği kategoriler

**Birincil anahtar:** `PRODUCT_CATEGORY_ID + PARTY_CLASSIFICATION_GROUP_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Ürün kategorisi |
| `PARTY_CLASSIFICATION_GROUP_ID` | varchar | 20 | Sınıf grubu |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](05-kategori.md#product_category) | PRODUCT_CATEGORY_ID ile eşleşir |
| `PARTY_CLASSIFICATION_GROUP_ID` | [`PARTY_CLASSIFICATION_GROUP`](01-kisi.md#party_classification_group) | PARTY_CLASSIFICATION_GROUP_ID ile eşleşir |

## REQUIREMENT

Satınalma ve üretim ihtiyaçları

**Birincil anahtar:** `REQUIREMENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `REQUIREMENT_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `REQUIREMENT_TYPE_ID` | varchar | 20 | İhtiyaç kaydı türü |
| `FACILITY_ID` | varchar | 20 | Tesis |
| `DELIVERABLE_ID` | varchar | 20 | İş çıktısı |
| `FIXED_ASSET_ID` | varchar | 20 | Duran varlık |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `REQUIREMENT_START_DATE` | timestamptz |  | İhtiyaç başlangıcı |
| `REQUIRED_BY_DATE` | timestamptz |  | İstenen tarih |
| `ESTIMATED_BUDGET` | numeric | 18,2 | Tahmini bütçe |
| `QUANTITY` | numeric | 18,6 | Miktar |
| `USE_CASE` | text |  | Kullanım durumu |
| `REASON` | varchar | 255 | Neden |
| `CREATED_DATE` | timestamptz |  | Oluşturma tarihi |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Oluşturan kullanıcı |
| `LAST_MODIFIED_DATE` | timestamptz |  | Son değişiklik tarihi |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Son değiştiren kullanıcı |
| `FACILITY_ID_TO` | varchar | 20 | Hedef tesis |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `REQUIREMENT_TYPE_ID` | [`REQUIREMENT_TYPE`](#requirement_type) | REQUIREMENT_TYPE_ID ile eşleşir |
| `FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | FACILITY_ID ile eşleşir |
| `DELIVERABLE_ID` | [`DELIVERABLE`](19-is.md#deliverable) | DELIVERABLE_ID ile eşleşir |
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](17-varlik.md#fixed_asset) | FIXED_ASSET_ID ile eşleşir |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |

## REQUIREMENT_TYPE_ATTR

İhtiyaç kaydı türünün ek özellikleri

**Birincil anahtar:** `REQUIREMENT_TYPE_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `REQUIREMENT_TYPE_ID` | varchar | 20 | İhtiyaç kaydı türü |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `REQUIREMENT_TYPE_ID` | [`REQUIREMENT_TYPE`](#requirement_type) | REQUIREMENT_TYPE_ID ile eşleşir |

## REQUIREMENT_TYPE

İhtiyaç kaydı türleri

**Birincil anahtar:** `REQUIREMENT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `REQUIREMENT_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## REQUIREMENT_STATUS

İhtiyaç kaydı durum geçmişi

**Birincil anahtar:** `REQUIREMENT_ID + STATUS_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `REQUIREMENT_ID` | varchar | 20 | İhtiyaç kaydı |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `STATUS_DATE` | timestamptz |  | Durum tarihi |
| `CHANGE_BY_USER_LOGIN_ID` | varchar | 255 | Değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `REQUIREMENT_ID` | [`REQUIREMENT`](#requirement) | REQUIREMENT_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `CHANGE_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |

## REQUIREMENT_ROLE

İhtiyaç kaydı ile ilgili kişiler ve rolleri

**Birincil anahtar:** `REQUIREMENT_ID + PARTY_ID + ROLE_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `REQUIREMENT_ID` | varchar | 20 | İhtiyaç kaydı |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `REQUIREMENT_ID` | [`REQUIREMENT`](#requirement) | REQUIREMENT_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |

## REQUIREMENT_ATTRIBUTE

İhtiyaç kaydı kaydının ek özellikleri

**Birincil anahtar:** `REQUIREMENT_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `REQUIREMENT_ID` | varchar | 20 | İhtiyaç kaydı |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |
| `ATTR_DESCRIPTION` | varchar | 255 | Özellik açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `REQUIREMENT_ID` | [`REQUIREMENT`](#requirement) | REQUIREMENT_ID ile eşleşir |

## REQUIREMENT_BUDGET_ALLOCATION

İhtiyaca ayrılan bütçe

**Birincil anahtar:** `BUDGET_ID + BUDGET_ITEM_SEQ_ID + REQUIREMENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BUDGET_ID` | varchar | 20 | Bütçe |
| `BUDGET_ITEM_SEQ_ID` | varchar | 20 | Bütçe kalemi numarası |
| `REQUIREMENT_ID` | varchar | 20 | İhtiyaç kaydı |
| `AMOUNT` | numeric | 18,2 | Tutar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BUDGET_ID` | [`BUDGET`](16-muhasebe.md#budget) | BUDGET_ID ile eşleşir |
| `BUDGET_ITEM_SEQ_ID` | [`BUDGET_ITEM`](16-muhasebe.md#budget_item) | BUDGET_ID, BUDGET_ITEM_SEQ_ID birlikte eşleşir |
| `REQUIREMENT_ID` | [`REQUIREMENT`](#requirement) | REQUIREMENT_ID ile eşleşir |

## REQUIREMENT_CUST_REQUEST

Müşteri talebinden doğan ihtiyaçlar

**Birincil anahtar:** `CUST_REQUEST_ID + CUST_REQUEST_ITEM_SEQ_ID + REQUIREMENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CUST_REQUEST_ID` | varchar | 20 | Müşteri talebi |
| `CUST_REQUEST_ITEM_SEQ_ID` | varchar | 20 | Talep satır numarası |
| `REQUIREMENT_ID` | varchar | 20 | İhtiyaç kaydı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CUST_REQUEST_ID` | [`CUST_REQUEST`](11-teklif.md#cust_request) | CUST_REQUEST_ID ile eşleşir |
| `CUST_REQUEST_ITEM_SEQ_ID` | [`CUST_REQUEST_ITEM`](11-teklif.md#cust_request_item) | CUST_REQUEST_ID, CUST_REQUEST_ITEM_SEQ_ID birlikte eşleşir |
| `REQUIREMENT_ID` | [`REQUIREMENT`](#requirement) | REQUIREMENT_ID ile eşleşir |

## ORDER_REQUIREMENT_COMMITMENT

İhtiyacı karşılayan sipariş satırları

**Birincil anahtar:** `ORDER_ID + ORDER_ITEM_SEQ_ID + REQUIREMENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Sipariş |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Sipariş satır numarası |
| `REQUIREMENT_ID` | varchar | 20 | İhtiyaç kaydı |
| `QUANTITY` | numeric | 18,6 | Miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](10-siparis.md#order_header) | ORDER_ID ile eşleşir |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](10-siparis.md#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID birlikte eşleşir |
| `REQUIREMENT_ID` | [`REQUIREMENT`](#requirement) | REQUIREMENT_ID ile eşleşir |

## DESIRED_FEATURE

İhtiyaçta istenen özellikler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `DESIRED_FEATURE_ID + REQUIREMENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `REQUIREMENT_ID` | varchar | 20 | İhtiyaç kaydı |
| `PRODUCT_FEATURE_ID` | varchar | 20 | Ürün özelliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `REQUIREMENT_ID` | [`REQUIREMENT`](#requirement) | REQUIREMENT_ID ile eşleşir |
| `PRODUCT_FEATURE_ID` | [`PRODUCT_FEATURE`](05-kategori.md#product_feature) | PRODUCT_FEATURE_ID ile eşleşir |

## WORK_REQUIREMENT_FULFILLMENT

İhtiyacı karşılayan işler

**Birincil anahtar:** `REQUIREMENT_ID + WORK_EFFORT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `REQUIREMENT_ID` | varchar | 20 | İhtiyaç kaydı |
| `WORK_EFFORT_ID` | varchar | 20 | İş |
| `WORK_REQ_FULF_TYPE_ID` | varchar | 20 | Karşılama türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `REQUIREMENT_ID` | [`REQUIREMENT`](#requirement) | REQUIREMENT_ID ile eşleşir |
| `WORK_EFFORT_ID` | [`WORK_EFFORT`](19-is.md#work_effort) | WORK_EFFORT_ID ile eşleşir |
| `WORK_REQ_FULF_TYPE_ID` | [`WORK_REQ_FULF_TYPE`](#work_req_fulf_type) | WORK_REQ_FULF_TYPE_ID ile eşleşir |

## WORK_REQ_FULF_TYPE

İhtiyacı karşılama türleri

**Birincil anahtar:** `WORK_REQ_FULF_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WORK_REQ_FULF_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
