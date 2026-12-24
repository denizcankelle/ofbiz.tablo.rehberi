# Ürünler Modülü

[← Ana sayfa](../README.md) · 34 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`PRODUCT`](#product) | Ürün ve hizmetler | 63 |
| [`PRODUCT_TYPE_ATTR`](#product_type_attr) | Ürün türünün ek özellikleri | 3 |
| [`PRODUCT_TYPE`](#product_type) | Ürün türleri | 6 |
| [`PRODUCT_KEYWORD_NEW`](#product_keyword_new) | Ürün aramasında kullanılan sözcükler | 4 |
| [`PRODUCT_CONTENT_TYPE`](#product_content_type) | Ürün içeriği türleri | 4 |
| [`PRODUCT_CONTENT`](#product_content) | Ürün kaydına bağlı içerikler (belge, görsel, metin) | 12 |
| [`PRODUCT_ATTRIBUTE`](#product_attribute) | Ürün kaydının ek özellikleri | 5 |
| [`PRODUCT_ROLE`](#product_role) | Ürün ile ilgili kişiler ve rolleri | 7 |
| [`PRODUCT_ASSOC`](#product_assoc) | Ürünler arası ilişkiler: varyant, ürün ağacı, yerine geçen, birlikte satılan | 12 |
| [`GOOD_IDENTIFICATION`](#good_identification) | Ürünün barkod ve diğer kodları | 3 |
| [`PRODUCT_CALCULATED_INFO`](#product_calculated_info) | Ürünün hesaplanan satış ve görüntülenme sayıları | 4 |
| [`PRODUCT_GEO`](#product_geo) | Ürünün satılabildiği bölgeler | 3 |
| [`PRODUCT_GL_ACCOUNT`](#product_gl_account) | Ürünün muhasebe hesapları | 4 |
| [`PRODUCT_METER`](#product_meter) | Üründeki sayaçlar | 3 |
| [`PRODUCT_MAINT`](#product_maint) | Ürün için bakım planı | 7 |
| [`PRODUCT_REVIEW`](#product_review) | Müşteri yorumları | 9 |
| [`PRODUCT_SEARCH_CONSTRAINT`](#product_search_constraint) | Yapılan ürün aramalarının süzgeçleri | 8 |
| [`PRODUCT_SEARCH_RESULT`](#product_search_result) | Yapılan ürün aramaları | 7 |
| [`PRODUCT_GROUP_ORDER`](#product_group_order) | Toplu alım kampanyaları | 6 |
| [`VENDOR_PRODUCT`](#vendor_product) | Pazar yerindeki satıcıların ürünleri | 3 |
| [`PRODUCT_CONFIG`](#product_config) | Yapılandırılabilen ürünün soruları | 8 |
| [`PRODUCT_CONFIG_ITEM`](#product_config_item) | Yapılandırma soruları | 5 |
| [`PRODUCT_CONFIG_OPTION`](#product_config_option) | Yapılandırma seçenekleri | 7 |
| [`PRODUCT_CONFIG_OPTION_IACTN`](#product_config_option_iactn) | Birbirini etkileyen yapılandırma seçenekleri | 4 |
| [`PRODUCT_CONFIG_PRODUCT`](#product_config_product) | Seçilen yapılandırmanın içerdiği ürünler | 5 |
| [`PRODUCT_CONFIG_CONFIG`](#product_config_config) | Müşterinin yaptığı yapılandırmalar | 5 |
| [`PRODUCT_CONFIG_STATS`](#product_config_stats) | Yapılandırmaların seçilme sayısı | 2 |
| [`CONFIG_OPTION_PRODUCT_OPTION`](#config_option_product_option) | Seçenekteki ürünün alt seçenekleri | 6 |
| [`PROD_CONF_ITEM_CONTENT`](#prod_conf_item_content) | Yapılandırma sorusunun içerikleri | 5 |
| [`PROD_CONF_ITEM_CONTENT_TYPE`](#prod_conf_item_content_type) | Yapılandırma sorusu içerik türleri | 4 |
| [`GOOD_IDENTIFICATION_TYPE`](#good_identification_type) | Ürün kodu türleri (EAN, UPC, SKU) | 4 |
| [`PRODUCT_ASSOC_TYPE`](#product_assoc_type) | Ürün ilişkisi türleri | 4 |
| [`PRODUCT_METER_TYPE`](#product_meter_type) | Sayaç türleri | 2 |
| [`PRODUCT_MAINT_TYPE`](#product_maint_type) | Bakım türleri | 3 |

## PRODUCT

Ürün ve hizmetler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PRODUCT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PRODUCT_TYPE_ID` | varchar | 20 | Ürün türü |
| `PRIMARY_PRODUCT_CATEGORY_ID` | varchar | 20 | Asıl kategori |
| `FACILITY_ID` | varchar | 20 | Tesis |
| `INTRODUCTION_DATE` | timestamptz |  | Satışa çıkış tarihi |
| `RELEASE_DATE` | timestamptz |  | Yayın tarihi |
| `SUPPORT_DISCONTINUATION_DATE` | timestamptz |  | Desteğin bitiş tarihi |
| `SALES_DISCONTINUATION_DATE` | timestamptz |  | Satıştan kalkış tarihi |
| `INTERNAL_NAME` | varchar | 255 | İç ad (ürünün yönetimde görünen adı) |
| `BRAND_NAME` | varchar | 100 | Marka |
| `COMMENTS` | varchar | 255 | Yorum |
| `PRODUCT_NAME` | varchar | 100 | Ürün adı (müşterinin gördüğü) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `LONG_DESCRIPTION` | text |  | Uzun açıklama |
| `PRICE_DETAIL_TEXT` | varchar | 255 | Fiyat açıklaması |
| `SMALL_IMAGE_URL` | varchar | 2000 | Küçük görsel |
| `MEDIUM_IMAGE_URL` | varchar | 2000 | Orta boy görsel |
| `LARGE_IMAGE_URL` | varchar | 2000 | Büyük görsel |
| `DETAIL_IMAGE_URL` | varchar | 2000 | Ayrıntı görseli |
| `ORIGINAL_IMAGE_URL` | varchar | 2000 | Özgün görsel |
| `DETAIL_SCREEN` | varchar | 255 | Ayrıntı ekranı |
| `INVENTORY_MESSAGE` | varchar | 255 | Stok mesajı |
| `INVENTORY_ITEM_TYPE_ID` | varchar | 20 | Stok kaydı türü |
| `REQUIRE_INVENTORY` | char | 1 | Stok zorunlu mu? (`Y`, `N`) |
| `QUANTITY_UOM_ID` | varchar | 20 | Miktar birimi |
| `QUANTITY_INCLUDED` | numeric | 18,6 | İçerdiği miktar |
| `PIECES_INCLUDED` | numeric | 20,0 | İçerdiği adet |
| `REQUIRE_AMOUNT` | char | 1 | Miktar girilmesi zorunlu mu? (`Y`, `N`) |
| `FIXED_AMOUNT` | numeric | 18,2 | Sabit miktar |
| `WEIGHT_UOM_ID` | varchar | 20 | Ağırlık birimi |
| `SHIPPING_WEIGHT` | numeric | 18,6 | Sevkiyat ağırlığı |
| `PRODUCT_WEIGHT` | numeric | 18,6 | Ürün ağırlığı |
| `HEIGHT_UOM_ID` | varchar | 20 | Yükseklik birimi |
| `PRODUCT_HEIGHT` | numeric | 18,6 | Ürün yüksekliği |
| `SHIPPING_HEIGHT` | numeric | 18,6 | Sevkiyat yüksekliği |
| `WIDTH_UOM_ID` | varchar | 20 | Genişlik birimi |
| `PRODUCT_WIDTH` | numeric | 18,6 | Ürün genişliği |
| `SHIPPING_WIDTH` | numeric | 18,6 | Sevkiyat genişliği |
| `DEPTH_UOM_ID` | varchar | 20 | Derinlik birimi |
| `PRODUCT_DEPTH` | numeric | 18,6 | Ürün derinliği |
| `SHIPPING_DEPTH` | numeric | 18,6 | Sevkiyat derinliği |
| `DIAMETER_UOM_ID` | varchar | 20 | Çap birimi |
| `PRODUCT_DIAMETER` | numeric | 18,6 | Ürün çapı |
| `PRODUCT_RATING` | numeric | 18,6 | Verilen puan |
| `RETURNABLE` | char | 1 | İade edilebilir mi? (`Y`, `N`) |
| `TAXABLE` | char | 1 | Vergiye tabi mi? (`Y`, `N`) |
| `CHARGE_SHIPPING` | char | 1 | Kargo ücreti alınır mı? (`Y`, `N`) |
| `INCLUDE_IN_PROMOTIONS` | char | 1 | Kampanyalara dahil mi? (`Y`, `N`) |
| `IS_VIRTUAL` | char | 1 | Varyantlı ana ürün mü? (`Y`, `N`) |
| `IS_VARIANT` | char | 1 | Varyant mı? (`Y`, `N`) |
| `ORIGIN_GEO_ID` | varchar | 20 | Menşe ülke |
| `REQUIREMENT_METHOD_ENUM_ID` | varchar | 20 | İhtiyaç yöntemi |
| `BILL_OF_MATERIAL_LEVEL` | numeric | 20,0 | Ürün ağacı düzeyi |
| `RESERV_MAX_PERSONS` | numeric | 18,6 | En çok kişi sayısı |
| `RESERV2ND_P_P_PERC` | numeric | 18,6 | İkinci kişi için fiyat yüzdesi |
| `RESERV_NTH_P_P_PERC` | numeric | 18,6 | Sonraki kişiler için fiyat yüzdesi |
| `CONFIG_ID` | varchar | 20 | Yapılandırma kodu |
| `CREATED_DATE` | timestamptz |  | Oluşturma tarihi |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Oluşturan kullanıcı |
| `LAST_MODIFIED_DATE` | timestamptz |  | Son değişiklik tarihi |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Son değiştiren kullanıcı |
| `IN_SHIPPING_BOX` | char | 1 | Kendi kutusunda mı sevk edilir? (`Y`, `N`) |
| `ORDER_DECIMAL_QUANTITY` | char | 1 | Ondalıklı miktar sipariş edilebilir mi? (`Y`, `N`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_TYPE_ID` | [`PRODUCT_TYPE`](#product_type) | PRODUCT_TYPE_ID ile eşleşir |
| `PRIMARY_PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](05-kategori.md#product_category) | PRODUCT_CATEGORY_ID ile eşleşir |
| `FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | FACILITY_ID ile eşleşir |
| `QUANTITY_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `WEIGHT_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `HEIGHT_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `WIDTH_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `DEPTH_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `DIAMETER_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `REQUIREMENT_METHOD_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | ENUM_ID ile eşleşir |
| `ORIGIN_GEO_ID` | [`GEO`](23-ortak.md#geo) | GEO_ID ile eşleşir |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |
| `LAST_MODIFIED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |
| `INVENTORY_ITEM_TYPE_ID` | [`INVENTORY_ITEM_TYPE`](08-stok.md#inventory_item_type) | INVENTORY_ITEM_TYPE_ID ile eşleşir |

## PRODUCT_TYPE_ATTR

Ürün türünün ek özellikleri

**Birincil anahtar:** `PRODUCT_TYPE_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_TYPE_ID` | varchar | 20 | Ürün türü |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_TYPE_ID` | [`PRODUCT_TYPE`](#product_type) | PRODUCT_TYPE_ID ile eşleşir |

## PRODUCT_TYPE

Ürün türleri

**Birincil anahtar:** `PRODUCT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `IS_PHYSICAL` | char | 1 | Fiziksel ürün mü? (`Y`, `N`) |
| `IS_DIGITAL` | char | 1 | Dijital ürün mü? (`Y`, `N`) |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## PRODUCT_KEYWORD_NEW

Ürün aramasında kullanılan sözcükler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PRODUCT_ID + KEYWORD + KEYWORD_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `KEYWORD` | varchar | 60 | Anahtar sözcük |
| `RELEVANCY_WEIGHT` | numeric | 20,0 | Arama ağırlığı |
| `STATUS_ID` | varchar | 20 | Durum kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](#product) | PRODUCT_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |

## PRODUCT_CONTENT_TYPE

Ürün içeriği türleri

**Birincil anahtar:** `PRODUCT_CONTENT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_CONTENT_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## PRODUCT_CONTENT

Ürün kaydına bağlı içerikler (belge, görsel, metin)

**Birincil anahtar:** `PRODUCT_ID + CONTENT_ID + PRODUCT_CONTENT_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `CONTENT_ID` | varchar | 20 | İçerik |
| `PRODUCT_CONTENT_TYPE_ID` | varchar | 20 | Ürün içeriği türü |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `PURCHASE_FROM_DATE` | timestamptz |  | Satın alınabildiği ilk tarih |
| `PURCHASE_THRU_DATE` | timestamptz |  | Satın alınabildiği son tarih |
| `USE_COUNT_LIMIT` | numeric | 20,0 | Kullanım sayısı sınırı |
| `USE_TIME` | numeric | 20,0 | Kullanım süresi |
| `USE_TIME_UOM_ID` | varchar | 20 | Kullanım süresi birimi |
| `USE_ROLE_TYPE_ID` | varchar | 20 | Kullanan tarafın rolü |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](#product) | PRODUCT_ID ile eşleşir |
| `CONTENT_ID` | [`CONTENT`](22-icerik.md#content) | CONTENT_ID ile eşleşir |
| `PRODUCT_CONTENT_TYPE_ID` | [`PRODUCT_CONTENT_TYPE`](#product_content_type) | PRODUCT_CONTENT_TYPE_ID ile eşleşir |
| `USE_ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |
| `USE_TIME_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |

## PRODUCT_ATTRIBUTE

Ürün kaydının ek özellikleri

**Birincil anahtar:** `PRODUCT_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |
| `ATTR_TYPE` | varchar | 255 | Özellik türü |
| `ATTR_DESCRIPTION` | varchar | 255 | Özellik açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](#product) | PRODUCT_ID ile eşleşir |

## PRODUCT_ROLE

Ürün ile ilgili kişiler ve rolleri

**Birincil anahtar:** `PRODUCT_ID + PARTY_ID + ROLE_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |
| `COMMENTS` | varchar | 255 | Yorum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |
| `PRODUCT_ID` | [`PRODUCT`](#product) | PRODUCT_ID ile eşleşir |

## PRODUCT_ASSOC

Ürünler arası ilişkiler: varyant, ürün ağacı, yerine geçen, birlikte satılan

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PRODUCT_ID + PRODUCT_ID_TO + PRODUCT_ASSOC_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Ana ürün |
| `PRODUCT_ID_TO` | varchar | 20 | İlişkili ürün veya bileşen |
| `PRODUCT_ASSOC_TYPE_ID` | varchar | 20 | Ürün ilişkisi türü |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |
| `REASON` | varchar | 255 | Neden |
| `QUANTITY` | numeric | 18,6 | Miktar (ürün ağacında bileşen miktarı) |
| `SCRAP_FACTOR` | numeric | 18,6 | Fire oranı (yüzde) |
| `INSTRUCTION` | varchar | 255 | Üretim talimatı |
| `ROUTING_WORK_EFFORT_ID` | varchar | 20 | Rota (operasyon) kaydı |
| `RECURRENCE_INFO_ID` | varchar | 20 | Tekrarlama bilgisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_ASSOC_TYPE_ID` | [`PRODUCT_ASSOC_TYPE`](#product_assoc_type) | PRODUCT_ASSOC_TYPE_ID ile eşleşir |
| `PRODUCT_ID` | [`PRODUCT`](#product) | PRODUCT_ID ile eşleşir |
| `PRODUCT_ID_TO` | [`PRODUCT`](#product) | PRODUCT_ID ile eşleşir |
| `ROUTING_WORK_EFFORT_ID` | [`WORK_EFFORT`](19-is.md#work_effort) | WORK_EFFORT_ID ile eşleşir |
| `RECURRENCE_INFO_ID` | [`RECURRENCE_INFO`](24-sistem.md#recurrence_info) | RECURRENCE_INFO_ID ile eşleşir |

## GOOD_IDENTIFICATION

Ürünün barkod ve diğer kodları

**Birincil anahtar:** `GOOD_IDENTIFICATION_TYPE_ID + PRODUCT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GOOD_IDENTIFICATION_TYPE_ID` | varchar | 20 | Ürün kodu türü |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `ID_VALUE` | varchar | 60 | Kod değeri (barkod, vergi numarası) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `GOOD_IDENTIFICATION_TYPE_ID` | [`GOOD_IDENTIFICATION_TYPE`](#good_identification_type) | GOOD_IDENTIFICATION_TYPE_ID ile eşleşir |
| `PRODUCT_ID` | [`PRODUCT`](#product) | PRODUCT_ID ile eşleşir |

## PRODUCT_CALCULATED_INFO

Ürünün hesaplanan satış ve görüntülenme sayıları

**Birincil anahtar:** `PRODUCT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `TOTAL_QUANTITY_ORDERED` | numeric | 18,6 | Toplam sipariş miktarı |
| `TOTAL_TIMES_VIEWED` | numeric | 20,0 | Toplam görüntülenme |
| `AVERAGE_CUSTOMER_RATING` | numeric | 18,6 | Ortalama müşteri puanı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](#product) | PRODUCT_ID ile eşleşir |

## PRODUCT_GEO

Ürünün satılabildiği bölgeler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PRODUCT_ID + GEO_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `GEO_ID` | varchar | 20 | Bölge |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](#product) | PRODUCT_ID ile eşleşir |
| `GEO_ID` | [`GEO`](23-ortak.md#geo) | GEO_ID ile eşleşir |

## PRODUCT_GL_ACCOUNT

Ürünün muhasebe hesapları

**Birincil anahtar:** `PRODUCT_ID + ORGANIZATION_PARTY_ID + GL_ACCOUNT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Şirketin kodu (muhasebesi tutulan kuruluş) |
| `GL_ACCOUNT_TYPE_ID` | varchar | 20 | Muhasebe hesabı türü |
| `GL_ACCOUNT_ID` | varchar | 20 | Muhasebe hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](#product) | PRODUCT_ID ile eşleşir |
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `GL_ACCOUNT_TYPE_ID` | [`GL_ACCOUNT_TYPE`](16-muhasebe.md#gl_account_type) | GL_ACCOUNT_TYPE_ID ile eşleşir |
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | GL_ACCOUNT_ID ile eşleşir |

## PRODUCT_METER

Üründeki sayaçlar

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PRODUCT_ID + PRODUCT_METER_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `PRODUCT_METER_TYPE_ID` | varchar | 20 | Sayaç türü |
| `METER_NAME` | varchar | 100 | Sayaç adı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](#product) | PRODUCT_ID ile eşleşir |
| `PRODUCT_METER_TYPE_ID` | [`PRODUCT_METER_TYPE`](#product_meter_type) | PRODUCT_METER_TYPE_ID ile eşleşir |

## PRODUCT_MAINT

Ürün için bakım planı

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PRODUCT_ID + PRODUCT_MAINT_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `PRODUCT_MAINT_SEQ_ID` | varchar | 20 | Bakım planı sıra numarası |
| `PRODUCT_MAINT_TYPE_ID` | varchar | 20 | Bakım türü |
| `MAINT_NAME` | varchar | 100 | Bakım adı |
| `INTERVAL_QUANTITY` | numeric | 18,6 | Bakım aralığı |
| `INTERVAL_UOM_ID` | varchar | 20 | Aralığın birimi |
| `REPEAT_COUNT` | numeric | 20,0 | Yineleme sayısı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](#product) | PRODUCT_ID ile eşleşir |
| `PRODUCT_MAINT_TYPE_ID` | [`PRODUCT_MAINT_TYPE`](#product_maint_type) | PRODUCT_MAINT_TYPE_ID ile eşleşir |
| `INTERVAL_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |

## PRODUCT_REVIEW

Müşteri yorumları

**Birincil anahtar:** `PRODUCT_REVIEW_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_REVIEW_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PRODUCT_STORE_ID` | varchar | 20 | Mağaza |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `USER_LOGIN_ID` | varchar | 255 | Kullanıcı |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `POSTED_ANONYMOUS` | char | 1 | Adsız mı yazıldı? (`Y`, `N`) |
| `POSTED_DATE_TIME` | timestamptz |  | Yazılma zamanı |
| `PRODUCT_RATING` | numeric | 18,6 | Verilen puan |
| `PRODUCT_REVIEW` | text |  | Yorum metni |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](07-magaza.md#product_store) | PRODUCT_STORE_ID ile eşleşir |
| `PRODUCT_ID` | [`PRODUCT`](#product) | PRODUCT_ID ile eşleşir |
| `USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |

## PRODUCT_SEARCH_CONSTRAINT

Yapılan ürün aramalarının süzgeçleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PRODUCT_SEARCH_RESULT_ID + CONSTRAINT_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_SEARCH_RESULT_ID` | varchar | 20 | Ürün araması |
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
| `PRODUCT_SEARCH_RESULT_ID` | [`PRODUCT_SEARCH_RESULT`](#product_search_result) | PRODUCT_SEARCH_RESULT_ID ile eşleşir |

## PRODUCT_SEARCH_RESULT

Yapılan ürün aramaları

**Birincil anahtar:** `PRODUCT_SEARCH_RESULT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_SEARCH_RESULT_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `VISIT_ID` | varchar | 20 | Ziyaret |
| `ORDER_BY_NAME` | varchar | 255 | Sıralama alanı |
| `IS_ASCENDING` | char | 1 | Artan sıralama mı? (`Y`, `N`) |
| `NUM_RESULTS` | numeric | 20,0 | Sonuç sayısı |
| `SECONDS_TOTAL` | float8 |  | Geçen süre (saniye) |
| `SEARCH_DATE` | timestamptz |  | Arama tarihi |

## PRODUCT_GROUP_ORDER

Toplu alım kampanyaları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `GROUP_ORDER_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GROUP_ORDER_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `JOB_ID` | varchar | 20 | Arka plan işi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](#product) | PRODUCT_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `JOB_ID` | [`JOB_SANDBOX`](24-sistem.md#job_sandbox) | JOB_ID ile eşleşir |

## VENDOR_PRODUCT

Pazar yerindeki satıcıların ürünleri

**Birincil anahtar:** `PRODUCT_ID + VENDOR_PARTY_ID + PRODUCT_STORE_GROUP_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `VENDOR_PARTY_ID` | varchar | 20 | Satıcı |
| `PRODUCT_STORE_GROUP_ID` | varchar | 20 | Mağaza grubu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](#product) | PRODUCT_ID ile eşleşir |
| `VENDOR_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `PRODUCT_STORE_GROUP_ID` | [`PRODUCT_STORE_GROUP`](07-magaza.md#product_store_group) | PRODUCT_STORE_GROUP_ID ile eşleşir |

## PRODUCT_CONFIG

Yapılandırılabilen ürünün soruları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PRODUCT_ID + CONFIG_ITEM_ID + SEQUENCE_NUM + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `CONFIG_ITEM_ID` | varchar | 20 | Yapılandırma sorusu |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `LONG_DESCRIPTION` | text |  | Uzun açıklama |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `IS_MANDATORY` | char | 1 | Zorunlu mu? (`Y`, `N`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](#product) | PRODUCT_ID ile eşleşir |
| `CONFIG_ITEM_ID` | [`PRODUCT_CONFIG_ITEM`](#product_config_item) | CONFIG_ITEM_ID ile eşleşir |

## PRODUCT_CONFIG_ITEM

Yapılandırma soruları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `CONFIG_ITEM_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONFIG_ITEM_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `CONFIG_ITEM_NAME` | varchar | 100 | Yapılandırma sorusunun adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `LONG_DESCRIPTION` | text |  | Uzun açıklama |
| `IMAGE_URL` | varchar | 2000 | Görsel adresi |

## PRODUCT_CONFIG_OPTION

Yapılandırma seçenekleri

**Birincil anahtar:** `CONFIG_ITEM_ID + CONFIG_OPTION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONFIG_ITEM_ID` | varchar | 20 | Yapılandırma sorusu |
| `CONFIG_OPTION_ID` | varchar | 20 | Yapılandırma seçeneği |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `CONFIG_OPTION_NAME` | varchar | 100 | Yapılandırma seçeneğinin adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONFIG_ITEM_ID` | [`PRODUCT_CONFIG_ITEM`](#product_config_item) | CONFIG_ITEM_ID ile eşleşir |

## PRODUCT_CONFIG_OPTION_IACTN

Birbirini etkileyen yapılandırma seçenekleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `CONFIG_ITEM_ID + CONFIG_OPTION_ID + CONFIG_ITEM_ID_TO + CONFIG_OPTION_ID_TO + SEQUENCE_NUM`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONFIG_ITEM_ID` | varchar | 20 | Yapılandırma sorusu |
| `CONFIG_OPTION_ID` | varchar | 20 | Yapılandırma seçeneği |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONFIG_ITEM_ID` | [`PRODUCT_CONFIG_ITEM`](#product_config_item) | CONFIG_ITEM_ID ile eşleşir |
| `CONFIG_OPTION_ID` | [`PRODUCT_CONFIG_OPTION`](#product_config_option) | CONFIG_ITEM_ID, CONFIG_OPTION_ID birlikte eşleşir |

## PRODUCT_CONFIG_PRODUCT

Seçilen yapılandırmanın içerdiği ürünler

**Birincil anahtar:** `CONFIG_ITEM_ID + CONFIG_OPTION_ID + PRODUCT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONFIG_ITEM_ID` | varchar | 20 | Yapılandırma sorusu |
| `CONFIG_OPTION_ID` | varchar | 20 | Yapılandırma seçeneği |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `QUANTITY` | numeric | 18,6 | Miktar |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONFIG_ITEM_ID` | [`PRODUCT_CONFIG_ITEM`](#product_config_item) | CONFIG_ITEM_ID ile eşleşir |
| `CONFIG_OPTION_ID` | [`PRODUCT_CONFIG_OPTION`](#product_config_option) | CONFIG_ITEM_ID, CONFIG_OPTION_ID birlikte eşleşir |
| `PRODUCT_ID` | [`PRODUCT`](#product) | PRODUCT_ID ile eşleşir |

## PRODUCT_CONFIG_CONFIG

Müşterinin yaptığı yapılandırmalar

**Birincil anahtar:** `CONFIG_ID + CONFIG_ITEM_ID + CONFIG_OPTION_ID + SEQUENCE_NUM`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONFIG_ID` | varchar | 20 | Yapılandırma kodu |
| `CONFIG_ITEM_ID` | varchar | 20 | Yapılandırma sorusu |
| `CONFIG_OPTION_ID` | varchar | 20 | Yapılandırma seçeneği |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONFIG_ITEM_ID` | [`PRODUCT_CONFIG_ITEM`](#product_config_item) | CONFIG_ITEM_ID ile eşleşir |
| `CONFIG_OPTION_ID` | [`PRODUCT_CONFIG_OPTION`](#product_config_option) | CONFIG_ITEM_ID, CONFIG_OPTION_ID birlikte eşleşir |

## PRODUCT_CONFIG_STATS

Yapılandırmaların seçilme sayısı

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `CONFIG_ID + PRODUCT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONFIG_ID` | varchar | 20 | Yapılandırma kodu |
| `PRODUCT_ID` | varchar | 20 | Ürün |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](#product) | PRODUCT_ID ile eşleşir |

## CONFIG_OPTION_PRODUCT_OPTION

Seçenekteki ürünün alt seçenekleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `CONFIG_ID + CONFIG_ITEM_ID + CONFIG_OPTION_ID + SEQUENCE_NUM + PRODUCT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONFIG_ID` | varchar | 20 | Yapılandırma kodu |
| `CONFIG_ITEM_ID` | varchar | 20 | Yapılandırma sorusu |
| `CONFIG_OPTION_ID` | varchar | 20 | Yapılandırma seçeneği |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SEQUENCE_NUM` | [`PRODUCT_CONFIG_CONFIG`](#product_config_config) | CONFIG_ID, CONFIG_ITEM_ID, CONFIG_OPTION_ID, SEQUENCE_NUM birlikte eşleşir |
| `PRODUCT_ID` | [`PRODUCT_CONFIG_PRODUCT`](#product_config_product) | CONFIG_ITEM_ID, CONFIG_OPTION_ID, PRODUCT_ID birlikte eşleşir |

## PROD_CONF_ITEM_CONTENT

Yapılandırma sorusunun içerikleri

**Birincil anahtar:** `CONFIG_ITEM_ID + CONTENT_ID + CONF_ITEM_CONTENT_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONFIG_ITEM_ID` | varchar | 20 | Yapılandırma sorusu |
| `CONTENT_ID` | varchar | 20 | İçerik |
| `CONF_ITEM_CONTENT_TYPE_ID` | varchar | 20 | Tür kodu |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONFIG_ITEM_ID` | [`PRODUCT_CONFIG_ITEM`](#product_config_item) | CONFIG_ITEM_ID ile eşleşir |
| `CONTENT_ID` | [`CONTENT`](22-icerik.md#content) | CONTENT_ID ile eşleşir |
| `CONF_ITEM_CONTENT_TYPE_ID` | [`PROD_CONF_ITEM_CONTENT_TYPE`](#prod_conf_item_content_type) | CONF_ITEM_CONTENT_TYPE_ID ile eşleşir |

## PROD_CONF_ITEM_CONTENT_TYPE

Yapılandırma sorusu içerik türleri

**Birincil anahtar:** `CONF_ITEM_CONTENT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONF_ITEM_CONTENT_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## GOOD_IDENTIFICATION_TYPE

Ürün kodu türleri (EAN, UPC, SKU)

**Birincil anahtar:** `GOOD_IDENTIFICATION_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GOOD_IDENTIFICATION_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## PRODUCT_ASSOC_TYPE

Ürün ilişkisi türleri

**Birincil anahtar:** `PRODUCT_ASSOC_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_ASSOC_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## PRODUCT_METER_TYPE

Sayaç türleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PRODUCT_METER_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_METER_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## PRODUCT_MAINT_TYPE

Bakım türleri

**Birincil anahtar:** `PRODUCT_MAINT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_MAINT_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
