# Siparişler Modülü

[← Ana sayfa](../README.md) · 55 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`ORDER_HEADER`](#order_header) | Sipariş başlıkları (satış ve satınalma) | 28 |
| [`ORDER_ITEM`](#order_item) | Sipariş satırları | 43 |
| [`ORDER_ADJUSTMENT`](#order_adjustment) | Siparişe eklenen vergi, kargo ve iskonto tutarları | 33 |
| [`ORDER_ADJUSTMENT_TYPE_ATTR`](#order_adjustment_type_attr) | Sipariş düzeltmesi türünün ek özellikleri | 3 |
| [`ORDER_ADJUSTMENT_TYPE`](#order_adjustment_type) | Sipariş düzeltmesi türleri | 4 |
| [`ORDER_ADJUSTMENT_ATTRIBUTE`](#order_adjustment_attribute) | Sipariş düzeltmesi kaydının ek özellikleri | 4 |
| [`ORDER_ADJUSTMENT_BILLING`](#order_adjustment_billing) | Faturalanan sipariş düzeltmeleri | 4 |
| [`ORDER_ROLE`](#order_role) | Siparişteki müşteri, tedarikçi ve diğer kişiler | 3 |
| [`ORDER_STATUS`](#order_status) | Siparişin durum geçmişi | 8 |
| [`ORDER_PAYMENT_PREFERENCE`](#order_payment_preference) | Siparişin ödeme yöntemi | 19 |
| [`ORDER_ITEM_SHIP_GROUP`](#order_item_ship_group) | Siparişin sevkiyat grupları (adres, taşıyıcı) | 20 |
| [`ORDER_ITEM_SHIP_GROUP_ASSOC`](#order_item_ship_group_assoc) | Sevkiyat grubundaki satır ve miktarlar | 5 |
| [`ORDER_ITEM_SHIP_GRP_INV_RES`](#order_item_ship_grp_inv_res) | Sipariş için ayrılan stok | 13 |
| [`ORDER_ITEM_BILLING`](#order_item_billing) | Sipariş satırı ile fatura satırı bağlantısı | 8 |
| [`ORDER_SHIPMENT`](#order_shipment) | Sipariş satırı ile sevkiyat satırı bağlantısı | 6 |
| [`ORDER_ITEM_ASSOC`](#order_item_assoc) | Birbirine bağlı sipariş satırları | 7 |
| [`ORDER_ITEM_CHANGE`](#order_item_change) | Sipariş satırı değişiklikleri | 12 |
| [`ORDER_ITEM_CONTACT_MECH`](#order_item_contact_mech) | Sipariş satırının iletişim bilgileri | 4 |
| [`ORDER_ITEM_GROUP`](#order_item_group) | Sipariş satırı grupları | 4 |
| [`ORDER_ITEM_GROUP_ORDER`](#order_item_group_order) | Toplu alıma katılan sipariş satırları | 3 |
| [`ORDER_ITEM_PRICE_INFO`](#order_item_price_info) | Satır fiyatının nasıl hesaplandığı | 8 |
| [`ORDER_CONTACT_MECH`](#order_contact_mech) | Siparişin adres ve iletişim bilgileri | 3 |
| [`ORDER_DELIVERY_SCHEDULE`](#order_delivery_schedule) | Tedarikçinin bildirdiği teslim planı | 6 |
| [`ORDER_HEADER_NOTE`](#order_header_note) | Sipariş notları | 3 |
| [`ORDER_HEADER_WORK_EFFORT`](#order_header_work_effort) | Siparişe bağlı işler | 2 |
| [`ORDER_NOTIFICATION`](#order_notification) | Sipariş için gönderilen bildirimler | 5 |
| [`ORDER_PRODUCT_PROMO_CODE`](#order_product_promo_code) | Siparişte girilen kampanya kodları | 2 |
| [`ORDER_SUMMARY_ENTRY`](#order_summary_entry) | Günlük satış özeti | 6 |
| [`ORDER_DENYLIST`](#order_denylist) | Sipariş veremeyen adres ve telefonlar | 2 |
| [`ORDER_DENYLIST_TYPE`](#order_denylist_type) | Engel listesi türleri | 2 |
| [`COMMUNICATION_EVENT_ORDER`](#communication_event_order) | Siparişle ilgili görüşmeler | 2 |
| [`PRODUCT_ORDER_ITEM`](#product_order_item) | Üretim siparişi ile satış siparişi bağlantısı | 3 |
| [`WORK_ORDER_ITEM_FULFILLMENT`](#work_order_item_fulfillment) | Sipariş satırını karşılayan üretim ve işler | 4 |
| [`CART_ABANDONED_LINE`](#cart_abandoned_line) | Terk edilen sepetlerdeki ürünler | 13 |
| [`SHOPPING_LIST`](#shopping_list) | Alışveriş listeleri | 19 |
| [`SHOPPING_LIST_TYPE`](#shopping_list_type) | Alışveriş listesi türleri | 2 |
| [`SHOPPING_LIST_ITEM`](#shopping_list_item) | Alışveriş listesi satırları | 10 |
| [`SHOPPING_LIST_ITEM_SURVEY`](#shopping_list_item_survey) | Liste satırına bağlı anket yanıtları | 3 |
| [`SHOPPING_LIST_WORK_EFFORT`](#shopping_list_work_effort) | Alışveriş listesine bağlı işler | 2 |
| [`ALLOCATION_PLAN_HEADER`](#allocation_plan_header) | Stok dağıtım planları | 7 |
| [`ALLOCATION_PLAN_ITEM`](#allocation_plan_item) | Stok dağıtım planı satırları | 9 |
| [`ALLOCATION_PLAN_TYPE`](#allocation_plan_type) | Dağıtım planı türleri | 3 |
| [`ORDER_ATTRIBUTE`](#order_attribute) | Siparişin ek özellikleri | 4 |
| [`ORDER_CONTENT`](#order_content) | Siparişe eklenen dosya ve içerikler | 6 |
| [`ORDER_CONTENT_TYPE`](#order_content_type) | Sipariş içeriği türleri | 4 |
| [`ORDER_ITEM_ASSOC_TYPE`](#order_item_assoc_type) | Sipariş satırı ilişkisi türleri | 4 |
| [`ORDER_ITEM_ATTRIBUTE`](#order_item_attribute) | Sipariş satırının ek özellikleri | 5 |
| [`ORDER_ITEM_ROLE`](#order_item_role) | Sipariş satırıyla ilgili kişiler ve rolleri | 4 |
| [`ORDER_ITEM_TYPE`](#order_item_type) | Sipariş satırı türleri | 4 |
| [`ORDER_ITEM_TYPE_ATTR`](#order_item_type_attr) | Sipariş satırı türünün ek özellikleri | 3 |
| [`ORDER_TERM`](#order_term) | Sipariş koşulları | 8 |
| [`ORDER_TERM_ATTRIBUTE`](#order_term_attribute) | Sipariş koşullarının ek özellikleri | 6 |
| [`ORDER_TYPE`](#order_type) | Sipariş türleri (satış, satınalma) | 4 |
| [`ORDER_TYPE_ATTR`](#order_type_attr) | Sipariş türünün ek özellikleri | 3 |
| [`SHOPPING_LIST_ITEM_ATTRIBUTE`](#shopping_list_item_attribute) | Alışveriş listesi satırının ek özellikleri | 4 |

## ORDER_HEADER

Sipariş başlıkları (satış ve satınalma)

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `ORDER_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `ORDER_TYPE_ID` | varchar | 20 | Sipariş türü |
| `ORDER_NAME` | varchar | 100 | Sipariş adı |
| `EXTERNAL_ID` | varchar | 20 | Dış sistemdeki kod |
| `SALES_CHANNEL_ENUM_ID` | varchar | 20 | Satış kanalı |
| `ORDER_DATE` | timestamptz |  | Sipariş tarihi |
| `PRIORITY` | char | 1 | Öncelik |
| `ENTRY_DATE` | timestamptz |  | Kayıt tarihi |
| `PICK_SHEET_PRINTED_DATE` | timestamptz |  | Toplama listesinin basıldığı tarih |
| `VISIT_ID` | varchar | 20 | Ziyaret |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `CREATED_BY` | varchar | 255 | Oluşturan |
| `CURRENCY_UOM` | varchar | 20 | Para birimi |
| `SYNC_STATUS_ID` | varchar | 20 | Eşitleme durumu |
| `BILLING_ACCOUNT_ID` | varchar | 20 | Açık hesap |
| `ORIGIN_FACILITY_ID` | varchar | 20 | Çıkış tesisi |
| `WEB_SITE_ID` | varchar | 20 | Web sitesi |
| `PRODUCT_STORE_ID` | varchar | 20 | Mağaza |
| `AGREEMENT_ID` | varchar | 20 | Sözleşme |
| `TERMINAL_ID` | varchar | 60 | Kasa (POS) numarası |
| `TRANSACTION_ID` | varchar | 60 | İşlem numarası |
| `NEEDS_INVENTORY_ISSUANCE` | char | 1 | Stok çıkışı gerekiyor mu? (`Y`, `N`) |
| `IS_RUSH_ORDER` | char | 1 | Acil sipariş mi? (`Y`, `N`) |
| `INTERNAL_CODE` | varchar | 60 | İç kod |
| `REMAINING_SUB_TOTAL` | numeric | 18,2 | Kalan ara toplam |
| `GRAND_TOTAL` | numeric | 18,2 | Genel toplam |
| `IS_VIEWED` | char | 1 | Görüldü mü? (`Y`, `N`) |
| `INVOICE_PER_SHIPMENT` | char | 1 | Her sevkiyata ayrı fatura mı? (`Y`, `N`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_TYPE_ID` | [`ORDER_TYPE`](#order_type) | ORDER_TYPE_ID ile eşleşir |
| `SALES_CHANNEL_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | ENUM_ID ile eşleşir |
| `ORIGIN_FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | FACILITY_ID ile eşleşir |
| `BILLING_ACCOUNT_ID` | [`BILLING_ACCOUNT`](15-odeme.md#billing_account) | BILLING_ACCOUNT_ID ile eşleşir |
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](07-magaza.md#product_store) | PRODUCT_STORE_ID ile eşleşir |
| `CREATED_BY` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `SYNC_STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `CURRENCY_UOM` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `WEB_SITE_ID` | [`WEB_SITE`](24-sistem.md#web_site) | WEB_SITE_ID ile eşleşir |

## ORDER_ITEM

Sipariş satırları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `ORDER_ID + ORDER_ITEM_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Sipariş |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Sipariş satır numarası |
| `EXTERNAL_ID` | varchar | 20 | Dış sistemdeki kod |
| `ORDER_ITEM_TYPE_ID` | varchar | 20 | Sipariş satırı türü |
| `ORDER_ITEM_GROUP_SEQ_ID` | varchar | 20 | Satır grubu numarası |
| `FROM_INVENTORY_ITEM_ID` | varchar | 20 | Kaynak stok kaydı |
| `BUDGET_ID` | varchar | 20 | Bütçe |
| `BUDGET_ITEM_SEQ_ID` | varchar | 20 | Bütçe kalemi numarası |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `SUPPLIER_PRODUCT_ID` | varchar | 60 | Tedarikçinin ürün kodu |
| `PRODUCT_FEATURE_ID` | varchar | 20 | Ürün özelliği |
| `PROD_CATALOG_ID` | varchar | 20 | Katalog |
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Ürün kategorisi |
| `IS_PROMO` | char | 1 | Kampanya satırı mı? (`Y`, `N`) |
| `QUOTE_ID` | varchar | 20 | Teklif |
| `QUOTE_ITEM_SEQ_ID` | varchar | 20 | Teklif satır numarası |
| `SHOPPING_LIST_ID` | varchar | 20 | Alışveriş listesi |
| `SHOPPING_LIST_ITEM_SEQ_ID` | varchar | 20 | Liste satır numarası |
| `SUBSCRIPTION_ID` | varchar | 20 | Abonelik |
| `QUANTITY` | numeric | 18,6 | Miktar |
| `CANCEL_QUANTITY` | numeric | 18,6 | İptal edilen miktar |
| `SELECTED_AMOUNT` | numeric | 18,6 | Seçilen miktar (kg, metre) |
| `UNIT_PRICE` | numeric | 18,3 | Birim fiyat |
| `UNIT_LIST_PRICE` | numeric | 18,3 | Birim liste fiyatı |
| `UNIT_AVERAGE_COST` | numeric | 18,2 | Ortalama birim maliyet |
| `UNIT_RECURRING_PRICE` | numeric | 18,2 | Yinelenen birim fiyat |
| `DISCOUNT_RATE` | numeric | 18,6 | İskonto oranı |
| `IS_MODIFIED_PRICE` | char | 1 | Fiyat elle değiştirildi mi? (`Y`, `N`) |
| `ITEM_DESCRIPTION` | varchar | 255 | Satır açıklaması |
| `COMMENTS` | varchar | 255 | Yorum |
| `CORRESPONDING_PO_ID` | varchar | 20 | Karşı tarafın sipariş numarası |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `SYNC_STATUS_ID` | varchar | 20 | Eşitleme durumu |
| `ESTIMATED_SHIP_DATE` | timestamptz |  | Tahmini sevk tarihi |
| `ESTIMATED_DELIVERY_DATE` | timestamptz |  | Tahmini teslim tarihi |
| `AUTO_CANCEL_DATE` | timestamptz |  | Kendiliğinden iptal tarihi |
| `DONT_CANCEL_SET_DATE` | timestamptz |  | İptal engelinin konduğu tarih |
| `SHIP_BEFORE_DATE` | timestamptz |  | Bu tarihten önce sevk et |
| `SHIP_AFTER_DATE` | timestamptz |  | Bu tarihten sonra sevk et |
| `RESERVE_AFTER_DATE` | timestamptz |  | Bu tarihten sonra stok ayır |
| `OVERRIDE_GL_ACCOUNT_ID` | varchar | 20 | Elle seçilen muhasebe hesabı |
| `SALES_OPPORTUNITY_ID` | varchar | 20 | Satış fırsatı |
| `CHANGE_BY_USER_LOGIN_ID` | varchar | 255 | Değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | ORDER_ID ile eşleşir |
| `ORDER_ITEM_TYPE_ID` | [`ORDER_ITEM_TYPE`](#order_item_type) | ORDER_ITEM_TYPE_ID ile eşleşir |
| `ORDER_ITEM_GROUP_SEQ_ID` | [`ORDER_ITEM_GROUP`](#order_item_group) | ORDER_ID, ORDER_ITEM_GROUP_SEQ_ID birlikte eşleşir |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `FROM_INVENTORY_ITEM_ID` | [`INVENTORY_ITEM`](08-stok.md#inventory_item) | INVENTORY_ITEM_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `SYNC_STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `QUOTE_ITEM_SEQ_ID` | [`QUOTE_ITEM`](11-teklif.md#quote_item) | QUOTE_ID, QUOTE_ITEM_SEQ_ID birlikte eşleşir |
| `SHOPPING_LIST_ITEM_SEQ_ID` | [`SHOPPING_LIST_ITEM`](#shopping_list_item) | SHOPPING_LIST_ID, SHOPPING_LIST_ITEM_SEQ_ID birlikte eşleşir |
| `OVERRIDE_GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | GL_ACCOUNT_ID ile eşleşir |
| `SALES_OPPORTUNITY_ID` | [`SALES_OPPORTUNITY`](21-pazarlama.md#sales_opportunity) | SALES_OPPORTUNITY_ID ile eşleşir |
| `CHANGE_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |

## ORDER_ADJUSTMENT

Siparişe eklenen vergi, kargo ve iskonto tutarları

**Birincil anahtar:** `ORDER_ADJUSTMENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_ADJUSTMENT_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `ORDER_ADJUSTMENT_TYPE_ID` | varchar | 20 | Sipariş düzeltmesi türü |
| `ORDER_ID` | varchar | 20 | Sipariş |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Sipariş satır numarası |
| `SHIP_GROUP_SEQ_ID` | varchar | 20 | Sevkiyat grubu numarası |
| `COMMENTS` | varchar | 255 | Yorum |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `AMOUNT` | numeric | 18,3 | Tutar |
| `RECURRING_AMOUNT` | numeric | 18,3 | Yinelenen tutar |
| `AMOUNT_ALREADY_INCLUDED` | numeric | 18,3 | Tutarda zaten bulunan kısım |
| `PRODUCT_PROMO_ID` | varchar | 20 | Kampanya |
| `PRODUCT_PROMO_RULE_ID` | varchar | 20 | Kampanya kuralı |
| `PRODUCT_PROMO_ACTION_SEQ_ID` | varchar | 20 | Kampanya sonucu sıra numarası |
| `PRODUCT_FEATURE_ID` | varchar | 20 | Ürün özelliği |
| `CORRESPONDING_PRODUCT_ID` | varchar | 20 | Karşılık gelen ürün |
| `TAX_AUTHORITY_RATE_SEQ_ID` | varchar | 20 | Vergi oranı numarası |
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
| `IS_MANUAL` | char | 1 | Elle mi eklendi? (`Y`, `N`) |
| `CREATED_DATE` | timestamptz |  | Oluşturma tarihi |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Oluşturan kullanıcı |
| `LAST_MODIFIED_DATE` | timestamptz |  | Son değişiklik tarihi |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Son değiştiren kullanıcı |
| `ORIGINAL_ADJUSTMENT_ID` | varchar | 20 | Asıl düzeltmenin numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_ADJUSTMENT_TYPE_ID` | [`ORDER_ADJUSTMENT_TYPE`](#order_adjustment_type) | ORDER_ADJUSTMENT_TYPE_ID ile eşleşir |
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | ORDER_ID ile eşleşir |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID birlikte eşleşir |
| `SHIP_GROUP_SEQ_ID` | [`ORDER_ITEM_SHIP_GROUP`](#order_item_ship_group) | ORDER_ID, SHIP_GROUP_SEQ_ID birlikte eşleşir |
| `SHIP_GROUP_SEQ_ID` | [`ORDER_ITEM_SHIP_GROUP_ASSOC`](#order_item_ship_group_assoc) | ORDER_ID, ORDER_ITEM_SEQ_ID, SHIP_GROUP_SEQ_ID birlikte eşleşir |
| `PRODUCT_PROMO_ID` | [`PRODUCT_PROMO`](06-fiyat.md#product_promo) | PRODUCT_PROMO_ID ile eşleşir |
| `PRODUCT_PROMO_RULE_ID` | [`PRODUCT_PROMO_RULE`](06-fiyat.md#product_promo_rule) | PRODUCT_PROMO_ID, PRODUCT_PROMO_RULE_ID birlikte eşleşir |
| `PRODUCT_PROMO_ACTION_SEQ_ID` | [`PRODUCT_PROMO_ACTION`](06-fiyat.md#product_promo_action) | PRODUCT_PROMO_ID, PRODUCT_PROMO_RULE_ID, PRODUCT_PROMO_ACTION_SEQ_ID birlikte eşleşir |
| `PRIMARY_GEO_ID` | [`GEO`](23-ortak.md#geo) | GEO_ID ile eşleşir |
| `SECONDARY_GEO_ID` | [`GEO`](23-ortak.md#geo) | GEO_ID ile eşleşir |
| `TAX_AUTH_PARTY_ID` | [`TAX_AUTHORITY`](14-fatura.md#tax_authority) | TAX_AUTH_GEO_ID, TAX_AUTH_PARTY_ID birlikte eşleşir |
| `OVERRIDE_GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | GL_ACCOUNT_ID ile eşleşir |
| `TAX_AUTHORITY_RATE_SEQ_ID` | [`TAX_AUTHORITY_RATE_PRODUCT`](14-fatura.md#tax_authority_rate_product) | TAX_AUTHORITY_RATE_SEQ_ID ile eşleşir |

## ORDER_ADJUSTMENT_TYPE_ATTR

Sipariş düzeltmesi türünün ek özellikleri

**Birincil anahtar:** `ORDER_ADJUSTMENT_TYPE_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_ADJUSTMENT_TYPE_ID` | varchar | 20 | Sipariş düzeltmesi türü |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_ADJUSTMENT_TYPE_ID` | [`ORDER_ADJUSTMENT_TYPE`](#order_adjustment_type) | ORDER_ADJUSTMENT_TYPE_ID ile eşleşir |

## ORDER_ADJUSTMENT_TYPE

Sipariş düzeltmesi türleri

**Birincil anahtar:** `ORDER_ADJUSTMENT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_ADJUSTMENT_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## ORDER_ADJUSTMENT_ATTRIBUTE

Sipariş düzeltmesi kaydının ek özellikleri

**Birincil anahtar:** `ORDER_ADJUSTMENT_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_ADJUSTMENT_ID` | varchar | 20 | Sipariş düzeltmesi |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |
| `ATTR_DESCRIPTION` | varchar | 255 | Özellik açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_ADJUSTMENT_ID` | [`ORDER_ADJUSTMENT`](#order_adjustment) | ORDER_ADJUSTMENT_ID ile eşleşir |

## ORDER_ADJUSTMENT_BILLING

Faturalanan sipariş düzeltmeleri

**Birincil anahtar:** `ORDER_ADJUSTMENT_ID + INVOICE_ID + INVOICE_ITEM_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_ADJUSTMENT_ID` | varchar | 20 | Sipariş düzeltmesi |
| `INVOICE_ID` | varchar | 20 | Fatura |
| `INVOICE_ITEM_SEQ_ID` | varchar | 20 | Fatura satır numarası |
| `AMOUNT` | numeric | 18,2 | Tutar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_ADJUSTMENT_ID` | [`ORDER_ADJUSTMENT`](#order_adjustment) | ORDER_ADJUSTMENT_ID ile eşleşir |
| `INVOICE_ID` | [`INVOICE`](14-fatura.md#invoice) | INVOICE_ID ile eşleşir |
| `INVOICE_ITEM_SEQ_ID` | [`INVOICE_ITEM`](14-fatura.md#invoice_item) | INVOICE_ID, INVOICE_ITEM_SEQ_ID birlikte eşleşir |

## ORDER_ROLE

Siparişteki müşteri, tedarikçi ve diğer kişiler

**Birincil anahtar:** `ORDER_ID + PARTY_ID + ROLE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Sipariş |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | ORDER_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |

## ORDER_STATUS

Siparişin durum geçmişi

**Birincil anahtar:** `ORDER_STATUS_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_STATUS_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `ORDER_ID` | varchar | 20 | Sipariş |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Sipariş satır numarası |
| `ORDER_PAYMENT_PREFERENCE_ID` | varchar | 20 | Sipariş ödeme seçimi |
| `STATUS_DATETIME` | timestamptz |  | Durum zamanı |
| `STATUS_USER_LOGIN` | varchar | 255 | Durumu değiştiren kullanıcı |
| `CHANGE_REASON` | varchar | 255 | Değişiklik nedeni |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | ORDER_ID ile eşleşir |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID birlikte eşleşir |
| `ORDER_PAYMENT_PREFERENCE_ID` | [`ORDER_PAYMENT_PREFERENCE`](#order_payment_preference) | ORDER_PAYMENT_PREFERENCE_ID ile eşleşir |
| `STATUS_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |

## ORDER_PAYMENT_PREFERENCE

Siparişin ödeme yöntemi

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `ORDER_PAYMENT_PREFERENCE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_PAYMENT_PREFERENCE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `ORDER_ID` | varchar | 20 | Sipariş |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Sipariş satır numarası |
| `SHIP_GROUP_SEQ_ID` | varchar | 20 | Sevkiyat grubu numarası |
| `PRODUCT_PRICE_PURPOSE_ID` | varchar | 20 | Fiyat amacı |
| `PAYMENT_METHOD_TYPE_ID` | varchar | 20 | Ödeme yöntemi türü |
| `PAYMENT_METHOD_ID` | varchar | 20 | Ödeme yöntemi |
| `FIN_ACCOUNT_ID` | varchar | 20 | Finans hesabı |
| `SECURITY_CODE` | varchar | 255 | Güvenlik kodu |
| `MAX_AMOUNT` | numeric | 18,2 | En çok tutar |
| `PROCESS_ATTEMPT` | numeric | 20,0 | İşlem denemesi |
| `BILLING_POSTAL_CODE` | varchar | 60 | Fatura posta kodu |
| `MANUAL_AUTH_CODE` | varchar | 60 | Elle girilen yetki kodu |
| `MANUAL_REF_NUM` | varchar | 60 | Elle girilen referans numarası |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `CREATED_DATE` | timestamptz |  | Oluşturma tarihi |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Oluşturan kullanıcı |
| `LAST_MODIFIED_DATE` | timestamptz |  | Son değişiklik tarihi |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | ORDER_ID ile eşleşir |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID birlikte eşleşir |
| `SHIP_GROUP_SEQ_ID` | [`ORDER_ITEM_SHIP_GROUP`](#order_item_ship_group) | ORDER_ID, SHIP_GROUP_SEQ_ID birlikte eşleşir |
| `PRODUCT_PRICE_PURPOSE_ID` | [`PRODUCT_PRICE_PURPOSE`](06-fiyat.md#product_price_purpose) | PRODUCT_PRICE_PURPOSE_ID ile eşleşir |
| `PAYMENT_METHOD_TYPE_ID` | [`PAYMENT_METHOD_TYPE`](15-odeme.md#payment_method_type) | PAYMENT_METHOD_TYPE_ID ile eşleşir |
| `PAYMENT_METHOD_ID` | [`PAYMENT_METHOD`](15-odeme.md#payment_method) | PAYMENT_METHOD_ID ile eşleşir |
| `FIN_ACCOUNT_ID` | [`FIN_ACCOUNT`](15-odeme.md#fin_account) | FIN_ACCOUNT_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |
| `PAYMENT_METHOD_ID` | [`CREDIT_CARD`](15-odeme.md#credit_card) | PAYMENT_METHOD_ID ile eşleşir |
| `PAYMENT_METHOD_ID` | [`EFT_ACCOUNT`](15-odeme.md#eft_account) | PAYMENT_METHOD_ID ile eşleşir |
| `PAYMENT_METHOD_ID` | [`GIFT_CARD`](15-odeme.md#gift_card) | PAYMENT_METHOD_ID ile eşleşir |

## ORDER_ITEM_SHIP_GROUP

Siparişin sevkiyat grupları (adres, taşıyıcı)

**Birincil anahtar:** `ORDER_ID + SHIP_GROUP_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Sipariş |
| `SHIP_GROUP_SEQ_ID` | varchar | 20 | Sevkiyat grubu numarası |
| `SHIPMENT_METHOD_TYPE_ID` | varchar | 20 | Sevkiyat yöntemi |
| `SUPPLIER_PARTY_ID` | varchar | 20 | Tedarikçi |
| `SUPPLIER_AGREEMENT_ID` | varchar | 20 | Tedarikçi sözleşmesi |
| `VENDOR_PARTY_ID` | varchar | 20 | Satıcı |
| `CARRIER_PARTY_ID` | varchar | 20 | Taşıyıcı |
| `CARRIER_ROLE_TYPE_ID` | varchar | 20 | Taşıyıcının rolü |
| `FACILITY_ID` | varchar | 20 | Tesis |
| `CONTACT_MECH_ID` | varchar | 20 | İletişim bilgisi |
| `TELECOM_CONTACT_MECH_ID` | varchar | 20 | Telefon |
| `TRACKING_NUMBER` | varchar | 60 | Kargo takip numarası |
| `SHIPPING_INSTRUCTIONS` | varchar | 255 | Sevkiyat talimatı |
| `MAY_SPLIT` | char | 1 | Bölünebilir mi? (`Y`, `N`) |
| `GIFT_MESSAGE` | varchar | 255 | Hediye mesajı |
| `IS_GIFT` | char | 1 | Hediye mi? (`Y`, `N`) |
| `SHIP_AFTER_DATE` | timestamptz |  | Bu tarihten sonra sevk et |
| `SHIP_BY_DATE` | timestamptz |  | Son sevk tarihi |
| `ESTIMATED_SHIP_DATE` | timestamptz |  | Tahmini sevk tarihi |
| `ESTIMATED_DELIVERY_DATE` | timestamptz |  | Tahmini teslim tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | ORDER_ID ile eşleşir |
| `SUPPLIER_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `SUPPLIER_AGREEMENT_ID` | [`AGREEMENT`](03-sozlesme.md#agreement) | AGREEMENT_ID ile eşleşir |
| `VENDOR_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `CARRIER_ROLE_TYPE_ID` | [`CARRIER_SHIPMENT_METHOD`](13-sevkiyat.md#carrier_shipment_method) | SHIPMENT_METHOD_TYPE_ID, CARRIER_PARTY_ID, CARRIER_ROLE_TYPE_ID birlikte eşleşir |
| `CARRIER_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `CARRIER_ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | CARRIER_PARTY_ID, CARRIER_ROLE_TYPE_ID birlikte eşleşir |
| `FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | FACILITY_ID ile eşleşir |
| `SHIPMENT_METHOD_TYPE_ID` | [`SHIPMENT_METHOD_TYPE`](13-sevkiyat.md#shipment_method_type) | SHIPMENT_METHOD_TYPE_ID ile eşleşir |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | CONTACT_MECH_ID ile eşleşir |
| `CONTACT_MECH_ID` | [`POSTAL_ADDRESS`](02-iletisim.md#postal_address) | CONTACT_MECH_ID ile eşleşir |
| `TELECOM_CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | CONTACT_MECH_ID ile eşleşir |
| `TELECOM_CONTACT_MECH_ID` | [`TELECOM_NUMBER`](02-iletisim.md#telecom_number) | CONTACT_MECH_ID ile eşleşir |

## ORDER_ITEM_SHIP_GROUP_ASSOC

Sevkiyat grubundaki satır ve miktarlar

**Birincil anahtar:** `ORDER_ID + ORDER_ITEM_SEQ_ID + SHIP_GROUP_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Sipariş |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Sipariş satır numarası |
| `SHIP_GROUP_SEQ_ID` | varchar | 20 | Sevkiyat grubu numarası |
| `QUANTITY` | numeric | 18,6 | Miktar |
| `CANCEL_QUANTITY` | numeric | 18,6 | İptal edilen miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | ORDER_ID ile eşleşir |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID birlikte eşleşir |
| `SHIP_GROUP_SEQ_ID` | [`ORDER_ITEM_SHIP_GROUP`](#order_item_ship_group) | ORDER_ID, SHIP_GROUP_SEQ_ID birlikte eşleşir |

## ORDER_ITEM_SHIP_GRP_INV_RES

Sipariş için ayrılan stok

**Birincil anahtar:** `ORDER_ID + SHIP_GROUP_SEQ_ID + ORDER_ITEM_SEQ_ID + INVENTORY_ITEM_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Sipariş |
| `SHIP_GROUP_SEQ_ID` | varchar | 20 | Sevkiyat grubu numarası |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Sipariş satır numarası |
| `INVENTORY_ITEM_ID` | varchar | 20 | Stok kaydı |
| `RESERVE_ORDER_ENUM_ID` | varchar | 20 | Stok ayırma sırası |
| `QUANTITY` | numeric | 18,6 | Miktar |
| `QUANTITY_NOT_AVAILABLE` | numeric | 18,6 | Karşılanamayan miktar |
| `RESERVED_DATETIME` | timestamptz |  | Ayırma zamanı |
| `CREATED_DATETIME` | timestamptz |  | Oluşturma zamanı |
| `PROMISED_DATETIME` | timestamptz |  | Söz verilen tarih |
| `CURRENT_PROMISED_DATE` | timestamptz |  | Güncel söz verilen tarih |
| `PRIORITY` | char | 1 | Öncelik |
| `SEQUENCE_ID` | numeric | 20,0 | Sıra numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | ORDER_ID ile eşleşir |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID birlikte eşleşir |
| `SHIP_GROUP_SEQ_ID` | [`ORDER_ITEM_SHIP_GROUP`](#order_item_ship_group) | ORDER_ID, SHIP_GROUP_SEQ_ID birlikte eşleşir |
| `SHIP_GROUP_SEQ_ID` | [`ORDER_ITEM_SHIP_GROUP_ASSOC`](#order_item_ship_group_assoc) | ORDER_ID, ORDER_ITEM_SEQ_ID, SHIP_GROUP_SEQ_ID birlikte eşleşir |
| `INVENTORY_ITEM_ID` | [`INVENTORY_ITEM`](08-stok.md#inventory_item) | INVENTORY_ITEM_ID ile eşleşir |

## ORDER_ITEM_BILLING

Sipariş satırı ile fatura satırı bağlantısı

**Birincil anahtar:** `ORDER_ID + ORDER_ITEM_SEQ_ID + INVOICE_ID + INVOICE_ITEM_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Sipariş |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Sipariş satır numarası |
| `INVOICE_ID` | varchar | 20 | Fatura |
| `INVOICE_ITEM_SEQ_ID` | varchar | 20 | Fatura satır numarası |
| `ITEM_ISSUANCE_ID` | varchar | 20 | Stok çıkışı |
| `SHIPMENT_RECEIPT_ID` | varchar | 20 | Mal kabul numarası |
| `QUANTITY` | numeric | 18,6 | Miktar |
| `AMOUNT` | numeric | 18,2 | Tutar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | ORDER_ID ile eşleşir |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID birlikte eşleşir |
| `INVOICE_ID` | [`INVOICE`](14-fatura.md#invoice) | INVOICE_ID ile eşleşir |
| `INVOICE_ITEM_SEQ_ID` | [`INVOICE_ITEM`](14-fatura.md#invoice_item) | INVOICE_ID, INVOICE_ITEM_SEQ_ID birlikte eşleşir |
| `SHIPMENT_RECEIPT_ID` | [`SHIPMENT_RECEIPT`](13-sevkiyat.md#shipment_receipt) | RECEIPT_ID ile eşleşir |
| `ITEM_ISSUANCE_ID` | [`ITEM_ISSUANCE`](13-sevkiyat.md#item_issuance) | ITEM_ISSUANCE_ID ile eşleşir |

## ORDER_SHIPMENT

Sipariş satırı ile sevkiyat satırı bağlantısı

**Birincil anahtar:** `ORDER_ID + ORDER_ITEM_SEQ_ID + SHIP_GROUP_SEQ_ID + SHIPMENT_ID + SHIPMENT_ITEM_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Sipariş |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Sipariş satır numarası |
| `SHIP_GROUP_SEQ_ID` | varchar | 20 | Sevkiyat grubu numarası |
| `SHIPMENT_ID` | varchar | 20 | Sevkiyat |
| `SHIPMENT_ITEM_SEQ_ID` | varchar | 20 | Sevkiyat satır numarası |
| `QUANTITY` | numeric | 18,6 | Miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | ORDER_ID ile eşleşir |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID birlikte eşleşir |
| `SHIPMENT_ID` | [`SHIPMENT`](13-sevkiyat.md#shipment) | SHIPMENT_ID ile eşleşir |
| `SHIPMENT_ITEM_SEQ_ID` | [`SHIPMENT_ITEM`](13-sevkiyat.md#shipment_item) | SHIPMENT_ID, SHIPMENT_ITEM_SEQ_ID birlikte eşleşir |
| `SHIP_GROUP_SEQ_ID` | [`ORDER_ITEM_SHIP_GROUP_ASSOC`](#order_item_ship_group_assoc) | ORDER_ID, ORDER_ITEM_SEQ_ID, SHIP_GROUP_SEQ_ID birlikte eşleşir |

## ORDER_ITEM_ASSOC

Birbirine bağlı sipariş satırları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `ORDER_ID + ORDER_ITEM_SEQ_ID + SHIP_GROUP_SEQ_ID + TO_ORDER_ID + TO_ORDER_ITEM_SEQ_ID + TO_SHIP_GROUP_SEQ_ID + ORDER_ITEM_ASSOC_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Sipariş |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Sipariş satır numarası |
| `SHIP_GROUP_SEQ_ID` | varchar | 20 | Sevkiyat grubu numarası |
| `TO_ORDER_ID` | varchar | 20 | Bağlanan sipariş |
| `TO_ORDER_ITEM_SEQ_ID` | varchar | 20 | Bağlanan sipariş satırı |
| `ORDER_ITEM_ASSOC_TYPE_ID` | varchar | 20 | Sipariş satırı ilişkisi türü |
| `QUANTITY` | numeric | 18,6 | Miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_ITEM_ASSOC_TYPE_ID` | [`ORDER_ITEM_ASSOC_TYPE`](#order_item_assoc_type) | ORDER_ITEM_ASSOC_TYPE_ID ile eşleşir |
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | ORDER_ID ile eşleşir |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID birlikte eşleşir |
| `SHIP_GROUP_SEQ_ID` | [`ORDER_ITEM_SHIP_GROUP_ASSOC`](#order_item_ship_group_assoc) | ORDER_ID, ORDER_ITEM_SEQ_ID, SHIP_GROUP_SEQ_ID birlikte eşleşir |
| `SHIP_GROUP_SEQ_ID` | [`ORDER_ITEM_SHIP_GROUP`](#order_item_ship_group) | ORDER_ID, SHIP_GROUP_SEQ_ID birlikte eşleşir |
| `TO_ORDER_ID` | [`ORDER_HEADER`](#order_header) | ORDER_ID ile eşleşir |
| `TO_ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | TO_ORDER_ID, TO_ORDER_ITEM_SEQ_ID birlikte eşleşir |

## ORDER_ITEM_CHANGE

Sipariş satırı değişiklikleri

**Birincil anahtar:** `ORDER_ITEM_CHANGE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_ITEM_CHANGE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `ORDER_ID` | varchar | 20 | Sipariş |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Sipariş satır numarası |
| `CHANGE_TYPE_ENUM_ID` | varchar | 20 | Değişiklik türü |
| `CHANGE_DATETIME` | timestamptz |  | Değişiklik zamanı |
| `CHANGE_USER_LOGIN` | varchar | 255 | Değiştiren kullanıcı |
| `QUANTITY` | numeric | 18,6 | Miktar |
| `CANCEL_QUANTITY` | numeric | 18,6 | İptal edilen miktar |
| `UNIT_PRICE` | numeric | 18,2 | Birim fiyat |
| `ITEM_DESCRIPTION` | varchar | 255 | Satır açıklaması |
| `REASON_ENUM_ID` | varchar | 20 | Neden |
| `CHANGE_COMMENTS` | varchar | 255 | Değişiklik açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | ORDER_ID ile eşleşir |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID birlikte eşleşir |
| `CHANGE_TYPE_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | ENUM_ID ile eşleşir |
| `REASON_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | ENUM_ID ile eşleşir |
| `CHANGE_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |

## ORDER_ITEM_CONTACT_MECH

Sipariş satırının iletişim bilgileri

**Birincil anahtar:** `ORDER_ID + ORDER_ITEM_SEQ_ID + CONTACT_MECH_PURPOSE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Sipariş |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Sipariş satır numarası |
| `CONTACT_MECH_PURPOSE_TYPE_ID` | varchar | 20 | İletişim amacı |
| `CONTACT_MECH_ID` | varchar | 20 | İletişim bilgisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | ORDER_ID ile eşleşir |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID birlikte eşleşir |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | CONTACT_MECH_ID ile eşleşir |
| `CONTACT_MECH_PURPOSE_TYPE_ID` | [`CONTACT_MECH_PURPOSE_TYPE`](02-iletisim.md#contact_mech_purpose_type) | CONTACT_MECH_PURPOSE_TYPE_ID ile eşleşir |

## ORDER_ITEM_GROUP

Sipariş satırı grupları

**Birincil anahtar:** `ORDER_ID + ORDER_ITEM_GROUP_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Sipariş |
| `ORDER_ITEM_GROUP_SEQ_ID` | varchar | 20 | Satır grubu numarası |
| `PARENT_GROUP_SEQ_ID` | varchar | 20 | Üst grup numarası |
| `GROUP_NAME` | varchar | 100 | Grup adı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | ORDER_ID ile eşleşir |

## ORDER_ITEM_GROUP_ORDER

Toplu alıma katılan sipariş satırları

**Birincil anahtar:** `ORDER_ID + ORDER_ITEM_SEQ_ID + GROUP_ORDER_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Sipariş |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Sipariş satır numarası |
| `GROUP_ORDER_ID` | varchar | 20 | Toplu alım kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID birlikte eşleşir |
| `GROUP_ORDER_ID` | [`PRODUCT_GROUP_ORDER`](04-urun.md#product_group_order) | GROUP_ORDER_ID ile eşleşir |

## ORDER_ITEM_PRICE_INFO

Satır fiyatının nasıl hesaplandığı

**Birincil anahtar:** `ORDER_ITEM_PRICE_INFO_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_ITEM_PRICE_INFO_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `ORDER_ID` | varchar | 20 | Sipariş |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Sipariş satır numarası |
| `PRODUCT_PRICE_RULE_ID` | varchar | 20 | Fiyat kuralı |
| `PRODUCT_PRICE_ACTION_SEQ_ID` | varchar | 20 | Fiyat sonucu sıra numarası |
| `MODIFY_AMOUNT` | numeric | 18,3 | Değişiklik tutarı |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `RATE_CODE` | varchar | 60 | Kural kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | ORDER_ID ile eşleşir |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID birlikte eşleşir |
| `PRODUCT_PRICE_RULE_ID` | [`PRODUCT_PRICE_RULE`](06-fiyat.md#product_price_rule) | PRODUCT_PRICE_RULE_ID ile eşleşir |
| `PRODUCT_PRICE_ACTION_SEQ_ID` | [`PRODUCT_PRICE_ACTION`](06-fiyat.md#product_price_action) | PRODUCT_PRICE_RULE_ID, PRODUCT_PRICE_ACTION_SEQ_ID birlikte eşleşir |

## ORDER_CONTACT_MECH

Siparişin adres ve iletişim bilgileri

**Birincil anahtar:** `ORDER_ID + CONTACT_MECH_PURPOSE_TYPE_ID + CONTACT_MECH_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Sipariş |
| `CONTACT_MECH_PURPOSE_TYPE_ID` | varchar | 20 | İletişim amacı |
| `CONTACT_MECH_ID` | varchar | 20 | İletişim bilgisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | ORDER_ID ile eşleşir |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | CONTACT_MECH_ID ile eşleşir |
| `CONTACT_MECH_PURPOSE_TYPE_ID` | [`CONTACT_MECH_PURPOSE_TYPE`](02-iletisim.md#contact_mech_purpose_type) | CONTACT_MECH_PURPOSE_TYPE_ID ile eşleşir |

## ORDER_DELIVERY_SCHEDULE

Tedarikçinin bildirdiği teslim planı

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `ORDER_ID + ORDER_ITEM_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Sipariş |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Sipariş satır numarası |
| `ESTIMATED_READY_DATE` | timestamptz |  | Tahmini hazır olma tarihi |
| `TOTAL_WEIGHT` | numeric | 18,6 | Toplam ağırlık |
| `TOTAL_WEIGHT_UOM_ID` | varchar | 20 | Toplam ağırlık birimi |
| `STATUS_ID` | varchar | 20 | Durum kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | ORDER_ID ile eşleşir |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID birlikte eşleşir |
| `TOTAL_WEIGHT_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |

## ORDER_HEADER_NOTE

Sipariş notları

**Birincil anahtar:** `ORDER_ID + NOTE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Sipariş |
| `NOTE_ID` | varchar | 20 | Not |
| `INTERNAL_NOTE` | char | 1 | İç not |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | ORDER_ID ile eşleşir |
| `NOTE_ID` | [`NOTE_DATA`](23-ortak.md#note_data) | NOTE_ID ile eşleşir |

## ORDER_HEADER_WORK_EFFORT

Siparişe bağlı işler

**Birincil anahtar:** `ORDER_ID + WORK_EFFORT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Sipariş |
| `WORK_EFFORT_ID` | varchar | 20 | İş |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | ORDER_ID ile eşleşir |
| `WORK_EFFORT_ID` | [`WORK_EFFORT`](19-is.md#work_effort) | WORK_EFFORT_ID ile eşleşir |

## ORDER_NOTIFICATION

Sipariş için gönderilen bildirimler

**Birincil anahtar:** `ORDER_NOTIFICATION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_NOTIFICATION_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `ORDER_ID` | varchar | 20 | Sipariş |
| `EMAIL_TYPE` | varchar | 20 | E-posta türü |
| `COMMENTS` | varchar | 255 | Yorum |
| `NOTIFICATION_DATE` | timestamptz |  | Bildirim tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | ORDER_ID ile eşleşir |
| `EMAIL_TYPE` | [`ENUMERATION`](23-ortak.md#enumeration) | ENUM_ID ile eşleşir |

## ORDER_PRODUCT_PROMO_CODE

Siparişte girilen kampanya kodları

**Birincil anahtar:** `ORDER_ID + PRODUCT_PROMO_CODE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Sipariş |
| `PRODUCT_PROMO_CODE_ID` | varchar | 20 | Kampanya kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | ORDER_ID ile eşleşir |
| `PRODUCT_PROMO_CODE_ID` | [`PRODUCT_PROMO_CODE`](06-fiyat.md#product_promo_code) | PRODUCT_PROMO_CODE_ID ile eşleşir |

## ORDER_SUMMARY_ENTRY

Günlük satış özeti

**Birincil anahtar:** `ENTRY_DATE + PRODUCT_ID + FACILITY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ENTRY_DATE` | date |  | Kayıt tarihi |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `FACILITY_ID` | varchar | 20 | Tesis |
| `TOTAL_QUANTITY` | numeric | 18,6 | Toplam miktar |
| `GROSS_SALES` | numeric | 18,2 | Brüt satış |
| `PRODUCT_COST` | numeric | 18,2 | Ürün maliyeti |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | FACILITY_ID ile eşleşir |

## ORDER_DENYLIST

Sipariş veremeyen adres ve telefonlar

**Birincil anahtar:** `DENYLIST_STRING + ORDER_DENYLIST_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DENYLIST_STRING` | varchar | 255 | Engellenen değer (adres, telefon, e-posta) |
| `ORDER_DENYLIST_TYPE_ID` | varchar | 20 | Engel türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_DENYLIST_TYPE_ID` | [`ORDER_DENYLIST_TYPE`](#order_denylist_type) | ORDER_DENYLIST_TYPE_ID ile eşleşir |

## ORDER_DENYLIST_TYPE

Engel listesi türleri

**Birincil anahtar:** `ORDER_DENYLIST_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_DENYLIST_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## COMMUNICATION_EVENT_ORDER

Siparişle ilgili görüşmeler

**Birincil anahtar:** `ORDER_ID + COMMUNICATION_EVENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Sipariş |
| `COMMUNICATION_EVENT_ID` | varchar | 20 | Görüşme |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | ORDER_ID ile eşleşir |
| `COMMUNICATION_EVENT_ID` | [`COMMUNICATION_EVENT`](02-iletisim.md#communication_event) | COMMUNICATION_EVENT_ID ile eşleşir |

## PRODUCT_ORDER_ITEM

Üretim siparişi ile satış siparişi bağlantısı

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `ORDER_ID + ORDER_ITEM_SEQ_ID + ENGAGEMENT_ID + ENGAGEMENT_ITEM_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Sipariş |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Sipariş satır numarası |
| `PRODUCT_ID` | varchar | 20 | Ürün |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | ORDER_ID ile eşleşir |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID birlikte eşleşir |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |

## WORK_ORDER_ITEM_FULFILLMENT

Sipariş satırını karşılayan üretim ve işler

**Birincil anahtar:** `WORK_EFFORT_ID + ORDER_ID + ORDER_ITEM_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WORK_EFFORT_ID` | varchar | 20 | İş |
| `ORDER_ID` | varchar | 20 | Sipariş |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Sipariş satır numarası |
| `SHIP_GROUP_SEQ_ID` | varchar | 20 | Sevkiyat grubu numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | ORDER_ID ile eşleşir |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID birlikte eşleşir |
| `WORK_EFFORT_ID` | [`WORK_EFFORT`](19-is.md#work_effort) | WORK_EFFORT_ID ile eşleşir |
| `SHIP_GROUP_SEQ_ID` | [`ORDER_ITEM_SHIP_GROUP_ASSOC`](#order_item_ship_group_assoc) | ORDER_ID, ORDER_ITEM_SEQ_ID, SHIP_GROUP_SEQ_ID birlikte eşleşir |

## CART_ABANDONED_LINE

Terk edilen sepetlerdeki ürünler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `VISIT_ID + CART_ABANDONED_LINE_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `VISIT_ID` | varchar | 20 | Ziyaret |
| `CART_ABANDONED_LINE_SEQ_ID` | varchar | 20 | Sepet satır numarası |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `PROD_CATALOG_ID` | varchar | 20 | Katalog |
| `QUANTITY` | numeric | 18,6 | Miktar |
| `RESERV_START` | timestamptz |  | Rezervasyon başlangıcı |
| `RESERV_LENGTH` | numeric | 18,6 | Rezervasyon süresi |
| `RESERV_PERSONS` | numeric | 18,6 | Rezervasyondaki kişi sayısı |
| `UNIT_PRICE` | numeric | 18,2 | Birim fiyat |
| `RESERV2ND_P_P_PERC` | numeric | 18,6 | İkinci kişi için fiyat yüzdesi |
| `RESERV_NTH_P_P_PERC` | numeric | 18,6 | Sonraki kişiler için fiyat yüzdesi |
| `CONFIG_ID` | varchar | 20 | Yapılandırma kodu |
| `TOTAL_WITH_ADJUSTMENTS` | numeric | 18,2 | Düzeltmeler dahil toplam |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `PROD_CATALOG_ID` | [`PROD_CATALOG`](05-kategori.md#prod_catalog) | PROD_CATALOG_ID ile eşleşir |

## SHOPPING_LIST

Alışveriş listeleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `SHOPPING_LIST_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SHOPPING_LIST_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `SHOPPING_LIST_TYPE_ID` | varchar | 20 | Alışveriş listesi türü |
| `PARENT_SHOPPING_LIST_ID` | varchar | 20 | Üst liste |
| `PRODUCT_STORE_ID` | varchar | 20 | Mağaza |
| `VISITOR_ID` | varchar | 20 | Ziyaretçi |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `LIST_NAME` | varchar | 100 | Liste adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `IS_PUBLIC` | char | 1 | Herkese açık mı? (`Y`, `N`) |
| `IS_ACTIVE` | char | 1 | Etkin mi? (`Y`, `N`) |
| `CURRENCY_UOM` | varchar | 20 | Para birimi |
| `SHIPMENT_METHOD_TYPE_ID` | varchar | 20 | Sevkiyat yöntemi |
| `CARRIER_PARTY_ID` | varchar | 20 | Taşıyıcı |
| `CARRIER_ROLE_TYPE_ID` | varchar | 20 | Taşıyıcının rolü |
| `CONTACT_MECH_ID` | varchar | 20 | İletişim bilgisi |
| `PAYMENT_METHOD_ID` | varchar | 20 | Ödeme yöntemi |
| `RECURRENCE_INFO_ID` | varchar | 20 | Tekrarlama bilgisi |
| `LAST_ORDERED_DATE` | timestamptz |  | Son sipariş tarihi |
| `PRODUCT_PROMO_CODE_ID` | varchar | 20 | Kampanya kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SHOPPING_LIST_TYPE_ID` | [`SHOPPING_LIST_TYPE`](#shopping_list_type) | SHOPPING_LIST_TYPE_ID ile eşleşir |
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](07-magaza.md#product_store) | PRODUCT_STORE_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `CARRIER_ROLE_TYPE_ID` | [`CARRIER_SHIPMENT_METHOD`](13-sevkiyat.md#carrier_shipment_method) | SHIPMENT_METHOD_TYPE_ID, CARRIER_PARTY_ID, CARRIER_ROLE_TYPE_ID birlikte eşleşir |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | CONTACT_MECH_ID ile eşleşir |
| `CONTACT_MECH_ID` | [`POSTAL_ADDRESS`](02-iletisim.md#postal_address) | CONTACT_MECH_ID ile eşleşir |
| `PAYMENT_METHOD_ID` | [`PAYMENT_METHOD`](15-odeme.md#payment_method) | PAYMENT_METHOD_ID ile eşleşir |
| `RECURRENCE_INFO_ID` | [`RECURRENCE_INFO`](24-sistem.md#recurrence_info) | RECURRENCE_INFO_ID ile eşleşir |
| `PRODUCT_PROMO_CODE_ID` | [`PRODUCT_PROMO_CODE`](06-fiyat.md#product_promo_code) | PRODUCT_PROMO_CODE_ID ile eşleşir |

## SHOPPING_LIST_TYPE

Alışveriş listesi türleri

**Birincil anahtar:** `SHOPPING_LIST_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SHOPPING_LIST_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## SHOPPING_LIST_ITEM

Alışveriş listesi satırları

**Birincil anahtar:** `SHOPPING_LIST_ID + SHOPPING_LIST_ITEM_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SHOPPING_LIST_ID` | varchar | 20 | Alışveriş listesi |
| `SHOPPING_LIST_ITEM_SEQ_ID` | varchar | 20 | Liste satır numarası |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `QUANTITY` | numeric | 18,6 | Miktar |
| `MODIFIED_PRICE` | numeric | 18,3 | Değiştirilen fiyat |
| `RESERV_START` | timestamptz |  | Rezervasyon başlangıcı |
| `RESERV_LENGTH` | numeric | 18,6 | Rezervasyon süresi |
| `RESERV_PERSONS` | numeric | 18,6 | Rezervasyondaki kişi sayısı |
| `QUANTITY_PURCHASED` | numeric | 18,6 | Satın alınan miktar |
| `CONFIG_ID` | varchar | 20 | Yapılandırma kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SHOPPING_LIST_ID` | [`SHOPPING_LIST`](#shopping_list) | SHOPPING_LIST_ID ile eşleşir |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |

## SHOPPING_LIST_ITEM_SURVEY

Liste satırına bağlı anket yanıtları

**Birincil anahtar:** `SHOPPING_LIST_ID + SHOPPING_LIST_ITEM_SEQ_ID + SURVEY_RESPONSE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SHOPPING_LIST_ID` | varchar | 20 | Alışveriş listesi |
| `SHOPPING_LIST_ITEM_SEQ_ID` | varchar | 20 | Liste satır numarası |
| `SURVEY_RESPONSE_ID` | varchar | 20 | Anket yanıtı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SHOPPING_LIST_ID` | [`SHOPPING_LIST`](#shopping_list) | SHOPPING_LIST_ID ile eşleşir |
| `SHOPPING_LIST_ITEM_SEQ_ID` | [`SHOPPING_LIST_ITEM`](#shopping_list_item) | SHOPPING_LIST_ID, SHOPPING_LIST_ITEM_SEQ_ID birlikte eşleşir |
| `SURVEY_RESPONSE_ID` | [`SURVEY_RESPONSE`](22-icerik.md#survey_response) | SURVEY_RESPONSE_ID ile eşleşir |

## SHOPPING_LIST_WORK_EFFORT

Alışveriş listesine bağlı işler

**Birincil anahtar:** `SHOPPING_LIST_ID + WORK_EFFORT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SHOPPING_LIST_ID` | varchar | 20 | Alışveriş listesi |
| `WORK_EFFORT_ID` | varchar | 20 | İş |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SHOPPING_LIST_ID` | [`SHOPPING_LIST`](#shopping_list) | SHOPPING_LIST_ID ile eşleşir |
| `WORK_EFFORT_ID` | [`WORK_EFFORT`](19-is.md#work_effort) | WORK_EFFORT_ID ile eşleşir |

## ALLOCATION_PLAN_HEADER

Stok dağıtım planları

**Birincil anahtar:** `PLAN_ID + PRODUCT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PLAN_ID` | varchar | 20 | Plan numarası |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `PLAN_TYPE_ID` | varchar | 20 | Tür kodu |
| `PLAN_NAME` | varchar | 100 | Plan adı |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Oluşturan kullanıcı |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PLAN_TYPE_ID` | [`ALLOCATION_PLAN_TYPE`](#allocation_plan_type) | PLAN_TYPE_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |
| `LAST_MODIFIED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |

## ALLOCATION_PLAN_ITEM

Stok dağıtım planı satırları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PLAN_ID + PLAN_ITEM_SEQ_ID + PRODUCT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PLAN_ID` | varchar | 20 | Plan numarası |
| `PLAN_ITEM_SEQ_ID` | varchar | 20 | Plan satır numarası |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `ORDER_ID` | varchar | 20 | Sipariş |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Sipariş satır numarası |
| `ALLOCATED_QUANTITY` | numeric | 18,6 | Ayrılan miktar |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Oluşturan kullanıcı |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_ID` | [`ALLOCATION_PLAN_HEADER`](#allocation_plan_header) | PLAN_ID, PRODUCT_ID birlikte eşleşir |
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | ORDER_ID ile eşleşir |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID birlikte eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |
| `LAST_MODIFIED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |

## ALLOCATION_PLAN_TYPE

Dağıtım planı türleri

**Birincil anahtar:** `PLAN_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PLAN_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |

## ORDER_ATTRIBUTE

Siparişin ek özellikleri

**Birincil anahtar:** `ORDER_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Sipariş |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |
| `ATTR_DESCRIPTION` | varchar | 255 | Özellik açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | ORDER_ID ile eşleşir |

## ORDER_CONTENT

Siparişe eklenen dosya ve içerikler

**Birincil anahtar:** `CONTENT_ID + ORDER_ID + ORDER_ITEM_SEQ_ID + ORDER_CONTENT_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTENT_ID` | varchar | 20 | İçerik |
| `ORDER_ID` | varchar | 20 | Sipariş |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Sipariş satır numarası |
| `ORDER_CONTENT_TYPE_ID` | varchar | 20 | Tür kodu |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | ORDER_ID ile eşleşir |
| `CONTENT_ID` | [`CONTENT`](22-icerik.md#content) | CONTENT_ID ile eşleşir |
| `ORDER_CONTENT_TYPE_ID` | [`ORDER_CONTENT_TYPE`](#order_content_type) | ORDER_CONTENT_TYPE_ID ile eşleşir |

## ORDER_CONTENT_TYPE

Sipariş içeriği türleri

**Birincil anahtar:** `ORDER_CONTENT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_CONTENT_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## ORDER_ITEM_ASSOC_TYPE

Sipariş satırı ilişkisi türleri

**Birincil anahtar:** `ORDER_ITEM_ASSOC_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_ITEM_ASSOC_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## ORDER_ITEM_ATTRIBUTE

Sipariş satırının ek özellikleri

**Birincil anahtar:** `ORDER_ID + ORDER_ITEM_SEQ_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Sipariş |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Sipariş satır numarası |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |
| `ATTR_DESCRIPTION` | varchar | 255 | Özellik açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID birlikte eşleşir |

## ORDER_ITEM_ROLE

Sipariş satırıyla ilgili kişiler ve rolleri

**Birincil anahtar:** `ORDER_ID + ORDER_ITEM_SEQ_ID + PARTY_ID + ROLE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Sipariş |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Sipariş satır numarası |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | ORDER_ID ile eşleşir |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID birlikte eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |

## ORDER_ITEM_TYPE

Sipariş satırı türleri

**Birincil anahtar:** `ORDER_ITEM_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_ITEM_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## ORDER_ITEM_TYPE_ATTR

Sipariş satırı türünün ek özellikleri

**Birincil anahtar:** `ORDER_ITEM_TYPE_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_ITEM_TYPE_ID` | varchar | 20 | Sipariş satırı türü |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_ITEM_TYPE_ID` | [`ORDER_ITEM_TYPE`](#order_item_type) | ORDER_ITEM_TYPE_ID ile eşleşir |

## ORDER_TERM

Sipariş koşulları

**Birincil anahtar:** `TERM_TYPE_ID + ORDER_ID + ORDER_ITEM_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TERM_TYPE_ID` | varchar | 20 | Koşul türü |
| `ORDER_ID` | varchar | 20 | Sipariş |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Sipariş satır numarası |
| `TERM_VALUE` | numeric | 18,2 | Koşulun değeri |
| `TERM_DAYS` | numeric | 20,0 | Koşuldaki gün sayısı |
| `TEXT_VALUE` | varchar | 255 | Metin değeri |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `UOM_ID` | varchar | 20 | Ölçü birimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | ORDER_ID ile eşleşir |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID birlikte eşleşir |
| `TERM_TYPE_ID` | [`TERM_TYPE`](03-sozlesme.md#term_type) | TERM_TYPE_ID ile eşleşir |

## ORDER_TERM_ATTRIBUTE

Sipariş koşullarının ek özellikleri

**Birincil anahtar:** `TERM_TYPE_ID + ORDER_ID + ORDER_ITEM_SEQ_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TERM_TYPE_ID` | varchar | 20 | Koşul türü |
| `ORDER_ID` | varchar | 20 | Sipariş |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Sipariş satır numarası |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |
| `ATTR_DESCRIPTION` | varchar | 255 | Özellik açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_ITEM_SEQ_ID` | [`ORDER_TERM`](#order_term) | TERM_TYPE_ID, ORDER_ID, ORDER_ITEM_SEQ_ID birlikte eşleşir |

## ORDER_TYPE

Sipariş türleri (satış, satınalma)

**Birincil anahtar:** `ORDER_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## ORDER_TYPE_ATTR

Sipariş türünün ek özellikleri

**Birincil anahtar:** `ORDER_TYPE_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_TYPE_ID` | varchar | 20 | Sipariş türü |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_TYPE_ID` | [`ORDER_TYPE`](#order_type) | ORDER_TYPE_ID ile eşleşir |

## SHOPPING_LIST_ITEM_ATTRIBUTE

Alışveriş listesi satırının ek özellikleri

**Birincil anahtar:** `SHOPPING_LIST_ID + SHOPPING_LIST_ITEM_SEQ_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SHOPPING_LIST_ID` | varchar | 20 | Alışveriş listesi |
| `SHOPPING_LIST_ITEM_SEQ_ID` | varchar | 20 | Liste satır numarası |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SHOPPING_LIST_ITEM_SEQ_ID` | [`SHOPPING_LIST_ITEM`](#shopping_list_item) | SHOPPING_LIST_ID, SHOPPING_LIST_ITEM_SEQ_ID birlikte eşleşir |
