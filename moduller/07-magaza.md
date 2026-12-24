# Mağaza ve Abonelik Modülü

[← Ana sayfa](../README.md) · 28 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`PRODUCT_STORE`](#product_store) | Mağazalar (satış kanalları) ve ayarları | 27 |
| [`PRODUCT_STORE_ROLE`](#product_store_role) | Mağaza ile ilgili kişiler ve rolleri | 6 |
| [`PRODUCT_STORE_CATALOG`](#product_store_catalog) | Mağazadaki kataloglar | 5 |
| [`PRODUCT_STORE_EMAIL_SETTING`](#product_store_email_setting) | Mağazanın gönderdiği e-postaların ayarı | 7 |
| [`PRODUCT_STORE_FIN_ACT_SETTING`](#product_store_fin_act_setting) | Hediye çeki ve mağaza kredisi ayarları | 4 |
| [`PRODUCT_STORE_FACILITY`](#product_store_facility) | Mağazanın kullandığı tesisler | 5 |
| [`PRODUCT_STORE_GROUP`](#product_store_group) | Mağaza grupları | 5 |
| [`PRODUCT_STORE_GROUP_TYPE`](#product_store_group_type) | Mağaza grubu türleri | 2 |
| [`PRODUCT_STORE_GROUP_ROLE`](#product_store_group_role) | Mağaza grubu ile ilgili kişiler ve rolleri | 3 |
| [`PRODUCT_STORE_GROUP_MEMBER`](#product_store_group_member) | Gruptaki mağazalar | 5 |
| [`PRODUCT_STORE_GROUP_ROLLUP`](#product_store_group_rollup) | Mağaza gruplarının üst grupları | 5 |
| [`PRODUCT_STORE_KEYWORD_OVRD`](#product_store_keyword_ovrd) | Arama sözcüğüne bağlı yönlendirmeler | 4 |
| [`PRODUCT_STORE_PAYMENT_SETTING`](#product_store_payment_setting) | Mağazanın ödeme ayarları | 3 |
| [`PRODUCT_STORE_PROMO_APPL`](#product_store_promo_appl) | Mağazada geçerli kampanyalar | 5 |
| [`PRODUCT_STORE_SHIPMENT_METH`](#product_store_shipment_meth) | Mağazanın sevkiyat yöntemleri | 16 |
| [`PRODUCT_STORE_SURVEY_APPL`](#product_store_survey_appl) | Mağazada kullanılan anketler | 10 |
| [`PRODUCT_STORE_VENDOR_PAYMENT`](#product_store_vendor_payment) | Pazar yeri satıcısının ödeme yöntemleri | 3 |
| [`PRODUCT_STORE_VENDOR_SHIPMENT`](#product_store_vendor_shipment) | Pazar yeri satıcısının sevkiyat yöntemleri | 4 |
| [`PRODUCT_STORE_TELECOM_SETTING`](#product_store_telecom_setting) | Mağazanın SMS ve mesaj ayarları | 5 |
| [`SUBSCRIPTION`](#subscription) | Abonelikler | 29 |
| [`SUBSCRIPTION_TYPE_ATTR`](#subscription_type_attr) | Abonelik türünün ek özellikleri | 3 |
| [`SUBSCRIPTION_TYPE`](#subscription_type) | Abonelik türleri | 4 |
| [`SUBSCRIPTION_ATTRIBUTE`](#subscription_attribute) | Abonelik kaydının ek özellikleri | 4 |
| [`SUBSCRIPTION_ACTIVITY`](#subscription_activity) | Abonelik kapsamında yapılan gönderimler | 3 |
| [`SUBSCRIPTION_FULFILLMENT_PIECE`](#subscription_fulfillment_piece) | Abonelikte karşılanan işlemler | 2 |
| [`SUBSCRIPTION_RESOURCE`](#subscription_resource) | Abone olunan kaynaklar | 4 |
| [`SUBSCRIPTION_COMM_EVENT`](#subscription_comm_event) | Abonelikle ilgili görüşmeler | 2 |
| [`PRODUCT_SUBSCRIPTION_RESOURCE`](#product_subscription_resource) | Ürünle verilen abonelikler | 17 |

## PRODUCT_STORE

Mağazalar (satış kanalları) ve ayarları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PRODUCT_STORE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_STORE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `STORE_NAME` | varchar | 100 | Mağaza adı |
| `COMPANY_NAME` | varchar | 100 | Şirket adı |
| `TITLE` | varchar | 100 | Başlık |
| `SUBTITLE` | varchar | 255 | Alt başlık |
| `PAY_TO_PARTY_ID` | varchar | 20 | Tahsilatı yapan şirket |
| `DAYS_TO_CANCEL_NON_PAY` | numeric | 20,0 | Ödenmeyen siparişin iptal süresi (gün) |
| `IS_DEMO_STORE` | char | 1 | Deneme mağazası mı? (`Y`, `N`) |
| `IS_IMMEDIATELY_FULFILLED` | char | 1 | Hemen mi teslim edilir? (`Y`, `N`) |
| `INVENTORY_FACILITY_ID` | varchar | 20 | Stok alınan tesis |
| `ONE_INVENTORY_FACILITY` | char | 1 | Tek tesisten mi stok alınır? (`Y`, `N`) |
| `CHECK_INVENTORY` | char | 1 | Stok denetlenir mi? (`Y`, `N`) |
| `RESERVE_INVENTORY` | char | 1 | Stok ayrılır mı? (`Y`, `N`) |
| `RESERVE_ORDER_ENUM_ID` | varchar | 20 | Stok ayırma sırası |
| `REQUIRE_INVENTORY` | char | 1 | Stok zorunlu mu? (`Y`, `N`) |
| `REQUIREMENT_METHOD_ENUM_ID` | varchar | 20 | İhtiyaç yöntemi |
| `ORDER_NUMBER_PREFIX` | varchar | 60 | Sipariş numarası ön eki |
| `DEFAULT_LOCALE_STRING` | varchar | 10 | Varsayılan dil |
| `DEFAULT_CURRENCY_UOM_ID` | varchar | 20 | Varsayılan para birimi |
| `DEFAULT_TIME_ZONE_STRING` | varchar | 60 | Varsayılan saat dilimi |
| `DEFAULT_SALES_CHANNEL_ENUM_ID` | varchar | 20 | Varsayılan satış kanalı |
| `VISUAL_THEME_ID` | varchar | 20 | Görünüm teması |
| `SHOW_PRICES_WITH_VAT_TAX` | char | 1 | Fiyatlar KDV dahil mi gösterilir? (`Y`, `N`) |
| `STORE_CREDIT_VALID_DAYS` | numeric | 20,0 | Mağaza kredisinin geçerlilik süresi (gün) |
| `AUTO_APPROVE_INVOICE` | char | 1 | Fatura kendiliğinden onaylanır mı? (`Y`, `N`) |
| `AUTO_APPROVE_ORDER` | char | 1 | Sipariş kendiliğinden onaylanır mı? (`Y`, `N`) |
| `ORDER_DECIMAL_QUANTITY` | char | 1 | Ondalıklı miktar sipariş edilebilir mi? (`Y`, `N`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | FACILITY_ID ile eşleşir |
| `RESERVE_ORDER_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | ENUM_ID ile eşleşir |
| `REQUIREMENT_METHOD_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | ENUM_ID ile eşleşir |
| `PAY_TO_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `DEFAULT_CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `DEFAULT_SALES_CHANNEL_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | ENUM_ID ile eşleşir |

## PRODUCT_STORE_ROLE

Mağaza ile ilgili kişiler ve rolleri

**Birincil anahtar:** `PARTY_ID + ROLE_TYPE_ID + PRODUCT_STORE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `PRODUCT_STORE_ID` | varchar | 20 | Mağaza |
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
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](#product_store) | PRODUCT_STORE_ID ile eşleşir |

## PRODUCT_STORE_CATALOG

Mağazadaki kataloglar

**Birincil anahtar:** `PRODUCT_STORE_ID + PROD_CATALOG_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_STORE_ID` | varchar | 20 | Mağaza |
| `PROD_CATALOG_ID` | varchar | 20 | Katalog |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](#product_store) | PRODUCT_STORE_ID ile eşleşir |
| `PROD_CATALOG_ID` | [`PROD_CATALOG`](05-kategori.md#prod_catalog) | PROD_CATALOG_ID ile eşleşir |

## PRODUCT_STORE_EMAIL_SETTING

Mağazanın gönderdiği e-postaların ayarı

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PRODUCT_STORE_ID + EMAIL_TYPE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_STORE_ID` | varchar | 20 | Mağaza |
| `EMAIL_TYPE` | varchar | 20 | E-posta türü |
| `FROM_ADDRESS` | varchar | 320 | Gönderen adresi |
| `CC_ADDRESS` | varchar | 320 | Bilgi (CC) adresi |
| `BCC_ADDRESS` | varchar | 320 | Gizli (BCC) adresi |
| `SUBJECT` | varchar | 255 | Konu |
| `CONTENT_TYPE` | varchar | 255 | İçerik türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](#product_store) | PRODUCT_STORE_ID ile eşleşir |
| `EMAIL_TYPE` | [`ENUMERATION`](23-ortak.md#enumeration) | ENUM_ID ile eşleşir |

## PRODUCT_STORE_FIN_ACT_SETTING

Hediye çeki ve mağaza kredisi ayarları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PRODUCT_STORE_ID + FIN_ACCOUNT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_STORE_ID` | varchar | 20 | Mağaza |
| `FIN_ACCOUNT_TYPE_ID` | varchar | 20 | Finans hesabı türü |
| `MIN_BALANCE` | numeric | 18,2 | En az bakiye |
| `REPLENISH_METHOD_ENUM_ID` | varchar | 20 | Tamamlama yöntemi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](#product_store) | PRODUCT_STORE_ID ile eşleşir |
| `FIN_ACCOUNT_TYPE_ID` | [`FIN_ACCOUNT_TYPE`](15-odeme.md#fin_account_type) | FIN_ACCOUNT_TYPE_ID ile eşleşir |
| `REPLENISH_METHOD_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | ENUM_ID ile eşleşir |

## PRODUCT_STORE_FACILITY

Mağazanın kullandığı tesisler

**Birincil anahtar:** `PRODUCT_STORE_ID + FACILITY_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_STORE_ID` | varchar | 20 | Mağaza |
| `FACILITY_ID` | varchar | 20 | Tesis |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](#product_store) | PRODUCT_STORE_ID ile eşleşir |
| `FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | FACILITY_ID ile eşleşir |

## PRODUCT_STORE_GROUP

Mağaza grupları

**Birincil anahtar:** `PRODUCT_STORE_GROUP_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_STORE_GROUP_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PRODUCT_STORE_GROUP_TYPE_ID` | varchar | 20 | Mağaza grubu türü |
| `PRIMARY_PARENT_GROUP_ID` | varchar | 20 | Asıl üst grup |
| `PRODUCT_STORE_GROUP_NAME` | varchar | 100 | Mağaza grubu adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_STORE_GROUP_TYPE_ID` | [`PRODUCT_STORE_GROUP_TYPE`](#product_store_group_type) | PRODUCT_STORE_GROUP_TYPE_ID ile eşleşir |

## PRODUCT_STORE_GROUP_TYPE

Mağaza grubu türleri

**Birincil anahtar:** `PRODUCT_STORE_GROUP_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_STORE_GROUP_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## PRODUCT_STORE_GROUP_ROLE

Mağaza grubu ile ilgili kişiler ve rolleri

**Birincil anahtar:** `PRODUCT_STORE_GROUP_ID + PARTY_ID + ROLE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_STORE_GROUP_ID` | varchar | 20 | Mağaza grubu |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_STORE_GROUP_ID` | [`PRODUCT_STORE_GROUP`](#product_store_group) | PRODUCT_STORE_GROUP_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |

## PRODUCT_STORE_GROUP_MEMBER

Gruptaki mağazalar

**Birincil anahtar:** `PRODUCT_STORE_ID + PRODUCT_STORE_GROUP_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_STORE_ID` | varchar | 20 | Mağaza |
| `PRODUCT_STORE_GROUP_ID` | varchar | 20 | Mağaza grubu |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](#product_store) | PRODUCT_STORE_ID ile eşleşir |
| `PRODUCT_STORE_GROUP_ID` | [`PRODUCT_STORE_GROUP`](#product_store_group) | PRODUCT_STORE_GROUP_ID ile eşleşir |

## PRODUCT_STORE_GROUP_ROLLUP

Mağaza gruplarının üst grupları

**Birincil anahtar:** `PRODUCT_STORE_GROUP_ID + PARENT_GROUP_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_STORE_GROUP_ID` | varchar | 20 | Mağaza grubu |
| `PARENT_GROUP_ID` | varchar | 20 | Üst grup |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_STORE_GROUP_ID` | [`PRODUCT_STORE_GROUP`](#product_store_group) | PRODUCT_STORE_GROUP_ID ile eşleşir |
| `PARENT_GROUP_ID` | [`PRODUCT_STORE_GROUP`](#product_store_group) | PRODUCT_STORE_GROUP_ID ile eşleşir |

## PRODUCT_STORE_KEYWORD_OVRD

Arama sözcüğüne bağlı yönlendirmeler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PRODUCT_STORE_ID + KEYWORD + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_STORE_ID` | varchar | 20 | Mağaza |
| `KEYWORD` | varchar | 60 | Anahtar sözcük |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](#product_store) | PRODUCT_STORE_ID ile eşleşir |

## PRODUCT_STORE_PAYMENT_SETTING

Mağazanın ödeme ayarları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PRODUCT_STORE_ID + PAYMENT_METHOD_TYPE_ID + PAYMENT_SERVICE_TYPE_ENUM_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_STORE_ID` | varchar | 20 | Mağaza |
| `PAYMENT_METHOD_TYPE_ID` | varchar | 20 | Ödeme yöntemi türü |
| `PAYMENT_GATEWAY_CONFIG_ID` | varchar | 20 | Sanal POS ayarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](#product_store) | PRODUCT_STORE_ID ile eşleşir |
| `PAYMENT_METHOD_TYPE_ID` | [`PAYMENT_METHOD_TYPE`](15-odeme.md#payment_method_type) | PAYMENT_METHOD_TYPE_ID ile eşleşir |
| `PAYMENT_GATEWAY_CONFIG_ID` | [`PAYMENT_GATEWAY_CONFIG`](15-odeme.md#payment_gateway_config) | PAYMENT_GATEWAY_CONFIG_ID ile eşleşir |

## PRODUCT_STORE_PROMO_APPL

Mağazada geçerli kampanyalar

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PRODUCT_STORE_ID + PRODUCT_PROMO_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_STORE_ID` | varchar | 20 | Mağaza |
| `PRODUCT_PROMO_ID` | varchar | 20 | Kampanya |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](#product_store) | PRODUCT_STORE_ID ile eşleşir |
| `PRODUCT_PROMO_ID` | [`PRODUCT_PROMO`](06-fiyat.md#product_promo) | PRODUCT_PROMO_ID ile eşleşir |

## PRODUCT_STORE_SHIPMENT_METH

Mağazanın sevkiyat yöntemleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PRODUCT_STORE_SHIP_METH_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_STORE_SHIP_METH_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PRODUCT_STORE_ID` | varchar | 20 | Mağaza |
| `SHIPMENT_METHOD_TYPE_ID` | varchar | 20 | Sevkiyat yöntemi |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `MIN_WEIGHT` | numeric | 18,6 | En az ağırlık |
| `MAX_WEIGHT` | numeric | 18,6 | En çok ağırlık |
| `MIN_SIZE` | numeric | 18,6 | En az boyut |
| `MAX_SIZE` | numeric | 18,6 | En çok boyut |
| `MIN_TOTAL` | numeric | 18,2 | En az toplam |
| `MAX_TOTAL` | numeric | 18,2 | En çok toplam |
| `SERVICE_NAME` | varchar | 255 | Çalıştırılan servis |
| `SHIPMENT_GATEWAY_CONFIG_ID` | varchar | 20 | Kargo bağlantı ayarı |
| `SEQUENCE_NUMBER` | numeric | 20,0 | Sıra numarası |
| `ALLOWANCE_PERCENT` | numeric | 18,6 | İzin verilen yüzde |
| `MINIMUM_PRICE` | numeric | 18,2 | En az fiyat |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SHIPMENT_METHOD_TYPE_ID` | [`SHIPMENT_METHOD_TYPE`](13-sevkiyat.md#shipment_method_type) | SHIPMENT_METHOD_TYPE_ID ile eşleşir |
| `SHIPMENT_GATEWAY_CONFIG_ID` | [`SHIPMENT_GATEWAY_CONFIG`](13-sevkiyat.md#shipment_gateway_config) | SHIPMENT_GATEWAY_CONFIG_ID ile eşleşir |

## PRODUCT_STORE_SURVEY_APPL

Mağazada kullanılan anketler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PRODUCT_STORE_SURVEY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_STORE_SURVEY_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PRODUCT_STORE_ID` | varchar | 20 | Mağaza |
| `SURVEY_APPL_TYPE_ID` | varchar | 20 | Anket kullanım türü |
| `GROUP_NAME` | varchar | 100 | Grup adı |
| `SURVEY_ID` | varchar | 20 | Anket |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Ürün kategorisi |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](#product_store) | PRODUCT_STORE_ID ile eşleşir |
| `SURVEY_ID` | [`SURVEY`](22-icerik.md#survey) | SURVEY_ID ile eşleşir |
| `SURVEY_APPL_TYPE_ID` | [`SURVEY_APPL_TYPE`](22-icerik.md#survey_appl_type) | SURVEY_APPL_TYPE_ID ile eşleşir |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](05-kategori.md#product_category) | PRODUCT_CATEGORY_ID ile eşleşir |

## PRODUCT_STORE_VENDOR_PAYMENT

Pazar yeri satıcısının ödeme yöntemleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PRODUCT_STORE_ID + VENDOR_PARTY_ID + PAYMENT_METHOD_TYPE_ID + CREDIT_CARD_ENUM_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_STORE_ID` | varchar | 20 | Mağaza |
| `VENDOR_PARTY_ID` | varchar | 20 | Satıcı |
| `PAYMENT_METHOD_TYPE_ID` | varchar | 20 | Ödeme yöntemi türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](#product_store) | PRODUCT_STORE_ID ile eşleşir |
| `VENDOR_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `PAYMENT_METHOD_TYPE_ID` | [`PAYMENT_METHOD_TYPE`](15-odeme.md#payment_method_type) | PAYMENT_METHOD_TYPE_ID ile eşleşir |

## PRODUCT_STORE_VENDOR_SHIPMENT

Pazar yeri satıcısının sevkiyat yöntemleri

**Birincil anahtar:** `PRODUCT_STORE_ID + VENDOR_PARTY_ID + SHIPMENT_METHOD_TYPE_ID + CARRIER_PARTY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_STORE_ID` | varchar | 20 | Mağaza |
| `VENDOR_PARTY_ID` | varchar | 20 | Satıcı |
| `SHIPMENT_METHOD_TYPE_ID` | varchar | 20 | Sevkiyat yöntemi |
| `CARRIER_PARTY_ID` | varchar | 20 | Taşıyıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](#product_store) | PRODUCT_STORE_ID ile eşleşir |
| `VENDOR_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `SHIPMENT_METHOD_TYPE_ID` | [`SHIPMENT_METHOD_TYPE`](13-sevkiyat.md#shipment_method_type) | SHIPMENT_METHOD_TYPE_ID ile eşleşir |
| `CARRIER_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |

## PRODUCT_STORE_TELECOM_SETTING

Mağazanın SMS ve mesaj ayarları

**Birincil anahtar:** `PRODUCT_STORE_ID + TELECOM_METHOD_TYPE_ID + TELECOM_MSG_TYPE_ENUM_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_STORE_ID` | varchar | 20 | Mağaza |
| `TELECOM_METHOD_TYPE_ID` | varchar | 20 | Mesajlaşma yöntemi |
| `TELECOM_MSG_TYPE_ENUM_ID` | varchar | 20 | Mesaj türü |
| `TELECOM_CUSTOM_METHOD_ID` | varchar | 20 | Gönderim yöntemi |
| `TELECOM_GATEWAY_CONFIG_ID` | varchar | 20 | Mesaj servisi ayarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](#product_store) | PRODUCT_STORE_ID ile eşleşir |
| `TELECOM_METHOD_TYPE_ID` | [`TELECOM_METHOD_TYPE`](23-ortak.md#telecom_method_type) | TELECOM_METHOD_TYPE_ID ile eşleşir |
| `TELECOM_MSG_TYPE_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | ENUM_ID ile eşleşir |
| `TELECOM_GATEWAY_CONFIG_ID` | [`TELECOM_GATEWAY_CONFIG`](23-ortak.md#telecom_gateway_config) | TELECOM_GATEWAY_CONFIG_ID ile eşleşir |
| `TELECOM_CUSTOM_METHOD_ID` | [`CUSTOM_METHOD`](23-ortak.md#custom_method) | CUSTOM_METHOD_ID ile eşleşir |

## SUBSCRIPTION

Abonelikler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `SUBSCRIPTION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SUBSCRIPTION_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `SUBSCRIPTION_RESOURCE_ID` | varchar | 20 | Abonelik kaynağı |
| `COMMUNICATION_EVENT_ID` | varchar | 20 | Görüşme |
| `CONTACT_MECH_ID` | varchar | 20 | İletişim bilgisi |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `PARTY_NEED_ID` | varchar | 20 | İhtiyaç numarası |
| `NEED_TYPE_ID` | varchar | 20 | İhtiyaç türü |
| `ORDER_ID` | varchar | 20 | Sipariş |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Sipariş satır numarası |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Ürün kategorisi |
| `INVENTORY_ITEM_ID` | varchar | 20 | Stok kaydı |
| `SUBSCRIPTION_TYPE_ID` | varchar | 20 | Abonelik türü |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `PURCHASE_FROM_DATE` | timestamptz |  | Satın alınabildiği ilk tarih |
| `PURCHASE_THRU_DATE` | timestamptz |  | Satın alınabildiği son tarih |
| `MAX_LIFE_TIME` | numeric | 20,0 | En uzun süre |
| `MAX_LIFE_TIME_UOM_ID` | varchar | 20 | En uzun süre (birim) |
| `AVAILABLE_TIME` | numeric | 20,0 | Kullanılabilir süre |
| `AVAILABLE_TIME_UOM_ID` | varchar | 20 | Kullanılabilir süre (birim) |
| `USE_COUNT_LIMIT` | numeric | 20,0 | Kullanım sayısı sınırı |
| `USE_TIME` | numeric | 20,0 | Kullanım süresi |
| `USE_TIME_UOM_ID` | varchar | 20 | Kullanım süresi birimi |
| `AUTOMATIC_EXTEND` | char | 1 | Kendiliğinden uzar mı? (`Y`, `N`) |
| `GRACE_PERIOD_ON_EXPIRY` | numeric | 20,0 | Bitişten sonraki ek süre |
| `GRACE_PERIOD_ON_EXPIRY_UOM_ID` | varchar | 20 | Bitişten sonraki ek süre (birim) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SUBSCRIPTION_RESOURCE_ID` | [`SUBSCRIPTION_RESOURCE`](#subscription_resource) | SUBSCRIPTION_RESOURCE_ID ile eşleşir |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | CONTACT_MECH_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `USE_TIME_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `AVAILABLE_TIME_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `MAX_LIFE_TIME_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_NEED`](01-kisi.md#party_need) | PARTY_NEED_ID, PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |
| `NEED_TYPE_ID` | [`NEED_TYPE`](01-kisi.md#need_type) | NEED_TYPE_ID ile eşleşir |
| `ORDER_ID` | [`ORDER_HEADER`](10-siparis.md#order_header) | ORDER_ID ile eşleşir |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](10-siparis.md#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID birlikte eşleşir |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](05-kategori.md#product_category) | PRODUCT_CATEGORY_ID ile eşleşir |
| `INVENTORY_ITEM_ID` | [`INVENTORY_ITEM`](08-stok.md#inventory_item) | INVENTORY_ITEM_ID ile eşleşir |
| `SUBSCRIPTION_TYPE_ID` | [`SUBSCRIPTION_TYPE`](#subscription_type) | SUBSCRIPTION_TYPE_ID ile eşleşir |
| `GRACE_PERIOD_ON_EXPIRY_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |

## SUBSCRIPTION_TYPE_ATTR

Abonelik türünün ek özellikleri

**Birincil anahtar:** `SUBSCRIPTION_TYPE_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SUBSCRIPTION_TYPE_ID` | varchar | 20 | Abonelik türü |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SUBSCRIPTION_TYPE_ID` | [`SUBSCRIPTION_TYPE`](#subscription_type) | SUBSCRIPTION_TYPE_ID ile eşleşir |

## SUBSCRIPTION_TYPE

Abonelik türleri

**Birincil anahtar:** `SUBSCRIPTION_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SUBSCRIPTION_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## SUBSCRIPTION_ATTRIBUTE

Abonelik kaydının ek özellikleri

**Birincil anahtar:** `SUBSCRIPTION_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SUBSCRIPTION_ID` | varchar | 20 | Abonelik |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |
| `ATTR_DESCRIPTION` | varchar | 255 | Özellik açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SUBSCRIPTION_ID` | [`SUBSCRIPTION`](#subscription) | SUBSCRIPTION_ID ile eşleşir |

## SUBSCRIPTION_ACTIVITY

Abonelik kapsamında yapılan gönderimler

**Birincil anahtar:** `SUBSCRIPTION_ACTIVITY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SUBSCRIPTION_ACTIVITY_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `COMMENTS` | varchar | 255 | Yorum |
| `DATE_SENT` | timestamptz |  | Gönderim tarihi |

## SUBSCRIPTION_FULFILLMENT_PIECE

Abonelikte karşılanan işlemler

**Birincil anahtar:** `SUBSCRIPTION_ACTIVITY_ID + SUBSCRIPTION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SUBSCRIPTION_ACTIVITY_ID` | varchar | 20 | Abonelik işlemi |
| `SUBSCRIPTION_ID` | varchar | 20 | Abonelik |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SUBSCRIPTION_ID` | [`SUBSCRIPTION`](#subscription) | SUBSCRIPTION_ID ile eşleşir |
| `SUBSCRIPTION_ACTIVITY_ID` | [`SUBSCRIPTION_ACTIVITY`](#subscription_activity) | SUBSCRIPTION_ACTIVITY_ID ile eşleşir |

## SUBSCRIPTION_RESOURCE

Abone olunan kaynaklar

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `SUBSCRIPTION_RESOURCE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SUBSCRIPTION_RESOURCE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `CONTENT_ID` | varchar | 20 | İçerik |
| `WEB_SITE_ID` | varchar | 20 | Web sitesi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONTENT_ID` | [`CONTENT`](22-icerik.md#content) | CONTENT_ID ile eşleşir |
| `WEB_SITE_ID` | [`WEB_SITE`](24-sistem.md#web_site) | WEB_SITE_ID ile eşleşir |

## SUBSCRIPTION_COMM_EVENT

Abonelikle ilgili görüşmeler

**Birincil anahtar:** `SUBSCRIPTION_ID + COMMUNICATION_EVENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SUBSCRIPTION_ID` | varchar | 20 | Abonelik |
| `COMMUNICATION_EVENT_ID` | varchar | 20 | Görüşme |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `COMMUNICATION_EVENT_ID` | [`COMMUNICATION_EVENT`](02-iletisim.md#communication_event) | COMMUNICATION_EVENT_ID ile eşleşir |
| `SUBSCRIPTION_ID` | [`SUBSCRIPTION`](#subscription) | SUBSCRIPTION_ID ile eşleşir |

## PRODUCT_SUBSCRIPTION_RESOURCE

Ürünle verilen abonelikler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PRODUCT_ID + SUBSCRIPTION_RESOURCE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `SUBSCRIPTION_RESOURCE_ID` | varchar | 20 | Abonelik kaynağı |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `PURCHASE_FROM_DATE` | timestamptz |  | Satın alınabildiği ilk tarih |
| `PURCHASE_THRU_DATE` | timestamptz |  | Satın alınabildiği son tarih |
| `MAX_LIFE_TIME` | numeric | 20,0 | En uzun süre |
| `MAX_LIFE_TIME_UOM_ID` | varchar | 20 | En uzun süre (birim) |
| `AVAILABLE_TIME` | numeric | 20,0 | Kullanılabilir süre |
| `AVAILABLE_TIME_UOM_ID` | varchar | 20 | Kullanılabilir süre (birim) |
| `USE_COUNT_LIMIT` | numeric | 20,0 | Kullanım sayısı sınırı |
| `USE_TIME` | numeric | 20,0 | Kullanım süresi |
| `USE_TIME_UOM_ID` | varchar | 20 | Kullanım süresi birimi |
| `USE_ROLE_TYPE_ID` | varchar | 20 | Kullanan tarafın rolü |
| `AUTOMATIC_EXTEND` | char | 1 | Kendiliğinden uzar mı? (`Y`, `N`) |
| `GRACE_PERIOD_ON_EXPIRY` | numeric | 20,0 | Bitişten sonraki ek süre |
| `GRACE_PERIOD_ON_EXPIRY_UOM_ID` | varchar | 20 | Bitişten sonraki ek süre (birim) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `SUBSCRIPTION_RESOURCE_ID` | [`SUBSCRIPTION_RESOURCE`](#subscription_resource) | SUBSCRIPTION_RESOURCE_ID ile eşleşir |
| `USE_ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |
| `USE_TIME_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `AVAILABLE_TIME_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `MAX_LIFE_TIME_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `GRACE_PERIOD_ON_EXPIRY_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
