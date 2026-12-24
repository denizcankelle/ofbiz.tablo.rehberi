# Fiyat ve Kampanya Modülü

[← Ana sayfa](../README.md) · 25 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`PRODUCT_PRICE`](#product_price) | Ürün fiyatları | 21 |
| [`PRODUCT_PRICE_PURPOSE`](#product_price_purpose) | Fiyatın kullanım amaçları | 2 |
| [`PRODUCT_PRICE_RULE`](#product_price_rule) | Fiyat kuralları | 6 |
| [`PRODUCT_PRICE_COND`](#product_price_cond) | Fiyat kuralının koşulları | 5 |
| [`PRODUCT_PRICE_ACTION`](#product_price_action) | Fiyat kuralının sonucu | 5 |
| [`PRODUCT_PRICE_CHANGE`](#product_price_change) | Fiyat değişikliği geçmişi | 12 |
| [`PRODUCT_PRICE_AUTO_NOTICE`](#product_price_auto_notice) | Kendiliğinden fiyat değişikliği bildirimleri | 5 |
| [`PRODUCT_FEATURE_PRICE`](#product_feature_price) | Ürün özelliklerinin fiyat farkı | 10 |
| [`PRODUCT_PAYMENT_METHOD_TYPE`](#product_payment_method_type) | Fiyat amacına göre ürünün ödeme yöntemleri | 6 |
| [`QUANTITY_BREAK`](#quantity_break) | Miktar kademeleri | 4 |
| [`QUANTITY_BREAK_TYPE`](#quantity_break_type) | Miktar kademesi türleri | 2 |
| [`SALE_TYPE`](#sale_type) | Satış türleri | 2 |
| [`PRODUCT_PROMO`](#product_promo) | Kampanyalar | 14 |
| [`PRODUCT_PROMO_CONTENT`](#product_promo_content) | Kampanya kaydına bağlı içerikler (belge, görsel, metin) | 4 |
| [`PRODUCT_PROMO_RULE`](#product_promo_rule) | Kampanya kuralları | 3 |
| [`PRODUCT_PROMO_COND`](#product_promo_cond) | Kampanya kuralının koşulları | 8 |
| [`PRODUCT_PROMO_ACTION`](#product_promo_action) | Kampanya kuralının sonucu (iskonto, hediye) | 11 |
| [`PRODUCT_PROMO_CATEGORY`](#product_promo_category) | Kampanyadaki kategoriler | 7 |
| [`PRODUCT_PROMO_PRODUCT`](#product_promo_product) | Kampanyadaki ürünler | 6 |
| [`PRODUCT_PROMO_CODE`](#product_promo_code) | Kampanya (kupon) kodları | 11 |
| [`PROD_PROMO_CODE_CONTACT_MECH`](#prod_promo_code_contact_mech) | Kampanya kodunu kullanabilen iletişim bilgileri | 2 |
| [`PRODUCT_PROMO_CODE_PARTY`](#product_promo_code_party) | Kampanya kodunu kullanabilen kişiler | 2 |
| [`PRODUCT_PROMO_USE`](#product_promo_use) | Siparişlerde kullanılan kampanyalar | 6 |
| [`PRODUCT_PRICE_ACTION_TYPE`](#product_price_action_type) | Fiyat kuralı sonucu türleri | 2 |
| [`PRODUCT_PRICE_TYPE`](#product_price_type) | Fiyat türleri (liste, varsayılan, promosyon) | 2 |

## PRODUCT_PRICE

Ürün fiyatları

**Birincil anahtar:** `PRODUCT_ID + PRODUCT_PRICE_TYPE_ID + PRODUCT_PRICE_PURPOSE_ID + CURRENCY_UOM_ID + PRODUCT_STORE_GROUP_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `PRODUCT_PRICE_TYPE_ID` | varchar | 20 | Fiyat türü |
| `PRODUCT_PRICE_PURPOSE_ID` | varchar | 20 | Fiyat amacı |
| `CURRENCY_UOM_ID` | varchar | 20 | Para birimi |
| `PRODUCT_STORE_GROUP_ID` | varchar | 20 | Mağaza grubu |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `PRICE` | numeric | 18,3 | Fiyat |
| `TERM_UOM_ID` | varchar | 20 | Koşulun birimi |
| `CUSTOM_PRICE_CALC_SERVICE` | varchar | 20 | Fiyatı hesaplayan servis |
| `PRICE_WITHOUT_TAX` | numeric | 18,3 | Vergisiz fiyat |
| `PRICE_WITH_TAX` | numeric | 18,3 | Vergili fiyat |
| `TAX_AMOUNT` | numeric | 18,3 | Vergi tutarı |
| `TAX_PERCENTAGE` | numeric | 18,6 | Vergi yüzdesi |
| `TAX_AUTH_PARTY_ID` | varchar | 20 | Vergi dairesinin kodu |
| `TAX_AUTH_GEO_ID` | varchar | 20 | Vergi bölgesi |
| `TAX_IN_PRICE` | char | 1 | Fiyata vergi dahil mi? (`Y`, `N`) |
| `CREATED_DATE` | timestamptz |  | Oluşturma tarihi |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Oluşturan kullanıcı |
| `LAST_MODIFIED_DATE` | timestamptz |  | Son değişiklik tarihi |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `PRODUCT_PRICE_TYPE_ID` | [`PRODUCT_PRICE_TYPE`](#product_price_type) | PRODUCT_PRICE_TYPE_ID ile eşleşir |
| `PRODUCT_PRICE_PURPOSE_ID` | [`PRODUCT_PRICE_PURPOSE`](#product_price_purpose) | PRODUCT_PRICE_PURPOSE_ID ile eşleşir |
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `TERM_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `PRODUCT_STORE_GROUP_ID` | [`PRODUCT_STORE_GROUP`](07-magaza.md#product_store_group) | PRODUCT_STORE_GROUP_ID ile eşleşir |
| `CUSTOM_PRICE_CALC_SERVICE` | [`CUSTOM_METHOD`](23-ortak.md#custom_method) | CUSTOM_METHOD_ID ile eşleşir |
| `TAX_AUTH_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `TAX_AUTH_GEO_ID` | [`GEO`](23-ortak.md#geo) | GEO_ID ile eşleşir |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |
| `LAST_MODIFIED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |

## PRODUCT_PRICE_PURPOSE

Fiyatın kullanım amaçları

**Birincil anahtar:** `PRODUCT_PRICE_PURPOSE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_PRICE_PURPOSE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## PRODUCT_PRICE_RULE

Fiyat kuralları

**Birincil anahtar:** `PRODUCT_PRICE_RULE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_PRICE_RULE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `RULE_NAME` | varchar | 100 | Kural adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `IS_SALE` | char | 1 | İndirimli satış mı? (`Y`, `N`) |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

## PRODUCT_PRICE_COND

Fiyat kuralının koşulları

**Birincil anahtar:** `PRODUCT_PRICE_RULE_ID + PRODUCT_PRICE_COND_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_PRICE_RULE_ID` | varchar | 20 | Fiyat kuralı |
| `PRODUCT_PRICE_COND_SEQ_ID` | varchar | 20 | Fiyat koşulu sıra numarası |
| `INPUT_PARAM_ENUM_ID` | varchar | 20 | Koşulda bakılan değer |
| `OPERATOR_ENUM_ID` | varchar | 20 | Karşılaştırma işleci |
| `COND_VALUE` | varchar | 255 | Koşul değeri |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_PRICE_RULE_ID` | [`PRODUCT_PRICE_RULE`](#product_price_rule) | PRODUCT_PRICE_RULE_ID ile eşleşir |
| `INPUT_PARAM_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | ENUM_ID ile eşleşir |
| `OPERATOR_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | ENUM_ID ile eşleşir |

## PRODUCT_PRICE_ACTION

Fiyat kuralının sonucu

**Birincil anahtar:** `PRODUCT_PRICE_RULE_ID + PRODUCT_PRICE_ACTION_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_PRICE_RULE_ID` | varchar | 20 | Fiyat kuralı |
| `PRODUCT_PRICE_ACTION_SEQ_ID` | varchar | 20 | Fiyat sonucu sıra numarası |
| `PRODUCT_PRICE_ACTION_TYPE_ID` | varchar | 20 | Tür kodu |
| `AMOUNT` | numeric | 18,6 | Tutar |
| `RATE_CODE` | varchar | 60 | Kural kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_PRICE_ACTION_TYPE_ID` | [`PRODUCT_PRICE_ACTION_TYPE`](#product_price_action_type) | PRODUCT_PRICE_ACTION_TYPE_ID ile eşleşir |
| `PRODUCT_PRICE_RULE_ID` | [`PRODUCT_PRICE_RULE`](#product_price_rule) | PRODUCT_PRICE_RULE_ID ile eşleşir |

## PRODUCT_PRICE_CHANGE

Fiyat değişikliği geçmişi

**Birincil anahtar:** `PRODUCT_PRICE_CHANGE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_PRICE_CHANGE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `PRODUCT_PRICE_TYPE_ID` | varchar | 20 | Fiyat türü |
| `PRODUCT_PRICE_PURPOSE_ID` | varchar | 20 | Fiyat amacı |
| `CURRENCY_UOM_ID` | varchar | 20 | Para birimi |
| `PRODUCT_STORE_GROUP_ID` | varchar | 20 | Mağaza grubu |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `PRICE` | numeric | 18,2 | Fiyat |
| `OLD_PRICE` | numeric | 18,2 | Eski fiyat |
| `CHANGED_DATE` | timestamptz |  | Değişiklik tarihi |
| `CHANGED_BY_USER_LOGIN` | varchar | 255 | Değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FROM_DATE` | [`PRODUCT_PRICE`](#product_price) | PRODUCT_ID, PRODUCT_PRICE_TYPE_ID, PRODUCT_PRICE_PURPOSE_ID, CURRENCY_UOM_ID, PRODUCT_STORE_GROUP_ID, FROM_DATE birlikte eşleşir |
| `CHANGED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |

## PRODUCT_PRICE_AUTO_NOTICE

Kendiliğinden fiyat değişikliği bildirimleri

**Birincil anahtar:** `PRODUCT_PRICE_NOTICE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_PRICE_NOTICE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `FACILITY_ID` | varchar | 20 | Tesis |
| `RUN_DATE` | timestamptz |  | Çalışma tarihi |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

## PRODUCT_FEATURE_PRICE

Ürün özelliklerinin fiyat farkı

**Birincil anahtar:** `PRODUCT_FEATURE_ID + PRODUCT_PRICE_TYPE_ID + CURRENCY_UOM_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_FEATURE_ID` | varchar | 20 | Ürün özelliği |
| `PRODUCT_PRICE_TYPE_ID` | varchar | 20 | Fiyat türü |
| `CURRENCY_UOM_ID` | varchar | 20 | Para birimi |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `PRICE` | numeric | 18,3 | Fiyat |
| `CREATED_DATE` | timestamptz |  | Oluşturma tarihi |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Oluşturan kullanıcı |
| `LAST_MODIFIED_DATE` | timestamptz |  | Son değişiklik tarihi |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_PRICE_TYPE_ID` | [`PRODUCT_PRICE_TYPE`](#product_price_type) | PRODUCT_PRICE_TYPE_ID ile eşleşir |
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |
| `LAST_MODIFIED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |

## PRODUCT_PAYMENT_METHOD_TYPE

Fiyat amacına göre ürünün ödeme yöntemleri

**Birincil anahtar:** `PRODUCT_ID + PAYMENT_METHOD_TYPE_ID + PRODUCT_PRICE_PURPOSE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `PAYMENT_METHOD_TYPE_ID` | varchar | 20 | Ödeme yöntemi türü |
| `PRODUCT_PRICE_PURPOSE_ID` | varchar | 20 | Fiyat amacı |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `PAYMENT_METHOD_TYPE_ID` | [`PAYMENT_METHOD_TYPE`](15-odeme.md#payment_method_type) | PAYMENT_METHOD_TYPE_ID ile eşleşir |
| `PRODUCT_PRICE_PURPOSE_ID` | [`PRODUCT_PRICE_PURPOSE`](#product_price_purpose) | PRODUCT_PRICE_PURPOSE_ID ile eşleşir |

## QUANTITY_BREAK

Miktar kademeleri

**Birincil anahtar:** `QUANTITY_BREAK_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `QUANTITY_BREAK_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `QUANTITY_BREAK_TYPE_ID` | varchar | 20 | Miktar kademesi türü |
| `FROM_QUANTITY` | numeric | 18,6 | Alt miktar |
| `THRU_QUANTITY` | numeric | 18,6 | Üst miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `QUANTITY_BREAK_TYPE_ID` | [`QUANTITY_BREAK_TYPE`](#quantity_break_type) | QUANTITY_BREAK_TYPE_ID ile eşleşir |

## QUANTITY_BREAK_TYPE

Miktar kademesi türleri

**Birincil anahtar:** `QUANTITY_BREAK_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `QUANTITY_BREAK_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## SALE_TYPE

Satış türleri

**Birincil anahtar:** `SALE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SALE_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## PRODUCT_PROMO

Kampanyalar

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PRODUCT_PROMO_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_PROMO_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PROMO_NAME` | varchar | 100 | Kampanya adı |
| `PROMO_TEXT` | varchar | 255 | Kampanya metni |
| `USER_ENTERED` | char | 1 | Kullanıcı mı girdi? (`Y`, `N`) |
| `SHOW_TO_CUSTOMER` | char | 1 | Müşteriye gösterilir mi? (`Y`, `N`) |
| `REQUIRE_CODE` | char | 1 | Kod zorunlu mu? (`Y`, `N`) |
| `USE_LIMIT_PER_ORDER` | numeric | 20,0 | Sipariş başına kullanım sınırı |
| `USE_LIMIT_PER_CUSTOMER` | numeric | 20,0 | Müşteri başına kullanım sınırı |
| `USE_LIMIT_PER_PROMOTION` | numeric | 20,0 | Kampanyanın toplam kullanım sınırı |
| `OVERRIDE_ORG_PARTY_ID` | varchar | 20 | Kampanyayı üstlenen kuruluş |
| `CREATED_DATE` | timestamptz |  | Oluşturma tarihi |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Oluşturan kullanıcı |
| `LAST_MODIFIED_DATE` | timestamptz |  | Son değişiklik tarihi |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `OVERRIDE_ORG_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |
| `LAST_MODIFIED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |

## PRODUCT_PROMO_CONTENT

Kampanya kaydına bağlı içerikler (belge, görsel, metin)

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PRODUCT_PROMO_ID + CONTENT_ID + PRODUCT_PROMO_CONTENT_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_PROMO_ID` | varchar | 20 | Kampanya |
| `CONTENT_ID` | varchar | 20 | İçerik |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_PROMO_ID` | [`PRODUCT_PROMO`](#product_promo) | PRODUCT_PROMO_ID ile eşleşir |
| `CONTENT_ID` | [`CONTENT`](22-icerik.md#content) | CONTENT_ID ile eşleşir |

## PRODUCT_PROMO_RULE

Kampanya kuralları

**Birincil anahtar:** `PRODUCT_PROMO_ID + PRODUCT_PROMO_RULE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_PROMO_ID` | varchar | 20 | Kampanya |
| `PRODUCT_PROMO_RULE_ID` | varchar | 20 | Kampanya kuralı |
| `RULE_NAME` | varchar | 100 | Kural adı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_PROMO_ID` | [`PRODUCT_PROMO`](#product_promo) | PRODUCT_PROMO_ID ile eşleşir |

## PRODUCT_PROMO_COND

Kampanya kuralının koşulları

**Birincil anahtar:** `PRODUCT_PROMO_ID + PRODUCT_PROMO_RULE_ID + PRODUCT_PROMO_COND_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_PROMO_ID` | varchar | 20 | Kampanya |
| `PRODUCT_PROMO_RULE_ID` | varchar | 20 | Kampanya kuralı |
| `PRODUCT_PROMO_COND_SEQ_ID` | varchar | 20 | Kampanya koşulu sıra numarası |
| `CUSTOM_METHOD_ID` | varchar | 20 | Hesaplama yöntemi |
| `INPUT_PARAM_ENUM_ID` | varchar | 20 | Koşulda bakılan değer |
| `OPERATOR_ENUM_ID` | varchar | 20 | Karşılaştırma işleci |
| `COND_VALUE` | varchar | 255 | Koşul değeri |
| `OTHER_VALUE` | varchar | 255 | Diğer değer |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_PROMO_ID` | [`PRODUCT_PROMO`](#product_promo) | PRODUCT_PROMO_ID ile eşleşir |
| `PRODUCT_PROMO_RULE_ID` | [`PRODUCT_PROMO_RULE`](#product_promo_rule) | PRODUCT_PROMO_ID, PRODUCT_PROMO_RULE_ID birlikte eşleşir |
| `CUSTOM_METHOD_ID` | [`CUSTOM_METHOD`](23-ortak.md#custom_method) | CUSTOM_METHOD_ID ile eşleşir |
| `INPUT_PARAM_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | ENUM_ID ile eşleşir |
| `OPERATOR_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | ENUM_ID ile eşleşir |

## PRODUCT_PROMO_ACTION

Kampanya kuralının sonucu (iskonto, hediye)

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PRODUCT_PROMO_ID + PRODUCT_PROMO_RULE_ID + PRODUCT_PROMO_ACTION_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_PROMO_ID` | varchar | 20 | Kampanya |
| `PRODUCT_PROMO_RULE_ID` | varchar | 20 | Kampanya kuralı |
| `PRODUCT_PROMO_ACTION_SEQ_ID` | varchar | 20 | Kampanya sonucu sıra numarası |
| `PRODUCT_PROMO_ACTION_ENUM_ID` | varchar | 20 | Kampanya sonucunun türü |
| `CUSTOM_METHOD_ID` | varchar | 20 | Hesaplama yöntemi |
| `ORDER_ADJUSTMENT_TYPE_ID` | varchar | 20 | Sipariş düzeltmesi türü |
| `SERVICE_NAME` | varchar | 255 | Çalıştırılan servis |
| `QUANTITY` | numeric | 18,6 | Miktar |
| `AMOUNT` | numeric | 18,6 | Tutar |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_PROMO_ACTION_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | ENUM_ID ile eşleşir |
| `CUSTOM_METHOD_ID` | [`CUSTOM_METHOD`](23-ortak.md#custom_method) | CUSTOM_METHOD_ID ile eşleşir |
| `PRODUCT_PROMO_ID` | [`PRODUCT_PROMO`](#product_promo) | PRODUCT_PROMO_ID ile eşleşir |
| `PRODUCT_PROMO_RULE_ID` | [`PRODUCT_PROMO_RULE`](#product_promo_rule) | PRODUCT_PROMO_ID, PRODUCT_PROMO_RULE_ID birlikte eşleşir |
| `ORDER_ADJUSTMENT_TYPE_ID` | [`ORDER_ADJUSTMENT_TYPE`](10-siparis.md#order_adjustment_type) | ORDER_ADJUSTMENT_TYPE_ID ile eşleşir |

## PRODUCT_PROMO_CATEGORY

Kampanyadaki kategoriler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PRODUCT_PROMO_ID + PRODUCT_PROMO_RULE_ID + PRODUCT_PROMO_ACTION_SEQ_ID + PRODUCT_PROMO_COND_SEQ_ID + PRODUCT_CATEGORY_ID + AND_GROUP_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_PROMO_ID` | varchar | 20 | Kampanya |
| `PRODUCT_PROMO_RULE_ID` | varchar | 20 | Kampanya kuralı |
| `PRODUCT_PROMO_ACTION_SEQ_ID` | varchar | 20 | Kampanya sonucu sıra numarası |
| `PRODUCT_PROMO_COND_SEQ_ID` | varchar | 20 | Kampanya koşulu sıra numarası |
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Ürün kategorisi |
| `PRODUCT_PROMO_APPL_ENUM_ID` | varchar | 20 | Uygulama biçimi (dahil, hariç, her zaman) |
| `INCLUDE_SUB_CATEGORIES` | char | 1 | Alt kategoriler dahil mi? (`Y`, `N`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_PROMO_ID` | [`PRODUCT_PROMO`](#product_promo) | PRODUCT_PROMO_ID ile eşleşir |
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](05-kategori.md#product_category) | PRODUCT_CATEGORY_ID ile eşleşir |
| `PRODUCT_PROMO_APPL_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | ENUM_ID ile eşleşir |

## PRODUCT_PROMO_PRODUCT

Kampanyadaki ürünler

**Birincil anahtar:** `PRODUCT_PROMO_ID + PRODUCT_PROMO_RULE_ID + PRODUCT_PROMO_ACTION_SEQ_ID + PRODUCT_PROMO_COND_SEQ_ID + PRODUCT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_PROMO_ID` | varchar | 20 | Kampanya |
| `PRODUCT_PROMO_RULE_ID` | varchar | 20 | Kampanya kuralı |
| `PRODUCT_PROMO_ACTION_SEQ_ID` | varchar | 20 | Kampanya sonucu sıra numarası |
| `PRODUCT_PROMO_COND_SEQ_ID` | varchar | 20 | Kampanya koşulu sıra numarası |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `PRODUCT_PROMO_APPL_ENUM_ID` | varchar | 20 | Uygulama biçimi (dahil, hariç, her zaman) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_PROMO_ID` | [`PRODUCT_PROMO`](#product_promo) | PRODUCT_PROMO_ID ile eşleşir |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `PRODUCT_PROMO_APPL_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | ENUM_ID ile eşleşir |

## PRODUCT_PROMO_CODE

Kampanya (kupon) kodları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PRODUCT_PROMO_CODE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_PROMO_CODE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PRODUCT_PROMO_ID` | varchar | 20 | Kampanya |
| `USER_ENTERED` | char | 1 | Kullanıcı mı girdi? (`Y`, `N`) |
| `USE_LIMIT_PER_CODE` | numeric | 20,0 | Kod başına kullanım sınırı |
| `USE_LIMIT_PER_CUSTOMER` | numeric | 20,0 | Müşteri başına kullanım sınırı |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `CREATED_DATE` | timestamptz |  | Oluşturma tarihi |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Oluşturan kullanıcı |
| `LAST_MODIFIED_DATE` | timestamptz |  | Son değişiklik tarihi |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_PROMO_ID` | [`PRODUCT_PROMO`](#product_promo) | PRODUCT_PROMO_ID ile eşleşir |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |
| `LAST_MODIFIED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |

## PROD_PROMO_CODE_CONTACT_MECH

Kampanya kodunu kullanabilen iletişim bilgileri

**Birincil anahtar:** `PRODUCT_PROMO_CODE_ID + CONTACT_MECH_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_PROMO_CODE_ID` | varchar | 20 | Kampanya kodu |
| `CONTACT_MECH_ID` | varchar | 20 | İletişim bilgisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_PROMO_CODE_ID` | [`PRODUCT_PROMO_CODE`](#product_promo_code) | PRODUCT_PROMO_CODE_ID ile eşleşir |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | CONTACT_MECH_ID ile eşleşir |

## PRODUCT_PROMO_CODE_PARTY

Kampanya kodunu kullanabilen kişiler

**Birincil anahtar:** `PRODUCT_PROMO_CODE_ID + PARTY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_PROMO_CODE_ID` | varchar | 20 | Kampanya kodu |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_PROMO_CODE_ID` | [`PRODUCT_PROMO_CODE`](#product_promo_code) | PRODUCT_PROMO_CODE_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |

## PRODUCT_PROMO_USE

Siparişlerde kullanılan kampanyalar

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `ORDER_ID + PROMO_SEQUENCE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Sipariş |
| `PRODUCT_PROMO_ID` | varchar | 20 | Kampanya |
| `PRODUCT_PROMO_CODE_ID` | varchar | 20 | Kampanya kodu |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `TOTAL_DISCOUNT_AMOUNT` | numeric | 18,2 | Toplam iskonto tutarı |
| `QUANTITY_LEFT_IN_ACTIONS` | numeric | 18,6 | Kalan kullanım miktarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_PROMO_ID` | [`PRODUCT_PROMO`](#product_promo) | PRODUCT_PROMO_ID ile eşleşir |
| `PRODUCT_PROMO_CODE_ID` | [`PRODUCT_PROMO_CODE`](#product_promo_code) | PRODUCT_PROMO_CODE_ID ile eşleşir |
| `ORDER_ID` | [`ORDER_HEADER`](10-siparis.md#order_header) | ORDER_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |

## PRODUCT_PRICE_ACTION_TYPE

Fiyat kuralı sonucu türleri

**Birincil anahtar:** `PRODUCT_PRICE_ACTION_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_PRICE_ACTION_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## PRODUCT_PRICE_TYPE

Fiyat türleri (liste, varsayılan, promosyon)

**Birincil anahtar:** `PRODUCT_PRICE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_PRICE_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
