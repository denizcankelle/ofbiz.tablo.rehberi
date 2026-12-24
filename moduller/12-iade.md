# İadeler Modülü

[← Ana sayfa](../README.md) · 15 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`RETURN_HEADER`](#return_header) | İade başlıkları | 15 |
| [`RETURN_HEADER_TYPE`](#return_header_type) | İade türleri | 3 |
| [`RETURN_ITEM`](#return_item) | İade satırları | 15 |
| [`RETURN_ADJUSTMENT`](#return_adjustment) | İadedeki vergi, kargo ve iskonto | 31 |
| [`RETURN_ADJUSTMENT_TYPE`](#return_adjustment_type) | İade düzeltmesi türleri | 4 |
| [`RETURN_ITEM_RESPONSE`](#return_item_response) | İade karşılığı yapılan ödeme veya değişim | 8 |
| [`RETURN_ITEM_TYPE_MAP`](#return_item_type_map) | Satır türüne göre iade türü eşleştirmesi | 2 |
| [`RETURN_REASON`](#return_reason) | İade nedenleri | 3 |
| [`RETURN_ITEM_BILLING`](#return_item_billing) | İade satırı ile fatura satırı bağlantısı | 7 |
| [`RETURN_ITEM_SHIPMENT`](#return_item_shipment) | İade satırı ile sevkiyat satırı bağlantısı | 5 |
| [`RETURN_CONTACT_MECH`](#return_contact_mech) | İadenin iletişim bilgileri | 3 |
| [`COMMUNICATION_EVENT_RETURN`](#communication_event_return) | İadeyle ilgili görüşmeler | 2 |
| [`RETURN_ITEM_TYPE`](#return_item_type) | İade satırı türleri | 3 |
| [`RETURN_STATUS`](#return_status) | İadenin durum geçmişi | 6 |
| [`RETURN_TYPE`](#return_type) | İade türleri (geri ödeme, değişim, kredi) | 5 |

## RETURN_HEADER

İade başlıkları

**Birincil anahtar:** `RETURN_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RETURN_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `RETURN_HEADER_TYPE_ID` | varchar | 20 | İade türü |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `CREATED_BY` | varchar | 255 | Oluşturan |
| `FROM_PARTY_ID` | varchar | 20 | Gönderen veya talep eden taraf |
| `TO_PARTY_ID` | varchar | 20 | Alan taraf |
| `PAYMENT_METHOD_ID` | varchar | 20 | Ödeme yöntemi |
| `FIN_ACCOUNT_ID` | varchar | 20 | Finans hesabı |
| `BILLING_ACCOUNT_ID` | varchar | 20 | Açık hesap |
| `ENTRY_DATE` | timestamptz |  | Kayıt tarihi |
| `ORIGIN_CONTACT_MECH_ID` | varchar | 20 | Çıkış adresi |
| `DESTINATION_FACILITY_ID` | varchar | 20 | Varış tesisi |
| `NEEDS_INVENTORY_RECEIVE` | char | 1 | Stoğa giriş gerekiyor mu? (`Y`, `N`) |
| `CURRENCY_UOM_ID` | varchar | 20 | Para birimi |
| `SUPPLIER_RMA_ID` | varchar | 20 | Tedarikçinin iade numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `RETURN_HEADER_TYPE_ID` | [`RETURN_HEADER_TYPE`](#return_header_type) | RETURN_HEADER_TYPE_ID ile eşleşir |
| `FROM_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `TO_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `BILLING_ACCOUNT_ID` | [`BILLING_ACCOUNT`](15-odeme.md#billing_account) | BILLING_ACCOUNT_ID ile eşleşir |
| `FIN_ACCOUNT_ID` | [`FIN_ACCOUNT`](15-odeme.md#fin_account) | FIN_ACCOUNT_ID ile eşleşir |
| `PAYMENT_METHOD_ID` | [`PAYMENT_METHOD`](15-odeme.md#payment_method) | PAYMENT_METHOD_ID ile eşleşir |
| `DESTINATION_FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | FACILITY_ID ile eşleşir |
| `ORIGIN_CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | CONTACT_MECH_ID ile eşleşir |
| `ORIGIN_CONTACT_MECH_ID` | [`POSTAL_ADDRESS`](02-iletisim.md#postal_address) | CONTACT_MECH_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `CREATED_BY` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |

## RETURN_HEADER_TYPE

İade türleri

**Birincil anahtar:** `RETURN_HEADER_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RETURN_HEADER_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## RETURN_ITEM

İade satırları

**Birincil anahtar:** `RETURN_ID + RETURN_ITEM_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RETURN_ID` | varchar | 20 | İade |
| `RETURN_ITEM_SEQ_ID` | varchar | 20 | İade satır numarası |
| `RETURN_REASON_ID` | varchar | 20 | İade nedeni |
| `RETURN_TYPE_ID` | varchar | 20 | İade türü |
| `RETURN_ITEM_TYPE_ID` | varchar | 20 | İade satırı türü |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `ORDER_ID` | varchar | 20 | Sipariş |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Sipariş satır numarası |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `EXPECTED_ITEM_STATUS` | varchar | 20 | Beklenen stok durumu |
| `RETURN_QUANTITY` | numeric | 18,6 | İade miktarı |
| `RECEIVED_QUANTITY` | numeric | 18,6 | Teslim alınan miktar |
| `RETURN_PRICE` | numeric | 18,2 | İade fiyatı |
| `RETURN_ITEM_RESPONSE_ID` | varchar | 20 | İade karşılığı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `RETURN_ID` | [`RETURN_HEADER`](#return_header) | RETURN_ID ile eşleşir |
| `RETURN_REASON_ID` | [`RETURN_REASON`](#return_reason) | RETURN_REASON_ID ile eşleşir |
| `RETURN_TYPE_ID` | [`RETURN_TYPE`](#return_type) | RETURN_TYPE_ID ile eşleşir |
| `RETURN_ITEM_TYPE_ID` | [`RETURN_ITEM_TYPE`](#return_item_type) | RETURN_ITEM_TYPE_ID ile eşleşir |
| `RETURN_ITEM_RESPONSE_ID` | [`RETURN_ITEM_RESPONSE`](#return_item_response) | RETURN_ITEM_RESPONSE_ID ile eşleşir |
| `ORDER_ID` | [`ORDER_HEADER`](10-siparis.md#order_header) | ORDER_ID ile eşleşir |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](10-siparis.md#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID birlikte eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `EXPECTED_ITEM_STATUS` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |

## RETURN_ADJUSTMENT

İadedeki vergi, kargo ve iskonto

**Birincil anahtar:** `RETURN_ADJUSTMENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RETURN_ADJUSTMENT_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `RETURN_ADJUSTMENT_TYPE_ID` | varchar | 20 | İade düzeltmesi türü |
| `RETURN_ID` | varchar | 20 | İade |
| `RETURN_ITEM_SEQ_ID` | varchar | 20 | İade satır numarası |
| `SHIP_GROUP_SEQ_ID` | varchar | 20 | Sevkiyat grubu numarası |
| `COMMENTS` | varchar | 255 | Yorum |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `RETURN_TYPE_ID` | varchar | 20 | İade türü |
| `ORDER_ADJUSTMENT_ID` | varchar | 20 | Sipariş düzeltmesi |
| `AMOUNT` | numeric | 18,3 | Tutar |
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
| `CREATED_DATE` | timestamptz |  | Oluşturma tarihi |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Oluşturan kullanıcı |
| `LAST_MODIFIED_DATE` | timestamptz |  | Son değişiklik tarihi |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `RETURN_ADJUSTMENT_TYPE_ID` | [`RETURN_ADJUSTMENT_TYPE`](#return_adjustment_type) | RETURN_ADJUSTMENT_TYPE_ID ile eşleşir |
| `RETURN_ID` | [`RETURN_HEADER`](#return_header) | RETURN_ID ile eşleşir |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |
| `RETURN_ITEM_SEQ_ID` | [`RETURN_ITEM`](#return_item) | RETURN_ID, RETURN_ITEM_SEQ_ID birlikte eşleşir |
| `PRODUCT_PROMO_ID` | [`PRODUCT_PROMO`](06-fiyat.md#product_promo) | PRODUCT_PROMO_ID ile eşleşir |
| `PRODUCT_PROMO_RULE_ID` | [`PRODUCT_PROMO_RULE`](06-fiyat.md#product_promo_rule) | PRODUCT_PROMO_ID, PRODUCT_PROMO_RULE_ID birlikte eşleşir |
| `PRODUCT_PROMO_ACTION_SEQ_ID` | [`PRODUCT_PROMO_ACTION`](06-fiyat.md#product_promo_action) | PRODUCT_PROMO_ID, PRODUCT_PROMO_RULE_ID, PRODUCT_PROMO_ACTION_SEQ_ID birlikte eşleşir |
| `PRIMARY_GEO_ID` | [`GEO`](23-ortak.md#geo) | GEO_ID ile eşleşir |
| `SECONDARY_GEO_ID` | [`GEO`](23-ortak.md#geo) | GEO_ID ile eşleşir |
| `TAX_AUTH_PARTY_ID` | [`TAX_AUTHORITY`](14-fatura.md#tax_authority) | TAX_AUTH_GEO_ID, TAX_AUTH_PARTY_ID birlikte eşleşir |
| `OVERRIDE_GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | GL_ACCOUNT_ID ile eşleşir |
| `RETURN_TYPE_ID` | [`RETURN_TYPE`](#return_type) | RETURN_TYPE_ID ile eşleşir |
| `ORDER_ADJUSTMENT_ID` | [`ORDER_ADJUSTMENT`](10-siparis.md#order_adjustment) | ORDER_ADJUSTMENT_ID ile eşleşir |
| `TAX_AUTHORITY_RATE_SEQ_ID` | [`TAX_AUTHORITY_RATE_PRODUCT`](14-fatura.md#tax_authority_rate_product) | TAX_AUTHORITY_RATE_SEQ_ID ile eşleşir |

## RETURN_ADJUSTMENT_TYPE

İade düzeltmesi türleri

**Birincil anahtar:** `RETURN_ADJUSTMENT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RETURN_ADJUSTMENT_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## RETURN_ITEM_RESPONSE

İade karşılığı yapılan ödeme veya değişim

**Birincil anahtar:** `RETURN_ITEM_RESPONSE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RETURN_ITEM_RESPONSE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `ORDER_PAYMENT_PREFERENCE_ID` | varchar | 20 | Sipariş ödeme seçimi |
| `REPLACEMENT_ORDER_ID` | varchar | 20 | Yerine verilen sipariş |
| `PAYMENT_ID` | varchar | 20 | Ödeme |
| `BILLING_ACCOUNT_ID` | varchar | 20 | Açık hesap |
| `FIN_ACCOUNT_TRANS_ID` | varchar | 20 | Finans hesabı hareketi |
| `RESPONSE_AMOUNT` | numeric | 18,2 | Geri ödenen tutar |
| `RESPONSE_DATE` | timestamptz |  | Yanıt tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORDER_PAYMENT_PREFERENCE_ID` | [`ORDER_PAYMENT_PREFERENCE`](10-siparis.md#order_payment_preference) | ORDER_PAYMENT_PREFERENCE_ID ile eşleşir |
| `REPLACEMENT_ORDER_ID` | [`ORDER_HEADER`](10-siparis.md#order_header) | ORDER_ID ile eşleşir |
| `PAYMENT_ID` | [`PAYMENT`](15-odeme.md#payment) | PAYMENT_ID ile eşleşir |
| `BILLING_ACCOUNT_ID` | [`BILLING_ACCOUNT`](15-odeme.md#billing_account) | BILLING_ACCOUNT_ID ile eşleşir |
| `FIN_ACCOUNT_TRANS_ID` | [`FIN_ACCOUNT_TRANS`](15-odeme.md#fin_account_trans) | FIN_ACCOUNT_TRANS_ID ile eşleşir |

## RETURN_ITEM_TYPE_MAP

Satır türüne göre iade türü eşleştirmesi

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `RETURN_ITEM_MAP_KEY + RETURN_HEADER_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RETURN_HEADER_TYPE_ID` | varchar | 20 | İade türü |
| `RETURN_ITEM_TYPE_ID` | varchar | 20 | İade satırı türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `RETURN_ITEM_TYPE_ID` | [`RETURN_ITEM_TYPE`](#return_item_type) | RETURN_ITEM_TYPE_ID ile eşleşir |
| `RETURN_HEADER_TYPE_ID` | [`RETURN_HEADER_TYPE`](#return_header_type) | RETURN_HEADER_TYPE_ID ile eşleşir |
| `RETURN_ITEM_TYPE_ID` | [`RETURN_ADJUSTMENT_TYPE`](#return_adjustment_type) | RETURN_ADJUSTMENT_TYPE_ID ile eşleşir |

## RETURN_REASON

İade nedenleri

**Birincil anahtar:** `RETURN_REASON_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RETURN_REASON_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `SEQUENCE_ID` | varchar | 20 | Sıra numarası |

## RETURN_ITEM_BILLING

İade satırı ile fatura satırı bağlantısı

**Birincil anahtar:** `RETURN_ID + RETURN_ITEM_SEQ_ID + INVOICE_ID + INVOICE_ITEM_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RETURN_ID` | varchar | 20 | İade |
| `RETURN_ITEM_SEQ_ID` | varchar | 20 | İade satır numarası |
| `INVOICE_ID` | varchar | 20 | Fatura |
| `INVOICE_ITEM_SEQ_ID` | varchar | 20 | Fatura satır numarası |
| `SHIPMENT_RECEIPT_ID` | varchar | 20 | Mal kabul numarası |
| `QUANTITY` | numeric | 18,6 | Miktar |
| `AMOUNT` | numeric | 18,2 | Tutar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `RETURN_ID` | [`RETURN_HEADER`](#return_header) | RETURN_ID ile eşleşir |
| `RETURN_ITEM_SEQ_ID` | [`RETURN_ITEM`](#return_item) | RETURN_ID, RETURN_ITEM_SEQ_ID birlikte eşleşir |
| `INVOICE_ID` | [`INVOICE`](14-fatura.md#invoice) | INVOICE_ID ile eşleşir |
| `INVOICE_ITEM_SEQ_ID` | [`INVOICE_ITEM`](14-fatura.md#invoice_item) | INVOICE_ID, INVOICE_ITEM_SEQ_ID birlikte eşleşir |
| `SHIPMENT_RECEIPT_ID` | [`SHIPMENT_RECEIPT`](13-sevkiyat.md#shipment_receipt) | RECEIPT_ID ile eşleşir |

## RETURN_ITEM_SHIPMENT

İade satırı ile sevkiyat satırı bağlantısı

**Birincil anahtar:** `RETURN_ID + RETURN_ITEM_SEQ_ID + SHIPMENT_ID + SHIPMENT_ITEM_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RETURN_ID` | varchar | 20 | İade |
| `RETURN_ITEM_SEQ_ID` | varchar | 20 | İade satır numarası |
| `SHIPMENT_ID` | varchar | 20 | Sevkiyat |
| `SHIPMENT_ITEM_SEQ_ID` | varchar | 20 | Sevkiyat satır numarası |
| `QUANTITY` | numeric | 18,6 | Miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `RETURN_ID` | [`RETURN_HEADER`](#return_header) | RETURN_ID ile eşleşir |
| `RETURN_ITEM_SEQ_ID` | [`RETURN_ITEM`](#return_item) | RETURN_ID, RETURN_ITEM_SEQ_ID birlikte eşleşir |
| `SHIPMENT_ID` | [`SHIPMENT`](13-sevkiyat.md#shipment) | SHIPMENT_ID ile eşleşir |
| `SHIPMENT_ITEM_SEQ_ID` | [`SHIPMENT_ITEM`](13-sevkiyat.md#shipment_item) | SHIPMENT_ID, SHIPMENT_ITEM_SEQ_ID birlikte eşleşir |

## RETURN_CONTACT_MECH

İadenin iletişim bilgileri

**Birincil anahtar:** `RETURN_ID + CONTACT_MECH_PURPOSE_TYPE_ID + CONTACT_MECH_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RETURN_ID` | varchar | 20 | İade |
| `CONTACT_MECH_PURPOSE_TYPE_ID` | varchar | 20 | İletişim amacı |
| `CONTACT_MECH_ID` | varchar | 20 | İletişim bilgisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `RETURN_ID` | [`RETURN_HEADER`](#return_header) | RETURN_ID ile eşleşir |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | CONTACT_MECH_ID ile eşleşir |
| `CONTACT_MECH_PURPOSE_TYPE_ID` | [`CONTACT_MECH_PURPOSE_TYPE`](02-iletisim.md#contact_mech_purpose_type) | CONTACT_MECH_PURPOSE_TYPE_ID ile eşleşir |

## COMMUNICATION_EVENT_RETURN

İadeyle ilgili görüşmeler

**Birincil anahtar:** `RETURN_ID + COMMUNICATION_EVENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RETURN_ID` | varchar | 20 | İade |
| `COMMUNICATION_EVENT_ID` | varchar | 20 | Görüşme |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `RETURN_ID` | [`RETURN_HEADER`](#return_header) | RETURN_ID ile eşleşir |
| `COMMUNICATION_EVENT_ID` | [`COMMUNICATION_EVENT`](02-iletisim.md#communication_event) | COMMUNICATION_EVENT_ID ile eşleşir |

## RETURN_ITEM_TYPE

İade satırı türleri

**Birincil anahtar:** `RETURN_ITEM_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RETURN_ITEM_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## RETURN_STATUS

İadenin durum geçmişi

**Birincil anahtar:** `RETURN_STATUS_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RETURN_STATUS_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `RETURN_ID` | varchar | 20 | İade |
| `RETURN_ITEM_SEQ_ID` | varchar | 20 | İade satır numarası |
| `CHANGE_BY_USER_LOGIN_ID` | varchar | 255 | Değiştiren kullanıcı |
| `STATUS_DATETIME` | timestamptz |  | Durum zamanı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `RETURN_ID` | [`RETURN_HEADER`](#return_header) | RETURN_ID ile eşleşir |
| `RETURN_ITEM_SEQ_ID` | [`RETURN_ITEM`](#return_item) | RETURN_ID, RETURN_ITEM_SEQ_ID birlikte eşleşir |
| `CHANGE_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |

## RETURN_TYPE

İade türleri (geri ödeme, değişim, kredi)

**Birincil anahtar:** `RETURN_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RETURN_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `SEQUENCE_ID` | varchar | 20 | Sıra numarası |
