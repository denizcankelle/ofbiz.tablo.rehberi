# Stok ve Depo Modülü

[← Ana sayfa](../README.md) · 40 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`INVENTORY_ITEM`](#inventory_item) | Stok kayıtları: ürün, tesis, parti ve eldeki miktar | 23 |
| [`INVENTORY_ITEM_TYPE_ATTR`](#inventory_item_type_attr) | Stok kaydı türünün ek özellikleri | 3 |
| [`INVENTORY_ITEM_TYPE`](#inventory_item_type) | Stok kaydı türleri | 4 |
| [`INVENTORY_ITEM_ATTRIBUTE`](#inventory_item_attribute) | Stok kaydı kaydının ek özellikleri | 4 |
| [`INVENTORY_ITEM_DETAIL`](#inventory_item_detail) | Stok hareketleri (miktar değişiklikleri) | 22 |
| [`INVENTORY_ITEM_STATUS`](#inventory_item_status) | Stok kaydının durum geçmişi | 7 |
| [`INVENTORY_ITEM_TEMP_RES`](#inventory_item_temp_res) | Sepet için geçici stok ayırma | 5 |
| [`INVENTORY_ITEM_VARIANCE`](#inventory_item_variance) | Sayım farkları | 6 |
| [`INVENTORY_ITEM_LABEL`](#inventory_item_label) | Stok etiketleri | 3 |
| [`INVENTORY_ITEM_LABEL_TYPE`](#inventory_item_label_type) | Stok etiketi türleri | 4 |
| [`INVENTORY_ITEM_LABEL_APPL`](#inventory_item_label_appl) | Stok kaydına atanan etiketler | 4 |
| [`INVENTORY_TRANSFER`](#inventory_transfer) | Tesisler arası stok transferleri | 13 |
| [`LOT`](#lot) | Partiler | 4 |
| [`PHYSICAL_INVENTORY`](#physical_inventory) | Stok sayımları | 4 |
| [`VARIANCE_REASON`](#variance_reason) | Sayım farkı nedenleri | 2 |
| [`CONTAINER`](#container) | Tesisteki taşıma kapları ve kutular | 4 |
| [`CONTAINER_TYPE`](#container_type) | Kap türleri | 2 |
| [`CONTAINER_GEO_POINT`](#container_geo_point) | Kabın konum kayıtları | 4 |
| [`FACILITY`](#facility) | Tesisler: depo, mağaza, fabrika | 13 |
| [`FACILITY_TYPE_ATTR`](#facility_type_attr) | Tesis türünün ek özellikleri | 3 |
| [`FACILITY_TYPE`](#facility_type) | Tesis türleri | 4 |
| [`FACILITY_CONTENT`](#facility_content) | Tesis kaydına bağlı içerikler (belge, görsel, metin) | 4 |
| [`FACILITY_ATTRIBUTE`](#facility_attribute) | Tesis kaydının ek özellikleri | 4 |
| [`FACILITY_CALENDAR`](#facility_calendar) | Tesisin çalışma takvimi | 5 |
| [`FACILITY_CARRIER_SHIPMENT`](#facility_carrier_shipment) | Tesisin çalıştığı taşıyıcı ve sevkiyat yöntemleri | 4 |
| [`FACILITY_CONTACT_MECH`](#facility_contact_mech) | Tesisin iletişim bilgileri | 6 |
| [`FACILITY_CONTACT_MECH_PURPOSE`](#facility_contact_mech_purpose) | Tesis iletişim bilgisinin amacı | 5 |
| [`FACILITY_GROUP`](#facility_group) | Tesis grupları | 5 |
| [`FACILITY_GROUP_TYPE`](#facility_group_type) | Tesis grubu türleri | 2 |
| [`FACILITY_GROUP_ROLE`](#facility_group_role) | Tesis grubu ile ilgili kişiler ve rolleri | 3 |
| [`FACILITY_GROUP_MEMBER`](#facility_group_member) | Gruptaki tesisler | 5 |
| [`FACILITY_GROUP_ROLLUP`](#facility_group_rollup) | Tesis gruplarının üst grupları | 5 |
| [`FACILITY_LOCATION`](#facility_location) | Tesisteki raf ve gözler | 8 |
| [`FACILITY_LOCATION_GEO_POINT`](#facility_location_geo_point) | Rafın konum kayıtları | 5 |
| [`FACILITY_PARTY`](#facility_party) | Tesisle ilgili kişi ve kuruluşlar | 5 |
| [`FACILITY_ASSOC_TYPE`](#facility_assoc_type) | Tesis ilişki türleri | 2 |
| [`PRODUCT_FACILITY`](#product_facility) | Ürünün tesisteki en az stok ve sipariş ayarı | 8 |
| [`PRODUCT_FACILITY_ASSOC`](#product_facility_assoc) | Ürün için birbirini besleyen tesisler | 8 |
| [`PRODUCT_FACILITY_LOCATION`](#product_facility_location) | Ürünün raftaki en az stok ayarı | 5 |
| [`FACILITY_CALENDAR_TYPE`](#facility_calendar_type) | Tesis takvimi türleri | 3 |

## INVENTORY_ITEM

Stok kayıtları: ürün, tesis, parti ve eldeki miktar

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `INVENTORY_ITEM_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVENTORY_ITEM_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `INVENTORY_ITEM_TYPE_ID` | varchar | 20 | Stok kaydı türü |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `OWNER_PARTY_ID` | varchar | 20 | Sahibi olan taraf |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `DATETIME_RECEIVED` | timestamptz |  | Teslim alma zamanı |
| `DATETIME_MANUFACTURED` | timestamptz |  | Üretim zamanı |
| `EXPIRE_DATE` | timestamptz |  | Son kullanma tarihi |
| `FACILITY_ID` | varchar | 20 | Tesis |
| `CONTAINER_ID` | varchar | 20 | Kap |
| `LOT_ID` | varchar | 20 | Parti |
| `UOM_ID` | varchar | 20 | Ölçü birimi |
| `BIN_NUMBER` | varchar | 20 | Göz numarası |
| `LOCATION_SEQ_ID` | varchar | 20 | Raf (konum) numarası |
| `COMMENTS` | varchar | 255 | Yorum |
| `QUANTITY_ON_HAND_TOTAL` | numeric | 18,6 | Eldeki miktar |
| `AVAILABLE_TO_PROMISE_TOTAL` | numeric | 18,6 | Söz verilebilir (kullanılabilir) miktar |
| `ACCOUNTING_QUANTITY_TOTAL` | numeric | 18,6 | Muhasebedeki miktar |
| `SERIAL_NUMBER` | varchar | 255 | Seri numarası |
| `UNIT_COST` | numeric | 18,6 | Birim maliyet |
| `CURRENCY_UOM_ID` | varchar | 20 | Para birimi |
| `FIXED_ASSET_ID` | varchar | 20 | Duran varlık |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_ITEM_TYPE_ID` | [`INVENTORY_ITEM_TYPE`](#inventory_item_type) | INVENTORY_ITEM_TYPE_ID ile eşleşir |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `OWNER_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `FACILITY_ID` | [`FACILITY`](#facility) | FACILITY_ID ile eşleşir |
| `CONTAINER_ID` | [`CONTAINER`](#container) | CONTAINER_ID ile eşleşir |
| `LOT_ID` | [`LOT`](#lot) | LOT_ID ile eşleşir |
| `FACILITY_ID` | [`PRODUCT_FACILITY`](#product_facility) | PRODUCT_ID, FACILITY_ID birlikte eşleşir |
| `LOCATION_SEQ_ID` | [`FACILITY_LOCATION`](#facility_location) | FACILITY_ID, LOCATION_SEQ_ID birlikte eşleşir |
| `LOCATION_SEQ_ID` | [`PRODUCT_FACILITY_LOCATION`](#product_facility_location) | PRODUCT_ID, FACILITY_ID, LOCATION_SEQ_ID birlikte eşleşir |
| `UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](17-varlik.md#fixed_asset) | FIXED_ASSET_ID ile eşleşir |

## INVENTORY_ITEM_TYPE_ATTR

Stok kaydı türünün ek özellikleri

**Birincil anahtar:** `INVENTORY_ITEM_TYPE_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVENTORY_ITEM_TYPE_ID` | varchar | 20 | Stok kaydı türü |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_ITEM_TYPE_ID` | [`INVENTORY_ITEM_TYPE`](#inventory_item_type) | INVENTORY_ITEM_TYPE_ID ile eşleşir |

## INVENTORY_ITEM_TYPE

Stok kaydı türleri

**Birincil anahtar:** `INVENTORY_ITEM_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVENTORY_ITEM_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## INVENTORY_ITEM_ATTRIBUTE

Stok kaydı kaydının ek özellikleri

**Birincil anahtar:** `INVENTORY_ITEM_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVENTORY_ITEM_ID` | varchar | 20 | Stok kaydı |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |
| `ATTR_DESCRIPTION` | varchar | 255 | Özellik açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`INVENTORY_ITEM`](#inventory_item) | INVENTORY_ITEM_ID ile eşleşir |

## INVENTORY_ITEM_DETAIL

Stok hareketleri (miktar değişiklikleri)

**Birincil anahtar:** `INVENTORY_ITEM_ID + INVENTORY_ITEM_DETAIL_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVENTORY_ITEM_ID` | varchar | 20 | Stok kaydı |
| `INVENTORY_ITEM_DETAIL_SEQ_ID` | varchar | 20 | Stok hareketinin sıra numarası |
| `EFFECTIVE_DATE` | timestamptz |  | Geçerlilik tarihi (hareket zamanı) |
| `QUANTITY_ON_HAND_DIFF` | numeric | 18,6 | Eldeki miktar değişikliği |
| `AVAILABLE_TO_PROMISE_DIFF` | numeric | 18,6 | Kullanılabilir miktar değişikliği |
| `ACCOUNTING_QUANTITY_DIFF` | numeric | 18,6 | Muhasebe miktarı değişikliği |
| `UNIT_COST` | numeric | 18,6 | Birim maliyet |
| `ORDER_ID` | varchar | 20 | Sipariş |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Sipariş satır numarası |
| `SHIP_GROUP_SEQ_ID` | varchar | 20 | Sevkiyat grubu numarası |
| `SHIPMENT_ID` | varchar | 20 | Sevkiyat |
| `SHIPMENT_ITEM_SEQ_ID` | varchar | 20 | Sevkiyat satır numarası |
| `RETURN_ID` | varchar | 20 | İade |
| `RETURN_ITEM_SEQ_ID` | varchar | 20 | İade satır numarası |
| `WORK_EFFORT_ID` | varchar | 20 | İş |
| `FIXED_ASSET_ID` | varchar | 20 | Duran varlık |
| `MAINT_HIST_SEQ_ID` | varchar | 20 | Bakım numarası |
| `ITEM_ISSUANCE_ID` | varchar | 20 | Stok çıkışı |
| `RECEIPT_ID` | varchar | 20 | Mal kabul numarası |
| `PHYSICAL_INVENTORY_ID` | varchar | 20 | Stok sayımı |
| `REASON_ENUM_ID` | varchar | 20 | Neden |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`INVENTORY_ITEM`](#inventory_item) | INVENTORY_ITEM_ID ile eşleşir |
| `WORK_EFFORT_ID` | [`WORK_EFFORT`](19-is.md#work_effort) | WORK_EFFORT_ID ile eşleşir |
| `INVENTORY_ITEM_ID` | [`ORDER_ITEM_SHIP_GRP_INV_RES`](10-siparis.md#order_item_ship_grp_inv_res) | ORDER_ID, ORDER_ITEM_SEQ_ID, SHIP_GROUP_SEQ_ID, INVENTORY_ITEM_ID birlikte eşleşir |
| `MAINT_HIST_SEQ_ID` | [`FIXED_ASSET_MAINT`](17-varlik.md#fixed_asset_maint) | FIXED_ASSET_ID, MAINT_HIST_SEQ_ID birlikte eşleşir |
| `ITEM_ISSUANCE_ID` | [`ITEM_ISSUANCE`](13-sevkiyat.md#item_issuance) | ITEM_ISSUANCE_ID ile eşleşir |
| `INVENTORY_ITEM_ID` | [`WORK_EFFORT_INVENTORY_ASSIGN`](19-is.md#work_effort_inventory_assign) | WORK_EFFORT_ID, INVENTORY_ITEM_ID birlikte eşleşir |
| `INVENTORY_ITEM_ID` | [`WORK_EFFORT_INVENTORY_PRODUCED`](19-is.md#work_effort_inventory_produced) | WORK_EFFORT_ID, INVENTORY_ITEM_ID birlikte eşleşir |
| `RECEIPT_ID` | [`SHIPMENT_RECEIPT`](13-sevkiyat.md#shipment_receipt) | RECEIPT_ID ile eşleşir |
| `PHYSICAL_INVENTORY_ID` | [`PHYSICAL_INVENTORY`](#physical_inventory) | PHYSICAL_INVENTORY_ID ile eşleşir |
| `REASON_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | ENUM_ID ile eşleşir |
| `PHYSICAL_INVENTORY_ID` | [`INVENTORY_ITEM_VARIANCE`](#inventory_item_variance) | INVENTORY_ITEM_ID, PHYSICAL_INVENTORY_ID birlikte eşleşir |

## INVENTORY_ITEM_STATUS

Stok kaydının durum geçmişi

**Birincil anahtar:** `INVENTORY_ITEM_ID + STATUS_ID + STATUS_DATETIME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVENTORY_ITEM_ID` | varchar | 20 | Stok kaydı |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `STATUS_DATETIME` | timestamptz |  | Durum zamanı |
| `STATUS_END_DATETIME` | timestamptz |  | Durumun bitiş zamanı |
| `CHANGE_BY_USER_LOGIN_ID` | varchar | 255 | Değiştiren kullanıcı |
| `OWNER_PARTY_ID` | varchar | 20 | Sahibi olan taraf |
| `PRODUCT_ID` | varchar | 20 | Ürün |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`INVENTORY_ITEM`](#inventory_item) | INVENTORY_ITEM_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `CHANGE_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |

## INVENTORY_ITEM_TEMP_RES

Sepet için geçici stok ayırma

**Birincil anahtar:** `VISIT_ID + PRODUCT_ID + PRODUCT_STORE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `VISIT_ID` | varchar | 20 | Ziyaret |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `PRODUCT_STORE_ID` | varchar | 20 | Mağaza |
| `QUANTITY` | numeric | 18,6 | Miktar |
| `RESERVED_DATE` | timestamptz |  | Ayırma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](07-magaza.md#product_store) | PRODUCT_STORE_ID ile eşleşir |

## INVENTORY_ITEM_VARIANCE

Sayım farkları

**Birincil anahtar:** `INVENTORY_ITEM_ID + PHYSICAL_INVENTORY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVENTORY_ITEM_ID` | varchar | 20 | Stok kaydı |
| `PHYSICAL_INVENTORY_ID` | varchar | 20 | Stok sayımı |
| `VARIANCE_REASON_ID` | varchar | 20 | Fark nedeni |
| `AVAILABLE_TO_PROMISE_VAR` | numeric | 18,6 | Kullanılabilir miktar farkı |
| `QUANTITY_ON_HAND_VAR` | numeric | 18,6 | Eldeki miktar farkı |
| `COMMENTS` | varchar | 255 | Yorum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PHYSICAL_INVENTORY_ID` | [`PHYSICAL_INVENTORY`](#physical_inventory) | PHYSICAL_INVENTORY_ID ile eşleşir |
| `VARIANCE_REASON_ID` | [`VARIANCE_REASON`](#variance_reason) | VARIANCE_REASON_ID ile eşleşir |
| `INVENTORY_ITEM_ID` | [`INVENTORY_ITEM`](#inventory_item) | INVENTORY_ITEM_ID ile eşleşir |

## INVENTORY_ITEM_LABEL

Stok etiketleri

**Birincil anahtar:** `INVENTORY_ITEM_LABEL_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVENTORY_ITEM_LABEL_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `INVENTORY_ITEM_LABEL_TYPE_ID` | varchar | 20 | Stok etiketi türü |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_ITEM_LABEL_TYPE_ID` | [`INVENTORY_ITEM_LABEL_TYPE`](#inventory_item_label_type) | INVENTORY_ITEM_LABEL_TYPE_ID ile eşleşir |

## INVENTORY_ITEM_LABEL_TYPE

Stok etiketi türleri

**Birincil anahtar:** `INVENTORY_ITEM_LABEL_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVENTORY_ITEM_LABEL_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## INVENTORY_ITEM_LABEL_APPL

Stok kaydına atanan etiketler

**Birincil anahtar:** `INVENTORY_ITEM_ID + INVENTORY_ITEM_LABEL_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVENTORY_ITEM_ID` | varchar | 20 | Stok kaydı |
| `INVENTORY_ITEM_LABEL_TYPE_ID` | varchar | 20 | Stok etiketi türü |
| `INVENTORY_ITEM_LABEL_ID` | varchar | 20 | Stok etiketi |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`INVENTORY_ITEM`](#inventory_item) | INVENTORY_ITEM_ID ile eşleşir |
| `INVENTORY_ITEM_LABEL_TYPE_ID` | [`INVENTORY_ITEM_LABEL_TYPE`](#inventory_item_label_type) | INVENTORY_ITEM_LABEL_TYPE_ID ile eşleşir |
| `INVENTORY_ITEM_LABEL_ID` | [`INVENTORY_ITEM_LABEL`](#inventory_item_label) | INVENTORY_ITEM_LABEL_ID ile eşleşir |

## INVENTORY_TRANSFER

Tesisler arası stok transferleri

**Birincil anahtar:** `INVENTORY_TRANSFER_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVENTORY_TRANSFER_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `INVENTORY_ITEM_ID` | varchar | 20 | Stok kaydı |
| `FACILITY_ID` | varchar | 20 | Tesis |
| `LOCATION_SEQ_ID` | varchar | 20 | Raf (konum) numarası |
| `CONTAINER_ID` | varchar | 20 | Kap |
| `FACILITY_ID_TO` | varchar | 20 | Hedef tesis |
| `LOCATION_SEQ_ID_TO` | varchar | 20 | Hedef raf numarası |
| `CONTAINER_ID_TO` | varchar | 20 | Hedef kap |
| `ITEM_ISSUANCE_ID` | varchar | 20 | Stok çıkışı |
| `SEND_DATE` | timestamptz |  | Gönderim tarihi |
| `RECEIVE_DATE` | timestamptz |  | Teslim alma tarihi |
| `COMMENTS` | varchar | 255 | Yorum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`INVENTORY_ITEM`](#inventory_item) | INVENTORY_ITEM_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `FACILITY_ID` | [`FACILITY`](#facility) | FACILITY_ID ile eşleşir |
| `LOCATION_SEQ_ID` | [`FACILITY_LOCATION`](#facility_location) | FACILITY_ID, LOCATION_SEQ_ID birlikte eşleşir |
| `CONTAINER_ID` | [`CONTAINER`](#container) | CONTAINER_ID ile eşleşir |
| `FACILITY_ID_TO` | [`FACILITY`](#facility) | FACILITY_ID ile eşleşir |
| `LOCATION_SEQ_ID_TO` | [`FACILITY_LOCATION`](#facility_location) | FACILITY_ID_TO, LOCATION_SEQ_ID_TO birlikte eşleşir |
| `CONTAINER_ID_TO` | [`CONTAINER`](#container) | CONTAINER_ID ile eşleşir |
| `ITEM_ISSUANCE_ID` | [`ITEM_ISSUANCE`](13-sevkiyat.md#item_issuance) | ITEM_ISSUANCE_ID ile eşleşir |

## LOT

Partiler

**Birincil anahtar:** `LOT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOT_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `CREATION_DATE` | timestamptz |  | Oluşturma tarihi |
| `QUANTITY` | numeric | 18,6 | Miktar |
| `EXPIRATION_DATE` | timestamptz |  | Son geçerlilik tarihi |

## PHYSICAL_INVENTORY

Stok sayımları

**Birincil anahtar:** `PHYSICAL_INVENTORY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PHYSICAL_INVENTORY_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PHYSICAL_INVENTORY_DATE` | timestamptz |  | Sayım tarihi |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `GENERAL_COMMENTS` | varchar | 255 | Genel açıklama |

## VARIANCE_REASON

Sayım farkı nedenleri

**Birincil anahtar:** `VARIANCE_REASON_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `VARIANCE_REASON_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## CONTAINER

Tesisteki taşıma kapları ve kutular

**Birincil anahtar:** `CONTAINER_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTAINER_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `CONTAINER_TYPE_ID` | varchar | 20 | Kap türü |
| `FACILITY_ID` | varchar | 20 | Tesis |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONTAINER_TYPE_ID` | [`CONTAINER_TYPE`](#container_type) | CONTAINER_TYPE_ID ile eşleşir |
| `FACILITY_ID` | [`FACILITY`](#facility) | FACILITY_ID ile eşleşir |

## CONTAINER_TYPE

Kap türleri

**Birincil anahtar:** `CONTAINER_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTAINER_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## CONTAINER_GEO_POINT

Kabın konum kayıtları

**Birincil anahtar:** `CONTAINER_ID + GEO_POINT_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTAINER_ID` | varchar | 20 | Kap |
| `GEO_POINT_ID` | varchar | 20 | Konum |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONTAINER_ID` | [`CONTAINER`](#container) | CONTAINER_ID ile eşleşir |
| `GEO_POINT_ID` | [`GEO_POINT`](23-ortak.md#geo_point) | GEO_POINT_ID ile eşleşir |

## FACILITY

Tesisler: depo, mağaza, fabrika

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `FACILITY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FACILITY_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `FACILITY_TYPE_ID` | varchar | 20 | Tesis türü |
| `PARENT_FACILITY_ID` | varchar | 20 | Üst tesis |
| `OWNER_PARTY_ID` | varchar | 20 | Sahibi olan taraf |
| `FACILITY_NAME` | varchar | 100 | Tesis adı |
| `FACILITY_SIZE` | numeric | 18,6 | Tesis büyüklüğü |
| `FACILITY_SIZE_UOM_ID` | varchar | 20 | Tesis büyüklüğü (birim) |
| `PRODUCT_STORE_ID` | varchar | 20 | Mağaza |
| `DEFAULT_DAYS_TO_SHIP` | numeric | 20,0 | Varsayılan sevk süresi (gün) |
| `OPENED_DATE` | timestamptz |  | Açılış tarihi |
| `CLOSED_DATE` | timestamptz |  | Kapanış tarihi |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `GEO_POINT_ID` | varchar | 20 | Konum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FACILITY_TYPE_ID` | [`FACILITY_TYPE`](#facility_type) | FACILITY_TYPE_ID ile eşleşir |
| `OWNER_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](07-magaza.md#product_store) | PRODUCT_STORE_ID ile eşleşir |
| `GEO_POINT_ID` | [`GEO_POINT`](23-ortak.md#geo_point) | GEO_POINT_ID ile eşleşir |
| `FACILITY_SIZE_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |

## FACILITY_TYPE_ATTR

Tesis türünün ek özellikleri

**Birincil anahtar:** `FACILITY_TYPE_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FACILITY_TYPE_ID` | varchar | 20 | Tesis türü |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FACILITY_TYPE_ID` | [`FACILITY_TYPE`](#facility_type) | FACILITY_TYPE_ID ile eşleşir |

## FACILITY_TYPE

Tesis türleri

**Birincil anahtar:** `FACILITY_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FACILITY_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## FACILITY_CONTENT

Tesis kaydına bağlı içerikler (belge, görsel, metin)

**Birincil anahtar:** `FACILITY_ID + CONTENT_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FACILITY_ID` | varchar | 20 | Tesis |
| `CONTENT_ID` | varchar | 20 | İçerik |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FACILITY_ID` | [`FACILITY`](#facility) | FACILITY_ID ile eşleşir |
| `CONTENT_ID` | [`CONTENT`](22-icerik.md#content) | CONTENT_ID ile eşleşir |

## FACILITY_ATTRIBUTE

Tesis kaydının ek özellikleri

**Birincil anahtar:** `FACILITY_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FACILITY_ID` | varchar | 20 | Tesis |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |
| `ATTR_DESCRIPTION` | varchar | 255 | Özellik açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FACILITY_ID` | [`FACILITY`](#facility) | FACILITY_ID ile eşleşir |

## FACILITY_CALENDAR

Tesisin çalışma takvimi

**Birincil anahtar:** `FACILITY_ID + CALENDAR_ID + FACILITY_CALENDAR_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FACILITY_ID` | varchar | 20 | Tesis |
| `CALENDAR_ID` | varchar | 20 | Üretim takvimi |
| `FACILITY_CALENDAR_TYPE_ID` | varchar | 20 | Tür kodu |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FACILITY_ID` | [`FACILITY`](#facility) | FACILITY_ID ile eşleşir |
| `FACILITY_CALENDAR_TYPE_ID` | [`FACILITY_CALENDAR_TYPE`](#facility_calendar_type) | FACILITY_CALENDAR_TYPE_ID ile eşleşir |

## FACILITY_CARRIER_SHIPMENT

Tesisin çalıştığı taşıyıcı ve sevkiyat yöntemleri

**Birincil anahtar:** `FACILITY_ID + PARTY_ID + ROLE_TYPE_ID + SHIPMENT_METHOD_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FACILITY_ID` | varchar | 20 | Tesis |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `SHIPMENT_METHOD_TYPE_ID` | varchar | 20 | Sevkiyat yöntemi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `FACILITY_ID` | [`FACILITY`](#facility) | FACILITY_ID ile eşleşir |
| `SHIPMENT_METHOD_TYPE_ID` | [`SHIPMENT_METHOD_TYPE`](13-sevkiyat.md#shipment_method_type) | SHIPMENT_METHOD_TYPE_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`CARRIER_SHIPMENT_METHOD`](13-sevkiyat.md#carrier_shipment_method) | SHIPMENT_METHOD_TYPE_ID, PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |

## FACILITY_CONTACT_MECH

Tesisin iletişim bilgileri

**Birincil anahtar:** `FACILITY_ID + CONTACT_MECH_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FACILITY_ID` | varchar | 20 | Tesis |
| `CONTACT_MECH_ID` | varchar | 20 | İletişim bilgisi |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `EXTENSION` | varchar | 10 | Uzantı veya dahili numara |
| `COMMENTS` | varchar | 255 | Yorum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FACILITY_ID` | [`FACILITY`](#facility) | FACILITY_ID ile eşleşir |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | CONTACT_MECH_ID ile eşleşir |
| `CONTACT_MECH_ID` | [`TELECOM_NUMBER`](02-iletisim.md#telecom_number) | CONTACT_MECH_ID ile eşleşir |

## FACILITY_CONTACT_MECH_PURPOSE

Tesis iletişim bilgisinin amacı

**Birincil anahtar:** `FACILITY_ID + CONTACT_MECH_ID + CONTACT_MECH_PURPOSE_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FACILITY_ID` | varchar | 20 | Tesis |
| `CONTACT_MECH_ID` | varchar | 20 | İletişim bilgisi |
| `CONTACT_MECH_PURPOSE_TYPE_ID` | varchar | 20 | İletişim amacı |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONTACT_MECH_PURPOSE_TYPE_ID` | [`CONTACT_MECH_PURPOSE_TYPE`](02-iletisim.md#contact_mech_purpose_type) | CONTACT_MECH_PURPOSE_TYPE_ID ile eşleşir |
| `FACILITY_ID` | [`FACILITY`](#facility) | FACILITY_ID ile eşleşir |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | CONTACT_MECH_ID ile eşleşir |

## FACILITY_GROUP

Tesis grupları

**Birincil anahtar:** `FACILITY_GROUP_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FACILITY_GROUP_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `FACILITY_GROUP_TYPE_ID` | varchar | 20 | Tesis grubu türü |
| `PRIMARY_PARENT_GROUP_ID` | varchar | 20 | Asıl üst grup |
| `FACILITY_GROUP_NAME` | varchar | 100 | Tesis grubu adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FACILITY_GROUP_TYPE_ID` | [`FACILITY_GROUP_TYPE`](#facility_group_type) | FACILITY_GROUP_TYPE_ID ile eşleşir |

## FACILITY_GROUP_TYPE

Tesis grubu türleri

**Birincil anahtar:** `FACILITY_GROUP_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FACILITY_GROUP_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## FACILITY_GROUP_ROLE

Tesis grubu ile ilgili kişiler ve rolleri

**Birincil anahtar:** `FACILITY_GROUP_ID + PARTY_ID + ROLE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FACILITY_GROUP_ID` | varchar | 20 | Tesis grubu |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FACILITY_GROUP_ID` | [`FACILITY_GROUP`](#facility_group) | FACILITY_GROUP_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |

## FACILITY_GROUP_MEMBER

Gruptaki tesisler

**Birincil anahtar:** `FACILITY_ID + FACILITY_GROUP_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FACILITY_ID` | varchar | 20 | Tesis |
| `FACILITY_GROUP_ID` | varchar | 20 | Tesis grubu |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FACILITY_ID` | [`FACILITY`](#facility) | FACILITY_ID ile eşleşir |
| `FACILITY_GROUP_ID` | [`FACILITY_GROUP`](#facility_group) | FACILITY_GROUP_ID ile eşleşir |

## FACILITY_GROUP_ROLLUP

Tesis gruplarının üst grupları

**Birincil anahtar:** `FACILITY_GROUP_ID + PARENT_FACILITY_GROUP_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FACILITY_GROUP_ID` | varchar | 20 | Tesis grubu |
| `PARENT_FACILITY_GROUP_ID` | varchar | 20 | Üst tesis grubu |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FACILITY_GROUP_ID` | [`FACILITY_GROUP`](#facility_group) | FACILITY_GROUP_ID ile eşleşir |
| `PARENT_FACILITY_GROUP_ID` | [`FACILITY_GROUP`](#facility_group) | FACILITY_GROUP_ID ile eşleşir |

## FACILITY_LOCATION

Tesisteki raf ve gözler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `FACILITY_ID + LOCATION_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FACILITY_ID` | varchar | 20 | Tesis |
| `LOCATION_SEQ_ID` | varchar | 20 | Raf (konum) numarası |
| `AREA_ID` | varchar | 20 | Alan |
| `AISLE_ID` | varchar | 20 | Koridor |
| `SECTION_ID` | varchar | 20 | Bölüm |
| `LEVEL_ID` | varchar | 20 | Kat |
| `POSITION_ID` | varchar | 20 | Göz |
| `GEO_POINT_ID` | varchar | 20 | Konum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FACILITY_ID` | [`FACILITY`](#facility) | FACILITY_ID ile eşleşir |
| `GEO_POINT_ID` | [`GEO_POINT`](23-ortak.md#geo_point) | GEO_POINT_ID ile eşleşir |

## FACILITY_LOCATION_GEO_POINT

Rafın konum kayıtları

**Birincil anahtar:** `FACILITY_ID + LOCATION_SEQ_ID + GEO_POINT_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FACILITY_ID` | varchar | 20 | Tesis |
| `LOCATION_SEQ_ID` | varchar | 20 | Raf (konum) numarası |
| `GEO_POINT_ID` | varchar | 20 | Konum |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `LOCATION_SEQ_ID` | [`FACILITY_LOCATION`](#facility_location) | FACILITY_ID, LOCATION_SEQ_ID birlikte eşleşir |
| `GEO_POINT_ID` | [`GEO_POINT`](23-ortak.md#geo_point) | GEO_POINT_ID ile eşleşir |

## FACILITY_PARTY

Tesisle ilgili kişi ve kuruluşlar

**Birincil anahtar:** `FACILITY_ID + PARTY_ID + ROLE_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FACILITY_ID` | varchar | 20 | Tesis |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FACILITY_ID` | [`FACILITY`](#facility) | FACILITY_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |

## FACILITY_ASSOC_TYPE

Tesis ilişki türleri

**Birincil anahtar:** `FACILITY_ASSOC_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FACILITY_ASSOC_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## PRODUCT_FACILITY

Ürünün tesisteki en az stok ve sipariş ayarı

**Birincil anahtar:** `PRODUCT_ID + FACILITY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `FACILITY_ID` | varchar | 20 | Tesis |
| `MINIMUM_STOCK` | numeric | 18,6 | En az stok |
| `REORDER_QUANTITY` | numeric | 18,6 | Yeniden sipariş miktarı |
| `DAYS_TO_SHIP` | numeric | 20,0 | Sevk süresi (gün) |
| `REPLENISH_METHOD_ENUM_ID` | varchar | 20 | Tamamlama yöntemi |
| `LAST_INVENTORY_COUNT` | numeric | 18,6 | Son sayım miktarı |
| `REQUIREMENT_METHOD_ENUM_ID` | varchar | 20 | İhtiyaç yöntemi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `FACILITY_ID` | [`FACILITY`](#facility) | FACILITY_ID ile eşleşir |
| `REQUIREMENT_METHOD_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | ENUM_ID ile eşleşir |
| `REPLENISH_METHOD_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | ENUM_ID ile eşleşir |

## PRODUCT_FACILITY_ASSOC

Ürün için birbirini besleyen tesisler

**Birincil anahtar:** `PRODUCT_ID + FACILITY_ID + FACILITY_ID_TO + FACILITY_ASSOC_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `FACILITY_ID` | varchar | 20 | Tesis |
| `FACILITY_ID_TO` | varchar | 20 | Hedef tesis |
| `FACILITY_ASSOC_TYPE_ID` | varchar | 20 | Tesis ilişki türü |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |
| `TRANSIT_TIME` | numeric | 20,0 | Taşıma süresi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `FACILITY_ID` | [`FACILITY`](#facility) | FACILITY_ID ile eşleşir |
| `FACILITY_ID_TO` | [`FACILITY`](#facility) | FACILITY_ID ile eşleşir |
| `FACILITY_ASSOC_TYPE_ID` | [`FACILITY_ASSOC_TYPE`](#facility_assoc_type) | FACILITY_ASSOC_TYPE_ID ile eşleşir |

## PRODUCT_FACILITY_LOCATION

Ürünün raftaki en az stok ayarı

**Birincil anahtar:** `PRODUCT_ID + FACILITY_ID + LOCATION_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `FACILITY_ID` | varchar | 20 | Tesis |
| `LOCATION_SEQ_ID` | varchar | 20 | Raf (konum) numarası |
| `MINIMUM_STOCK` | numeric | 18,6 | En az stok |
| `MOVE_QUANTITY` | numeric | 18,6 | Taşınacak miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `FACILITY_ID` | [`FACILITY`](#facility) | FACILITY_ID ile eşleşir |
| `LOCATION_SEQ_ID` | [`FACILITY_LOCATION`](#facility_location) | FACILITY_ID, LOCATION_SEQ_ID birlikte eşleşir |

## FACILITY_CALENDAR_TYPE

Tesis takvimi türleri

**Birincil anahtar:** `FACILITY_CALENDAR_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FACILITY_CALENDAR_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `DESCRIPTION` | varchar | 255 | Açıklama |
