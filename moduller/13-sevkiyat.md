# Sevkiyat ve Mal Kabul Modülü

[← Ana sayfa](../README.md) · 34 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`SHIPMENT`](#shipment) | Sevkiyatlar (giden, gelen, transfer) | 27 |
| [`SHIPMENT_TYPE_ATTR`](#shipment_type_attr) | Sevkiyat türünün ek özellikleri | 3 |
| [`SHIPMENT_TYPE`](#shipment_type) | Sevkiyat türleri | 4 |
| [`SHIPMENT_STATUS`](#shipment_status) | Sevkiyat durum geçmişi | 4 |
| [`SHIPMENT_ATTRIBUTE`](#shipment_attribute) | Sevkiyat kaydının ek özellikleri | 4 |
| [`SHIPMENT_ITEM`](#shipment_item) | Sevkiyat satırları | 5 |
| [`SHIPMENT_ITEM_BILLING`](#shipment_item_billing) | Sevkiyat satırı ile fatura satırı bağlantısı | 4 |
| [`SHIPMENT_ITEM_FEATURE`](#shipment_item_feature) | Sevkiyat satırındaki ürün özellikleri | 3 |
| [`SHIPMENT_RECEIPT`](#shipment_receipt) | Mal kabuller | 16 |
| [`SHIPMENT_PACKAGE`](#shipment_package) | Sevkiyattaki paketler | 11 |
| [`SHIPMENT_PACKAGE_CONTENT`](#shipment_package_content) | Paketin içindekiler | 6 |
| [`SHIPMENT_PACKAGE_ROUTE_SEG`](#shipment_package_route_seg) | Paketin taşıma ve takip bilgileri | 13 |
| [`SHIPMENT_ROUTE_SEGMENT`](#shipment_route_segment) | Sevkiyatın taşıma aşamaları | 26 |
| [`SHIPMENT_CONTACT_MECH`](#shipment_contact_mech) | Sevkiyatın iletişim bilgileri | 3 |
| [`SHIPMENT_COST_ESTIMATE`](#shipment_cost_estimate) | Kargo ücreti hesap kuralları | 14 |
| [`SHIPMENT_TIME_ESTIMATE`](#shipment_time_estimate) | Tahmini taşıma süreleri | 10 |
| [`SHIPMENT_GATEWAY_CONFIG`](#shipment_gateway_config) | Kargo firması bağlantı ayarları | 3 |
| [`SHIPMENT_GATEWAY_CONFIG_TYPE`](#shipment_gateway_config_type) | Kargo bağlantı türleri | 4 |
| [`SHIPMENT_METHOD_TYPE`](#shipment_method_type) | Sevkiyat yöntemleri | 3 |
| [`SHIPMENT_BOX_TYPE`](#shipment_box_type) | Koli türleri | 8 |
| [`CARRIER_SHIPMENT_METHOD`](#carrier_shipment_method) | Taşıyıcının sevkiyat yöntemleri | 5 |
| [`CARRIER_SHIPMENT_BOX_TYPE`](#carrier_shipment_box_type) | Taşıyıcının koli türleri | 2 |
| [`DELIVERY`](#delivery) | Araç seferleri | 11 |
| [`SHIPPING_DOCUMENT`](#shipping_document) | Sevkiyat belgeleri | 5 |
| [`ITEM_ISSUANCE`](#item_issuance) | Siparişe veya işe stok çıkışları | 13 |
| [`ITEM_ISSUANCE_ROLE`](#item_issuance_role) | Stok çıkışı ile ilgili kişiler ve rolleri | 3 |
| [`PICKLIST`](#picklist) | Toplama listeleri | 10 |
| [`PICKLIST_STATUS`](#picklist_status) | Toplama listesi durum geçmişi | 5 |
| [`PICKLIST_ROLE`](#picklist_role) | Toplama listesi ile ilgili kişiler ve rolleri | 7 |
| [`PICKLIST_BIN`](#picklist_bin) | Toplama listesindeki kutular | 5 |
| [`PICKLIST_ITEM`](#picklist_item) | Toplama listesi satırları | 7 |
| [`REJECTION_REASON`](#rejection_reason) | Mal kabul ret nedenleri | 2 |
| [`SHIPMENT_RECEIPT_ROLE`](#shipment_receipt_role) | Mal kabulle ilgili kişiler ve rolleri | 3 |
| [`SHIPMENT_CONTACT_MECH_TYPE`](#shipment_contact_mech_type) | Sevkiyat iletişim bilgisi türleri | 2 |

## SHIPMENT

Sevkiyatlar (giden, gelen, transfer)

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `SHIPMENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SHIPMENT_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `SHIPMENT_TYPE_ID` | varchar | 20 | Sevkiyat türü |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `PRIMARY_ORDER_ID` | varchar | 20 | Asıl sipariş |
| `PRIMARY_RETURN_ID` | varchar | 20 | Asıl iade |
| `PRIMARY_SHIP_GROUP_SEQ_ID` | varchar | 20 | Asıl sevkiyat grubu |
| `PICKLIST_BIN_ID` | varchar | 20 | Toplama kutusu |
| `ESTIMATED_READY_DATE` | timestamptz |  | Tahmini hazır olma tarihi |
| `ESTIMATED_SHIP_DATE` | timestamptz |  | Tahmini sevk tarihi |
| `ESTIMATED_ARRIVAL_DATE` | timestamptz |  | Tahmini varış tarihi |
| `LATEST_CANCEL_DATE` | timestamptz |  | Son iptal tarihi |
| `ESTIMATED_SHIP_COST` | numeric | 18,2 | Tahmini kargo ücreti |
| `CURRENCY_UOM_ID` | varchar | 20 | Para birimi |
| `HANDLING_INSTRUCTIONS` | varchar | 255 | Taşıma talimatı |
| `ORIGIN_FACILITY_ID` | varchar | 20 | Çıkış tesisi |
| `DESTINATION_FACILITY_ID` | varchar | 20 | Varış tesisi |
| `ORIGIN_CONTACT_MECH_ID` | varchar | 20 | Çıkış adresi |
| `ORIGIN_TELECOM_NUMBER_ID` | varchar | 20 | Çıkış telefonu |
| `DESTINATION_CONTACT_MECH_ID` | varchar | 20 | Varış adresi |
| `DESTINATION_TELECOM_NUMBER_ID` | varchar | 20 | Varış telefonu |
| `PARTY_ID_TO` | varchar | 20 | İlişkinin ikinci tarafı |
| `PARTY_ID_FROM` | varchar | 20 | İlişkinin ilk tarafı |
| `ADDITIONAL_SHIPPING_CHARGE` | numeric | 18,2 | Ek kargo ücreti |
| `CREATED_DATE` | timestamptz |  | Oluşturma tarihi |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Oluşturan kullanıcı |
| `LAST_MODIFIED_DATE` | timestamptz |  | Son değişiklik tarihi |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SHIPMENT_TYPE_ID` | [`SHIPMENT_TYPE`](#shipment_type) | SHIPMENT_TYPE_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `ORIGIN_FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | FACILITY_ID ile eşleşir |
| `DESTINATION_FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | FACILITY_ID ile eşleşir |
| `ORIGIN_CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | CONTACT_MECH_ID ile eşleşir |
| `DESTINATION_CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | CONTACT_MECH_ID ile eşleşir |
| `ORIGIN_CONTACT_MECH_ID` | [`POSTAL_ADDRESS`](02-iletisim.md#postal_address) | CONTACT_MECH_ID ile eşleşir |
| `ORIGIN_TELECOM_NUMBER_ID` | [`TELECOM_NUMBER`](02-iletisim.md#telecom_number) | CONTACT_MECH_ID ile eşleşir |
| `DESTINATION_CONTACT_MECH_ID` | [`POSTAL_ADDRESS`](02-iletisim.md#postal_address) | CONTACT_MECH_ID ile eşleşir |
| `DESTINATION_TELECOM_NUMBER_ID` | [`TELECOM_NUMBER`](02-iletisim.md#telecom_number) | CONTACT_MECH_ID ile eşleşir |
| `PRIMARY_ORDER_ID` | [`ORDER_HEADER`](10-siparis.md#order_header) | ORDER_ID ile eşleşir |
| `PRIMARY_RETURN_ID` | [`RETURN_HEADER`](12-iade.md#return_header) | RETURN_ID ile eşleşir |
| `PICKLIST_BIN_ID` | [`PICKLIST_BIN`](#picklist_bin) | PICKLIST_BIN_ID ile eşleşir |
| `PRIMARY_SHIP_GROUP_SEQ_ID` | [`ORDER_ITEM_SHIP_GROUP`](10-siparis.md#order_item_ship_group) | PRIMARY_ORDER_ID, PRIMARY_SHIP_GROUP_SEQ_ID birlikte eşleşir |
| `PARTY_ID_TO` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `PARTY_ID_TO` | [`PERSON`](01-kisi.md#person) | PARTY_ID ile eşleşir |
| `PARTY_ID_TO` | [`PARTY_GROUP`](01-kisi.md#party_group) | PARTY_ID ile eşleşir |
| `PARTY_ID_FROM` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `PARTY_ID_FROM` | [`PERSON`](01-kisi.md#person) | PARTY_ID ile eşleşir |
| `PARTY_ID_FROM` | [`PARTY_GROUP`](01-kisi.md#party_group) | PARTY_ID ile eşleşir |

## SHIPMENT_TYPE_ATTR

Sevkiyat türünün ek özellikleri

**Birincil anahtar:** `SHIPMENT_TYPE_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SHIPMENT_TYPE_ID` | varchar | 20 | Sevkiyat türü |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SHIPMENT_TYPE_ID` | [`SHIPMENT_TYPE`](#shipment_type) | SHIPMENT_TYPE_ID ile eşleşir |

## SHIPMENT_TYPE

Sevkiyat türleri

**Birincil anahtar:** `SHIPMENT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SHIPMENT_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## SHIPMENT_STATUS

Sevkiyat durum geçmişi

**Birincil anahtar:** `STATUS_ID + SHIPMENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `SHIPMENT_ID` | varchar | 20 | Sevkiyat |
| `STATUS_DATE` | timestamptz |  | Durum tarihi |
| `CHANGE_BY_USER_LOGIN_ID` | varchar | 255 | Değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `SHIPMENT_ID` | [`SHIPMENT`](#shipment) | SHIPMENT_ID ile eşleşir |
| `CHANGE_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |

## SHIPMENT_ATTRIBUTE

Sevkiyat kaydının ek özellikleri

**Birincil anahtar:** `SHIPMENT_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SHIPMENT_ID` | varchar | 20 | Sevkiyat |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |
| `ATTR_DESCRIPTION` | varchar | 255 | Özellik açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SHIPMENT_ID` | [`SHIPMENT`](#shipment) | SHIPMENT_ID ile eşleşir |

## SHIPMENT_ITEM

Sevkiyat satırları

**Birincil anahtar:** `SHIPMENT_ID + SHIPMENT_ITEM_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SHIPMENT_ID` | varchar | 20 | Sevkiyat |
| `SHIPMENT_ITEM_SEQ_ID` | varchar | 20 | Sevkiyat satır numarası |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `QUANTITY` | numeric | 18,6 | Miktar |
| `SHIPMENT_CONTENT_DESCRIPTION` | varchar | 255 | İçerik açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SHIPMENT_ID` | [`SHIPMENT`](#shipment) | SHIPMENT_ID ile eşleşir |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |

## SHIPMENT_ITEM_BILLING

Sevkiyat satırı ile fatura satırı bağlantısı

**Birincil anahtar:** `SHIPMENT_ID + SHIPMENT_ITEM_SEQ_ID + INVOICE_ID + INVOICE_ITEM_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SHIPMENT_ID` | varchar | 20 | Sevkiyat |
| `SHIPMENT_ITEM_SEQ_ID` | varchar | 20 | Sevkiyat satır numarası |
| `INVOICE_ID` | varchar | 20 | Fatura |
| `INVOICE_ITEM_SEQ_ID` | varchar | 20 | Fatura satır numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SHIPMENT_ID` | [`SHIPMENT`](#shipment) | SHIPMENT_ID ile eşleşir |
| `SHIPMENT_ITEM_SEQ_ID` | [`SHIPMENT_ITEM`](#shipment_item) | SHIPMENT_ID, SHIPMENT_ITEM_SEQ_ID birlikte eşleşir |
| `INVOICE_ID` | [`INVOICE`](14-fatura.md#invoice) | INVOICE_ID ile eşleşir |
| `INVOICE_ITEM_SEQ_ID` | [`INVOICE_ITEM`](14-fatura.md#invoice_item) | INVOICE_ID, INVOICE_ITEM_SEQ_ID birlikte eşleşir |

## SHIPMENT_ITEM_FEATURE

Sevkiyat satırındaki ürün özellikleri

**Birincil anahtar:** `SHIPMENT_ID + SHIPMENT_ITEM_SEQ_ID + PRODUCT_FEATURE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SHIPMENT_ID` | varchar | 20 | Sevkiyat |
| `SHIPMENT_ITEM_SEQ_ID` | varchar | 20 | Sevkiyat satır numarası |
| `PRODUCT_FEATURE_ID` | varchar | 20 | Ürün özelliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SHIPMENT_ID` | [`SHIPMENT`](#shipment) | SHIPMENT_ID ile eşleşir |
| `SHIPMENT_ITEM_SEQ_ID` | [`SHIPMENT_ITEM`](#shipment_item) | SHIPMENT_ID, SHIPMENT_ITEM_SEQ_ID birlikte eşleşir |
| `PRODUCT_FEATURE_ID` | [`PRODUCT_FEATURE`](05-kategori.md#product_feature) | PRODUCT_FEATURE_ID ile eşleşir |

## SHIPMENT_RECEIPT

Mal kabuller

**Birincil anahtar:** `RECEIPT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RECEIPT_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `INVENTORY_ITEM_ID` | varchar | 20 | Stok kaydı |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `SHIPMENT_ID` | varchar | 20 | Sevkiyat |
| `SHIPMENT_ITEM_SEQ_ID` | varchar | 20 | Sevkiyat satır numarası |
| `SHIPMENT_PACKAGE_SEQ_ID` | varchar | 20 | Paket numarası |
| `ORDER_ID` | varchar | 20 | Sipariş |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Sipariş satır numarası |
| `RETURN_ID` | varchar | 20 | İade |
| `RETURN_ITEM_SEQ_ID` | varchar | 20 | İade satır numarası |
| `REJECTION_ID` | varchar | 20 | Ret nedeni |
| `RECEIVED_BY_USER_LOGIN_ID` | varchar | 255 | Teslim alan kullanıcı |
| `DATETIME_RECEIVED` | timestamptz |  | Teslim alma zamanı |
| `ITEM_DESCRIPTION` | varchar | 255 | Satır açıklaması |
| `QUANTITY_ACCEPTED` | numeric | 18,6 | Kabul edilen miktar |
| `QUANTITY_REJECTED` | numeric | 18,6 | Reddedilen miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`INVENTORY_ITEM`](08-stok.md#inventory_item) | INVENTORY_ITEM_ID ile eşleşir |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `SHIPMENT_PACKAGE_SEQ_ID` | [`SHIPMENT_PACKAGE`](#shipment_package) | SHIPMENT_ID, SHIPMENT_PACKAGE_SEQ_ID birlikte eşleşir |
| `ORDER_ID` | [`ORDER_HEADER`](10-siparis.md#order_header) | ORDER_ID ile eşleşir |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](10-siparis.md#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID birlikte eşleşir |
| `REJECTION_ID` | [`REJECTION_REASON`](#rejection_reason) | REJECTION_ID ile eşleşir |
| `RECEIVED_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |
| `SHIPMENT_ID` | [`SHIPMENT`](#shipment) | SHIPMENT_ID ile eşleşir |
| `SHIPMENT_ITEM_SEQ_ID` | [`SHIPMENT_ITEM`](#shipment_item) | SHIPMENT_ID, SHIPMENT_ITEM_SEQ_ID birlikte eşleşir |
| `RETURN_ITEM_SEQ_ID` | [`RETURN_ITEM`](12-iade.md#return_item) | RETURN_ID, RETURN_ITEM_SEQ_ID birlikte eşleşir |

## SHIPMENT_PACKAGE

Sevkiyattaki paketler

**Birincil anahtar:** `SHIPMENT_ID + SHIPMENT_PACKAGE_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SHIPMENT_ID` | varchar | 20 | Sevkiyat |
| `SHIPMENT_PACKAGE_SEQ_ID` | varchar | 20 | Paket numarası |
| `SHIPMENT_BOX_TYPE_ID` | varchar | 20 | Koli türü |
| `DATE_CREATED` | timestamptz |  | Oluşturma tarihi |
| `BOX_LENGTH` | numeric | 18,6 | Koli uzunluğu |
| `BOX_HEIGHT` | numeric | 18,6 | Koli yüksekliği |
| `BOX_WIDTH` | numeric | 18,6 | Koli genişliği |
| `DIMENSION_UOM_ID` | varchar | 20 | Boyut birimi |
| `WEIGHT` | numeric | 18,6 | Ağırlık |
| `WEIGHT_UOM_ID` | varchar | 20 | Ağırlık birimi |
| `INSURED_VALUE` | numeric | 18,2 | Sigortalı değer |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SHIPMENT_ID` | [`SHIPMENT`](#shipment) | SHIPMENT_ID ile eşleşir |
| `SHIPMENT_BOX_TYPE_ID` | [`SHIPMENT_BOX_TYPE`](#shipment_box_type) | SHIPMENT_BOX_TYPE_ID ile eşleşir |
| `DIMENSION_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `WEIGHT_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |

## SHIPMENT_PACKAGE_CONTENT

Paketin içindekiler

**Birincil anahtar:** `SHIPMENT_ID + SHIPMENT_PACKAGE_SEQ_ID + SHIPMENT_ITEM_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SHIPMENT_ID` | varchar | 20 | Sevkiyat |
| `SHIPMENT_PACKAGE_SEQ_ID` | varchar | 20 | Paket numarası |
| `SHIPMENT_ITEM_SEQ_ID` | varchar | 20 | Sevkiyat satır numarası |
| `QUANTITY` | numeric | 18,6 | Miktar |
| `SUB_PRODUCT_ID` | varchar | 20 | Alt ürün |
| `SUB_PRODUCT_QUANTITY` | numeric | 18,6 | Alt ürün miktarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SHIPMENT_PACKAGE_SEQ_ID` | [`SHIPMENT_PACKAGE`](#shipment_package) | SHIPMENT_ID, SHIPMENT_PACKAGE_SEQ_ID birlikte eşleşir |
| `SHIPMENT_ID` | [`SHIPMENT`](#shipment) | SHIPMENT_ID ile eşleşir |
| `SHIPMENT_ITEM_SEQ_ID` | [`SHIPMENT_ITEM`](#shipment_item) | SHIPMENT_ID, SHIPMENT_ITEM_SEQ_ID birlikte eşleşir |
| `SUB_PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |

## SHIPMENT_PACKAGE_ROUTE_SEG

Paketin taşıma ve takip bilgileri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `SHIPMENT_ID + SHIPMENT_PACKAGE_SEQ_ID + SHIPMENT_ROUTE_SEGMENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SHIPMENT_ID` | varchar | 20 | Sevkiyat |
| `SHIPMENT_PACKAGE_SEQ_ID` | varchar | 20 | Paket numarası |
| `SHIPMENT_ROUTE_SEGMENT_ID` | varchar | 20 | Taşıma aşaması numarası |
| `TRACKING_CODE` | varchar | 60 | Kargo takip numarası |
| `BOX_NUMBER` | varchar | 60 | Koli numarası |
| `LABEL_IMAGE` | bytea |  | Kargo etiketi görseli |
| `LABEL_PRINTED` | char | 1 | Etiket basıldı mı? (`Y`, `N`) |
| `PACKAGE_TRANSPORT_COST` | numeric | 18,2 | Paketin taşıma ücreti |
| `PACKAGE_SERVICE_COST` | numeric | 18,2 | Paketin hizmet ücreti |
| `PACKAGE_OTHER_COST` | numeric | 18,2 | Paketin diğer ücretleri |
| `COD_AMOUNT` | numeric | 18,2 | Kapıda ödeme tutarı |
| `INSURED_AMOUNT` | numeric | 18,2 | Sigorta tutarı |
| `CURRENCY_UOM_ID` | varchar | 20 | Para birimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SHIPMENT_PACKAGE_SEQ_ID` | [`SHIPMENT_PACKAGE`](#shipment_package) | SHIPMENT_ID, SHIPMENT_PACKAGE_SEQ_ID birlikte eşleşir |
| `SHIPMENT_ID` | [`SHIPMENT`](#shipment) | SHIPMENT_ID ile eşleşir |
| `SHIPMENT_ROUTE_SEGMENT_ID` | [`SHIPMENT_ROUTE_SEGMENT`](#shipment_route_segment) | SHIPMENT_ID, SHIPMENT_ROUTE_SEGMENT_ID birlikte eşleşir |
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |

## SHIPMENT_ROUTE_SEGMENT

Sevkiyatın taşıma aşamaları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `SHIPMENT_ID + SHIPMENT_ROUTE_SEGMENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SHIPMENT_ID` | varchar | 20 | Sevkiyat |
| `SHIPMENT_ROUTE_SEGMENT_ID` | varchar | 20 | Taşıma aşaması numarası |
| `DELIVERY_ID` | varchar | 20 | Araç seferi |
| `ORIGIN_FACILITY_ID` | varchar | 20 | Çıkış tesisi |
| `DEST_FACILITY_ID` | varchar | 20 | Varış tesisi |
| `ORIGIN_CONTACT_MECH_ID` | varchar | 20 | Çıkış adresi |
| `ORIGIN_TELECOM_NUMBER_ID` | varchar | 20 | Çıkış telefonu |
| `DEST_CONTACT_MECH_ID` | varchar | 20 | Varış adresi |
| `DEST_TELECOM_NUMBER_ID` | varchar | 20 | Varış telefonu |
| `CARRIER_PARTY_ID` | varchar | 20 | Taşıyıcı |
| `SHIPMENT_METHOD_TYPE_ID` | varchar | 20 | Sevkiyat yöntemi |
| `CARRIER_SERVICE_STATUS_ID` | varchar | 20 | Taşıyıcı servis durumu |
| `BILLING_WEIGHT` | numeric | 18,6 | Ücrete esas ağırlık |
| `BILLING_WEIGHT_UOM_ID` | varchar | 20 | Ücrete esas ağırlık (birim) |
| `ACTUAL_TRANSPORT_COST` | numeric | 18,2 | Gerçekleşen taşıma ücreti |
| `ACTUAL_SERVICE_COST` | numeric | 18,2 | Gerçekleşen hizmet ücreti |
| `ACTUAL_OTHER_COST` | numeric | 18,2 | Gerçekleşen diğer ücretler |
| `ACTUAL_COST` | numeric | 18,2 | Gerçekleşen maliyet |
| `CURRENCY_UOM_ID` | varchar | 20 | Para birimi |
| `ACTUAL_START_DATE` | timestamptz |  | Gerçekleşen başlangıç |
| `ACTUAL_ARRIVAL_DATE` | timestamptz |  | Gerçekleşen varış tarihi |
| `ESTIMATED_START_DATE` | timestamptz |  | Planlanan başlangıç |
| `ESTIMATED_ARRIVAL_DATE` | timestamptz |  | Tahmini varış tarihi |
| `TRACKING_ID_NUMBER` | varchar | 60 | Kargo takip numarası |
| `UPDATED_BY_USER_LOGIN_ID` | varchar | 255 | Güncelleyen kullanıcı |
| `LAST_UPDATED_DATE` | timestamptz |  | Son güncelleme tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SHIPMENT_ID` | [`SHIPMENT`](#shipment) | SHIPMENT_ID ile eşleşir |
| `DELIVERY_ID` | [`DELIVERY`](#delivery) | DELIVERY_ID ile eşleşir |
| `CARRIER_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `CARRIER_PARTY_ID` | [`PERSON`](01-kisi.md#person) | PARTY_ID ile eşleşir |
| `CARRIER_PARTY_ID` | [`PARTY_GROUP`](01-kisi.md#party_group) | PARTY_ID ile eşleşir |
| `SHIPMENT_METHOD_TYPE_ID` | [`SHIPMENT_METHOD_TYPE`](#shipment_method_type) | SHIPMENT_METHOD_TYPE_ID ile eşleşir |
| `ORIGIN_FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | FACILITY_ID ile eşleşir |
| `DEST_FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | FACILITY_ID ile eşleşir |
| `ORIGIN_CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | CONTACT_MECH_ID ile eşleşir |
| `DEST_CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | CONTACT_MECH_ID ile eşleşir |
| `ORIGIN_CONTACT_MECH_ID` | [`POSTAL_ADDRESS`](02-iletisim.md#postal_address) | CONTACT_MECH_ID ile eşleşir |
| `ORIGIN_TELECOM_NUMBER_ID` | [`TELECOM_NUMBER`](02-iletisim.md#telecom_number) | CONTACT_MECH_ID ile eşleşir |
| `DEST_CONTACT_MECH_ID` | [`POSTAL_ADDRESS`](02-iletisim.md#postal_address) | CONTACT_MECH_ID ile eşleşir |
| `DEST_TELECOM_NUMBER_ID` | [`TELECOM_NUMBER`](02-iletisim.md#telecom_number) | CONTACT_MECH_ID ile eşleşir |
| `CARRIER_SERVICE_STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `BILLING_WEIGHT_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |

## SHIPMENT_CONTACT_MECH

Sevkiyatın iletişim bilgileri

**Birincil anahtar:** `SHIPMENT_ID + SHIPMENT_CONTACT_MECH_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SHIPMENT_ID` | varchar | 20 | Sevkiyat |
| `SHIPMENT_CONTACT_MECH_TYPE_ID` | varchar | 20 | Tür kodu |
| `CONTACT_MECH_ID` | varchar | 20 | İletişim bilgisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SHIPMENT_ID` | [`SHIPMENT`](#shipment) | SHIPMENT_ID ile eşleşir |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | CONTACT_MECH_ID ile eşleşir |
| `SHIPMENT_CONTACT_MECH_TYPE_ID` | [`SHIPMENT_CONTACT_MECH_TYPE`](#shipment_contact_mech_type) | SHIPMENT_CONTACT_MECH_TYPE_ID ile eşleşir |

## SHIPMENT_COST_ESTIMATE

Kargo ücreti hesap kuralları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `SHIPMENT_COST_ESTIMATE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SHIPMENT_COST_ESTIMATE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `SHIPMENT_METHOD_TYPE_ID` | varchar | 20 | Sevkiyat yöntemi |
| `CARRIER_PARTY_ID` | varchar | 20 | Taşıyıcı |
| `CARRIER_ROLE_TYPE_ID` | varchar | 20 | Taşıyıcının rolü |
| `PRODUCT_STORE_ID` | varchar | 20 | Mağaza |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `GEO_ID_TO` | varchar | 20 | İkinci bölge |
| `GEO_ID_FROM` | varchar | 20 | Çıkış bölgesi |
| `WEIGHT_UOM_ID` | varchar | 20 | Ağırlık birimi |
| `QUANTITY_BREAK_ID` | varchar | 20 | Miktar kademesi |
| `QUANTITY_UOM_ID` | varchar | 20 | Miktar birimi |
| `PRICE_UOM_ID` | varchar | 20 | Fiyatın para birimi |
| `PRODUCT_FEATURE_GROUP_ID` | varchar | 20 | Özellik grubu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CARRIER_ROLE_TYPE_ID` | [`CARRIER_SHIPMENT_METHOD`](#carrier_shipment_method) | SHIPMENT_METHOD_TYPE_ID, CARRIER_PARTY_ID, CARRIER_ROLE_TYPE_ID birlikte eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |
| `WEIGHT_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `QUANTITY_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `PRICE_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `GEO_ID_TO` | [`GEO`](23-ortak.md#geo) | GEO_ID ile eşleşir |
| `GEO_ID_FROM` | [`GEO`](23-ortak.md#geo) | GEO_ID ile eşleşir |
| `QUANTITY_BREAK_ID` | [`QUANTITY_BREAK`](06-fiyat.md#quantity_break) | QUANTITY_BREAK_ID ile eşleşir |

## SHIPMENT_TIME_ESTIMATE

Tahmini taşıma süreleri

**Birincil anahtar:** `SHIPMENT_METHOD_TYPE_ID + PARTY_ID + ROLE_TYPE_ID + GEO_ID_TO + GEO_ID_FROM + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SHIPMENT_METHOD_TYPE_ID` | varchar | 20 | Sevkiyat yöntemi |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `GEO_ID_TO` | varchar | 20 | İkinci bölge |
| `GEO_ID_FROM` | varchar | 20 | Çıkış bölgesi |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `LEAD_TIME` | numeric | 18,6 | Teslim süresi |
| `LEAD_TIME_UOM_ID` | varchar | 20 | Teslim süresi (birim) |
| `SEQUENCE_NUMBER` | numeric | 20,0 | Sıra numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ROLE_TYPE_ID` | [`CARRIER_SHIPMENT_METHOD`](#carrier_shipment_method) | SHIPMENT_METHOD_TYPE_ID, PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |
| `GEO_ID_TO` | [`GEO`](23-ortak.md#geo) | GEO_ID ile eşleşir |
| `GEO_ID_FROM` | [`GEO`](23-ortak.md#geo) | GEO_ID ile eşleşir |
| `LEAD_TIME_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |

## SHIPMENT_GATEWAY_CONFIG

Kargo firması bağlantı ayarları

**Birincil anahtar:** `SHIPMENT_GATEWAY_CONFIG_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SHIPMENT_GATEWAY_CONFIG_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `SHIPMENT_GATEWAY_CONF_TYPE_ID` | varchar | 20 | Tür kodu |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SHIPMENT_GATEWAY_CONF_TYPE_ID` | [`SHIPMENT_GATEWAY_CONFIG_TYPE`](#shipment_gateway_config_type) | SHIPMENT_GATEWAY_CONF_TYPE_ID ile eşleşir |

## SHIPMENT_GATEWAY_CONFIG_TYPE

Kargo bağlantı türleri

**Birincil anahtar:** `SHIPMENT_GATEWAY_CONF_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SHIPMENT_GATEWAY_CONF_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## SHIPMENT_METHOD_TYPE

Sevkiyat yöntemleri

**Birincil anahtar:** `SHIPMENT_METHOD_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SHIPMENT_METHOD_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |

## SHIPMENT_BOX_TYPE

Koli türleri

**Birincil anahtar:** `SHIPMENT_BOX_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SHIPMENT_BOX_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `DIMENSION_UOM_ID` | varchar | 20 | Boyut birimi |
| `BOX_LENGTH` | numeric | 18,6 | Koli uzunluğu |
| `BOX_WIDTH` | numeric | 18,6 | Koli genişliği |
| `BOX_HEIGHT` | numeric | 18,6 | Koli yüksekliği |
| `WEIGHT_UOM_ID` | varchar | 20 | Ağırlık birimi |
| `BOX_WEIGHT` | numeric | 18,6 | Koli ağırlığı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DIMENSION_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `WEIGHT_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |

## CARRIER_SHIPMENT_METHOD

Taşıyıcının sevkiyat yöntemleri

**Birincil anahtar:** `SHIPMENT_METHOD_TYPE_ID + PARTY_ID + ROLE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SHIPMENT_METHOD_TYPE_ID` | varchar | 20 | Sevkiyat yöntemi |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `SEQUENCE_NUMBER` | numeric | 20,0 | Sıra numarası |
| `CARRIER_SERVICE_CODE` | varchar | 60 | Taşıyıcının servis kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SHIPMENT_METHOD_TYPE_ID` | [`SHIPMENT_METHOD_TYPE`](#shipment_method_type) | SHIPMENT_METHOD_TYPE_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |

## CARRIER_SHIPMENT_BOX_TYPE

Taşıyıcının koli türleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `SHIPMENT_BOX_TYPE_ID + PARTY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SHIPMENT_BOX_TYPE_ID` | varchar | 20 | Koli türü |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SHIPMENT_BOX_TYPE_ID` | [`SHIPMENT_BOX_TYPE`](#shipment_box_type) | SHIPMENT_BOX_TYPE_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |

## DELIVERY

Araç seferleri

**Birincil anahtar:** `DELIVERY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DELIVERY_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `ORIGIN_FACILITY_ID` | varchar | 20 | Çıkış tesisi |
| `DEST_FACILITY_ID` | varchar | 20 | Varış tesisi |
| `ACTUAL_START_DATE` | timestamptz |  | Gerçekleşen başlangıç |
| `ACTUAL_ARRIVAL_DATE` | timestamptz |  | Gerçekleşen varış tarihi |
| `ESTIMATED_START_DATE` | timestamptz |  | Planlanan başlangıç |
| `ESTIMATED_ARRIVAL_DATE` | timestamptz |  | Tahmini varış tarihi |
| `FIXED_ASSET_ID` | varchar | 20 | Duran varlık |
| `START_MILEAGE` | numeric | 18,6 | Çıkış kilometresi |
| `END_MILEAGE` | numeric | 18,6 | Varış kilometresi |
| `FUEL_USED` | numeric | 18,6 | Kullanılan yakıt |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](17-varlik.md#fixed_asset) | FIXED_ASSET_ID ile eşleşir |
| `ORIGIN_FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | FACILITY_ID ile eşleşir |
| `DEST_FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | FACILITY_ID ile eşleşir |

## SHIPPING_DOCUMENT

Sevkiyat belgeleri

**Birincil anahtar:** `DOCUMENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DOCUMENT_ID` | varchar | 20 | Belge |
| `SHIPMENT_ID` | varchar | 20 | Sevkiyat |
| `SHIPMENT_ITEM_SEQ_ID` | varchar | 20 | Sevkiyat satır numarası |
| `SHIPMENT_PACKAGE_SEQ_ID` | varchar | 20 | Paket numarası |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DOCUMENT_ID` | [`DOCUMENT`](22-icerik.md#document) | DOCUMENT_ID ile eşleşir |
| `SHIPMENT_ITEM_SEQ_ID` | [`SHIPMENT_ITEM`](#shipment_item) | SHIPMENT_ID, SHIPMENT_ITEM_SEQ_ID birlikte eşleşir |
| `SHIPMENT_PACKAGE_SEQ_ID` | [`SHIPMENT_PACKAGE`](#shipment_package) | SHIPMENT_ID, SHIPMENT_PACKAGE_SEQ_ID birlikte eşleşir |

## ITEM_ISSUANCE

Siparişe veya işe stok çıkışları

**Birincil anahtar:** `ITEM_ISSUANCE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ITEM_ISSUANCE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `ORDER_ID` | varchar | 20 | Sipariş |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Sipariş satır numarası |
| `SHIP_GROUP_SEQ_ID` | varchar | 20 | Sevkiyat grubu numarası |
| `INVENTORY_ITEM_ID` | varchar | 20 | Stok kaydı |
| `SHIPMENT_ID` | varchar | 20 | Sevkiyat |
| `SHIPMENT_ITEM_SEQ_ID` | varchar | 20 | Sevkiyat satır numarası |
| `FIXED_ASSET_ID` | varchar | 20 | Duran varlık |
| `MAINT_HIST_SEQ_ID` | varchar | 20 | Bakım numarası |
| `ISSUED_DATE_TIME` | timestamptz |  | Çıkış zamanı |
| `ISSUED_BY_USER_LOGIN_ID` | varchar | 255 | Çıkışı yapan kullanıcı |
| `QUANTITY` | numeric | 18,6 | Miktar |
| `CANCEL_QUANTITY` | numeric | 18,6 | İptal edilen miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`INVENTORY_ITEM`](08-stok.md#inventory_item) | INVENTORY_ITEM_ID ile eşleşir |
| `INVENTORY_ITEM_ID` | [`ORDER_ITEM_SHIP_GRP_INV_RES`](10-siparis.md#order_item_ship_grp_inv_res) | ORDER_ID, ORDER_ITEM_SEQ_ID, SHIP_GROUP_SEQ_ID, INVENTORY_ITEM_ID birlikte eşleşir |
| `SHIPMENT_ID` | [`SHIPMENT`](#shipment) | SHIPMENT_ID ile eşleşir |
| `SHIPMENT_ITEM_SEQ_ID` | [`SHIPMENT_ITEM`](#shipment_item) | SHIPMENT_ID, SHIPMENT_ITEM_SEQ_ID birlikte eşleşir |
| `MAINT_HIST_SEQ_ID` | [`FIXED_ASSET_MAINT`](17-varlik.md#fixed_asset_maint) | FIXED_ASSET_ID, MAINT_HIST_SEQ_ID birlikte eşleşir |
| `ORDER_ID` | [`ORDER_HEADER`](10-siparis.md#order_header) | ORDER_ID ile eşleşir |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](10-siparis.md#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID birlikte eşleşir |
| `ISSUED_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |

## ITEM_ISSUANCE_ROLE

Stok çıkışı ile ilgili kişiler ve rolleri

**Birincil anahtar:** `ITEM_ISSUANCE_ID + PARTY_ID + ROLE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ITEM_ISSUANCE_ID` | varchar | 20 | Stok çıkışı |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ITEM_ISSUANCE_ID` | [`ITEM_ISSUANCE`](#item_issuance) | ITEM_ISSUANCE_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |

## PICKLIST

Toplama listeleri

**Birincil anahtar:** `PICKLIST_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PICKLIST_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `FACILITY_ID` | varchar | 20 | Tesis |
| `SHIPMENT_METHOD_TYPE_ID` | varchar | 20 | Sevkiyat yöntemi |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `PICKLIST_DATE` | timestamptz |  | Toplama tarihi |
| `CREATED_DATE` | timestamptz |  | Oluşturma tarihi |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Oluşturan kullanıcı |
| `LAST_MODIFIED_DATE` | timestamptz |  | Son değişiklik tarihi |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | FACILITY_ID ile eşleşir |
| `SHIPMENT_METHOD_TYPE_ID` | [`SHIPMENT_METHOD_TYPE`](#shipment_method_type) | SHIPMENT_METHOD_TYPE_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |

## PICKLIST_STATUS

Toplama listesi durum geçmişi

**Birincil anahtar:** `PICKLIST_ID + STATUS_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PICKLIST_ID` | varchar | 20 | Toplama listesi |
| `STATUS_DATE` | timestamptz |  | Durum tarihi |
| `CHANGE_BY_USER_LOGIN_ID` | varchar | 255 | Değiştiren kullanıcı |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `STATUS_ID_TO` | varchar | 20 | Yeni durum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PICKLIST_ID` | [`PICKLIST`](#picklist) | PICKLIST_ID ile eşleşir |
| `CHANGE_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `STATUS_ID_TO` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |

## PICKLIST_ROLE

Toplama listesi ile ilgili kişiler ve rolleri

**Birincil anahtar:** `PICKLIST_ID + PARTY_ID + ROLE_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PICKLIST_ID` | varchar | 20 | Toplama listesi |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Oluşturan kullanıcı |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PICKLIST_ID` | [`PICKLIST`](#picklist) | PICKLIST_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |
| `LAST_MODIFIED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |

## PICKLIST_BIN

Toplama listesindeki kutular

**Birincil anahtar:** `PICKLIST_BIN_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PICKLIST_BIN_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PICKLIST_ID` | varchar | 20 | Toplama listesi |
| `BIN_LOCATION_NUMBER` | numeric | 20,0 | Kutunun yeri |
| `PRIMARY_ORDER_ID` | varchar | 20 | Asıl sipariş |
| `PRIMARY_SHIP_GROUP_SEQ_ID` | varchar | 20 | Asıl sevkiyat grubu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PICKLIST_ID` | [`PICKLIST`](#picklist) | PICKLIST_ID ile eşleşir |
| `PRIMARY_SHIP_GROUP_SEQ_ID` | [`ORDER_ITEM_SHIP_GROUP`](10-siparis.md#order_item_ship_group) | PRIMARY_ORDER_ID, PRIMARY_SHIP_GROUP_SEQ_ID birlikte eşleşir |
| `PRIMARY_ORDER_ID` | [`ORDER_HEADER`](10-siparis.md#order_header) | ORDER_ID ile eşleşir |

## PICKLIST_ITEM

Toplama listesi satırları

**Birincil anahtar:** `PICKLIST_BIN_ID + ORDER_ID + ORDER_ITEM_SEQ_ID + SHIP_GROUP_SEQ_ID + INVENTORY_ITEM_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PICKLIST_BIN_ID` | varchar | 20 | Toplama kutusu |
| `ORDER_ID` | varchar | 20 | Sipariş |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Sipariş satır numarası |
| `SHIP_GROUP_SEQ_ID` | varchar | 20 | Sevkiyat grubu numarası |
| `INVENTORY_ITEM_ID` | varchar | 20 | Stok kaydı |
| `ITEM_STATUS_ID` | varchar | 20 | Satır durumu |
| `QUANTITY` | numeric | 18,6 | Miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PICKLIST_BIN_ID` | [`PICKLIST_BIN`](#picklist_bin) | PICKLIST_BIN_ID ile eşleşir |
| `SHIP_GROUP_SEQ_ID` | [`ORDER_ITEM_SHIP_GROUP`](10-siparis.md#order_item_ship_group) | ORDER_ID, SHIP_GROUP_SEQ_ID birlikte eşleşir |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](10-siparis.md#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID birlikte eşleşir |
| `ORDER_ID` | [`ORDER_HEADER`](10-siparis.md#order_header) | ORDER_ID ile eşleşir |
| `ITEM_STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `INVENTORY_ITEM_ID` | [`INVENTORY_ITEM`](08-stok.md#inventory_item) | INVENTORY_ITEM_ID ile eşleşir |
| `INVENTORY_ITEM_ID` | [`ORDER_ITEM_SHIP_GRP_INV_RES`](10-siparis.md#order_item_ship_grp_inv_res) | ORDER_ID, ORDER_ITEM_SEQ_ID, SHIP_GROUP_SEQ_ID, INVENTORY_ITEM_ID birlikte eşleşir |

## REJECTION_REASON

Mal kabul ret nedenleri

**Birincil anahtar:** `REJECTION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `REJECTION_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## SHIPMENT_RECEIPT_ROLE

Mal kabulle ilgili kişiler ve rolleri

**Birincil anahtar:** `RECEIPT_ID + PARTY_ID + ROLE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RECEIPT_ID` | varchar | 20 | Mal kabul numarası |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `RECEIPT_ID` | [`SHIPMENT_RECEIPT`](#shipment_receipt) | RECEIPT_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |

## SHIPMENT_CONTACT_MECH_TYPE

Sevkiyat iletişim bilgisi türleri

**Birincil anahtar:** `SHIPMENT_CONTACT_MECH_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SHIPMENT_CONTACT_MECH_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
