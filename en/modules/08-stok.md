# Stock and Facilities

[← Home](../README.md) · [Türkçe](../../moduller/08-stok.md) · 40 tables

| Table | Description |
|---|---|
| [`INVENTORY_ITEM`](#inventory_item) | Stock records: product, facility, lot and quantity on hand |
| [`INVENTORY_ITEM_TYPE_ATTR`](#inventory_item_type_attr) | Attributes of inventory item types |
| [`INVENTORY_ITEM_TYPE`](#inventory_item_type) | Inventory item types |
| [`INVENTORY_ITEM_ATTRIBUTE`](#inventory_item_attribute) | Attributes of inventory item records |
| [`INVENTORY_ITEM_DETAIL`](#inventory_item_detail) | Stock movements (quantity changes) |
| [`INVENTORY_ITEM_STATUS`](#inventory_item_status) | Status history of stock records |
| [`INVENTORY_ITEM_TEMP_RES`](#inventory_item_temp_res) | Temporary stock reservations for carts |
| [`INVENTORY_ITEM_VARIANCE`](#inventory_item_variance) | Count variances |
| [`INVENTORY_ITEM_LABEL`](#inventory_item_label) | Stock labels |
| [`INVENTORY_ITEM_LABEL_TYPE`](#inventory_item_label_type) | Inventory item label types |
| [`INVENTORY_ITEM_LABEL_APPL`](#inventory_item_label_appl) | Labels assigned to stock records |
| [`INVENTORY_TRANSFER`](#inventory_transfer) | Stock transfers between facilities |
| [`LOT`](#lot) | Lots |
| [`PHYSICAL_INVENTORY`](#physical_inventory) | Physical inventories |
| [`VARIANCE_REASON`](#variance_reason) | Variance reasons |
| [`CONTAINER`](#container) | Containers in a facility |
| [`CONTAINER_TYPE`](#container_type) | Container types |
| [`CONTAINER_GEO_POINT`](#container_geo_point) | Locations of a container |
| [`FACILITY`](#facility) | Facilities: warehouses, shops, plants |
| [`FACILITY_TYPE_ATTR`](#facility_type_attr) | Attributes of facility types |
| [`FACILITY_TYPE`](#facility_type) | Facility types |
| [`FACILITY_CONTENT`](#facility_content) | Content linked to facility records (documents, images, text) |
| [`FACILITY_ATTRIBUTE`](#facility_attribute) | Attributes of facility records |
| [`FACILITY_CALENDAR`](#facility_calendar) | Working calendar of a facility |
| [`FACILITY_CARRIER_SHIPMENT`](#facility_carrier_shipment) | Carriers and shipment methods of a facility |
| [`FACILITY_CONTACT_MECH`](#facility_contact_mech) | Contact details of a facility |
| [`FACILITY_CONTACT_MECH_PURPOSE`](#facility_contact_mech_purpose) | Purpose of a facility contact detail |
| [`FACILITY_GROUP`](#facility_group) | Facility groups |
| [`FACILITY_GROUP_TYPE`](#facility_group_type) | Facility group types |
| [`FACILITY_GROUP_ROLE`](#facility_group_role) | Parties of facility group records and their roles |
| [`FACILITY_GROUP_MEMBER`](#facility_group_member) | Facilities in a group |
| [`FACILITY_GROUP_ROLLUP`](#facility_group_rollup) | Parent groups of facility groups |
| [`FACILITY_LOCATION`](#facility_location) | Storage locations in a facility |
| [`FACILITY_LOCATION_GEO_POINT`](#facility_location_geo_point) | Geographic points of a storage location |
| [`FACILITY_PARTY`](#facility_party) | Parties linked to a facility |
| [`FACILITY_ASSOC_TYPE`](#facility_assoc_type) | Facility association types |
| [`PRODUCT_FACILITY`](#product_facility) | Minimum stock and reorder settings of a product in a facility |
| [`PRODUCT_FACILITY_ASSOC`](#product_facility_assoc) | Facilities supplying each other for a product |
| [`PRODUCT_FACILITY_LOCATION`](#product_facility_location) | Minimum stock settings of a product in a location |
| [`FACILITY_CALENDAR_TYPE`](#facility_calendar_type) | Facility calendar types |

## INVENTORY_ITEM

Stock records: product, facility, lot and quantity on hand

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `INVENTORY_ITEM_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVENTORY_ITEM_ID` | varchar | 20 | Record ID (primary key) |
| `INVENTORY_ITEM_TYPE_ID` | varchar | 20 | Inventory item type |
| `PRODUCT_ID` | varchar | 20 | Product |
| `PARTY_ID` | varchar | 20 | Party |
| `OWNER_PARTY_ID` | varchar | 20 | Owner |
| `STATUS_ID` | varchar | 20 | Status code |
| `DATETIME_RECEIVED` | timestamptz |  | Date and time received |
| `DATETIME_MANUFACTURED` | timestamptz |  | Date and time manufactured |
| `EXPIRE_DATE` | timestamptz |  | Expiry date |
| `FACILITY_ID` | varchar | 20 | Facility |
| `CONTAINER_ID` | varchar | 20 | Container |
| `LOT_ID` | varchar | 20 | Lot |
| `UOM_ID` | varchar | 20 | Unit of measure |
| `BIN_NUMBER` | varchar | 20 | Bin number |
| `LOCATION_SEQ_ID` | varchar | 20 | Location number |
| `COMMENTS` | varchar | 255 | Comments |
| `QUANTITY_ON_HAND_TOTAL` | numeric | 18,6 | Quantity on hand |
| `AVAILABLE_TO_PROMISE_TOTAL` | numeric | 18,6 | Quantity available to promise |
| `ACCOUNTING_QUANTITY_TOTAL` | numeric | 18,6 | Accounting quantity |
| `SERIAL_NUMBER` | varchar | 255 | Serial number |
| `UNIT_COST` | numeric | 18,6 | Unit cost |
| `CURRENCY_UOM_ID` | varchar | 20 | Currency |
| `FIXED_ASSET_ID` | varchar | 20 | Fixed asset |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_ITEM_TYPE_ID` | [`INVENTORY_ITEM_TYPE`](#inventory_item_type) | matches INVENTORY_ITEM_TYPE_ID |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `OWNER_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `FACILITY_ID` | [`FACILITY`](#facility) | matches FACILITY_ID |
| `CONTAINER_ID` | [`CONTAINER`](#container) | matches CONTAINER_ID |
| `LOT_ID` | [`LOT`](#lot) | matches LOT_ID |
| `FACILITY_ID` | [`PRODUCT_FACILITY`](#product_facility) | PRODUCT_ID, FACILITY_ID match together |
| `LOCATION_SEQ_ID` | [`FACILITY_LOCATION`](#facility_location) | FACILITY_ID, LOCATION_SEQ_ID match together |
| `LOCATION_SEQ_ID` | [`PRODUCT_FACILITY_LOCATION`](#product_facility_location) | PRODUCT_ID, FACILITY_ID, LOCATION_SEQ_ID match together |
| `UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](17-varlik.md#fixed_asset) | matches FIXED_ASSET_ID |

## INVENTORY_ITEM_TYPE_ATTR

Attributes of inventory item types

**Primary key:** `INVENTORY_ITEM_TYPE_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVENTORY_ITEM_TYPE_ID` | varchar | 20 | Inventory item type |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_ITEM_TYPE_ID` | [`INVENTORY_ITEM_TYPE`](#inventory_item_type) | matches INVENTORY_ITEM_TYPE_ID |

## INVENTORY_ITEM_TYPE

Inventory item types

**Primary key:** `INVENTORY_ITEM_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVENTORY_ITEM_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## INVENTORY_ITEM_ATTRIBUTE

Attributes of inventory item records

**Primary key:** `INVENTORY_ITEM_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVENTORY_ITEM_ID` | varchar | 20 | Inventory item |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |
| `ATTR_DESCRIPTION` | varchar | 255 | Attribute description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`INVENTORY_ITEM`](#inventory_item) | matches INVENTORY_ITEM_ID |

## INVENTORY_ITEM_DETAIL

Stock movements (quantity changes)

**Primary key:** `INVENTORY_ITEM_ID + INVENTORY_ITEM_DETAIL_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVENTORY_ITEM_ID` | varchar | 20 | Inventory item |
| `INVENTORY_ITEM_DETAIL_SEQ_ID` | varchar | 20 | Movement number of the stock record |
| `EFFECTIVE_DATE` | timestamptz |  | Effective date |
| `QUANTITY_ON_HAND_DIFF` | numeric | 18,6 | Change in quantity on hand |
| `AVAILABLE_TO_PROMISE_DIFF` | numeric | 18,6 | Change in quantity available to promise |
| `ACCOUNTING_QUANTITY_DIFF` | numeric | 18,6 | Change in accounting quantity |
| `UNIT_COST` | numeric | 18,6 | Unit cost |
| `ORDER_ID` | varchar | 20 | Order |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Order line number |
| `SHIP_GROUP_SEQ_ID` | varchar | 20 | Ship group number |
| `SHIPMENT_ID` | varchar | 20 | Shipment |
| `SHIPMENT_ITEM_SEQ_ID` | varchar | 20 | Shipment line number |
| `RETURN_ID` | varchar | 20 | Return |
| `RETURN_ITEM_SEQ_ID` | varchar | 20 | Return line number |
| `WORK_EFFORT_ID` | varchar | 20 | Work effort |
| `FIXED_ASSET_ID` | varchar | 20 | Fixed asset |
| `MAINT_HIST_SEQ_ID` | varchar | 20 | Maintenance number |
| `ITEM_ISSUANCE_ID` | varchar | 20 | Item issuance |
| `RECEIPT_ID` | varchar | 20 | Receipt number |
| `PHYSICAL_INVENTORY_ID` | varchar | 20 | Physical inventory |
| `REASON_ENUM_ID` | varchar | 20 | Reason |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`INVENTORY_ITEM`](#inventory_item) | matches INVENTORY_ITEM_ID |
| `WORK_EFFORT_ID` | [`WORK_EFFORT`](19-is.md#work_effort) | matches WORK_EFFORT_ID |
| `INVENTORY_ITEM_ID` | [`ORDER_ITEM_SHIP_GRP_INV_RES`](10-siparis.md#order_item_ship_grp_inv_res) | ORDER_ID, ORDER_ITEM_SEQ_ID, SHIP_GROUP_SEQ_ID, INVENTORY_ITEM_ID match together |
| `MAINT_HIST_SEQ_ID` | [`FIXED_ASSET_MAINT`](17-varlik.md#fixed_asset_maint) | FIXED_ASSET_ID, MAINT_HIST_SEQ_ID match together |
| `ITEM_ISSUANCE_ID` | [`ITEM_ISSUANCE`](13-sevkiyat.md#item_issuance) | matches ITEM_ISSUANCE_ID |
| `INVENTORY_ITEM_ID` | [`WORK_EFFORT_INVENTORY_ASSIGN`](19-is.md#work_effort_inventory_assign) | WORK_EFFORT_ID, INVENTORY_ITEM_ID match together |
| `INVENTORY_ITEM_ID` | [`WORK_EFFORT_INVENTORY_PRODUCED`](19-is.md#work_effort_inventory_produced) | WORK_EFFORT_ID, INVENTORY_ITEM_ID match together |
| `RECEIPT_ID` | [`SHIPMENT_RECEIPT`](13-sevkiyat.md#shipment_receipt) | matches RECEIPT_ID |
| `PHYSICAL_INVENTORY_ID` | [`PHYSICAL_INVENTORY`](#physical_inventory) | matches PHYSICAL_INVENTORY_ID |
| `REASON_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | matches ENUM_ID |
| `PHYSICAL_INVENTORY_ID` | [`INVENTORY_ITEM_VARIANCE`](#inventory_item_variance) | INVENTORY_ITEM_ID, PHYSICAL_INVENTORY_ID match together |

## INVENTORY_ITEM_STATUS

Status history of stock records

**Primary key:** `INVENTORY_ITEM_ID + STATUS_ID + STATUS_DATETIME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVENTORY_ITEM_ID` | varchar | 20 | Inventory item |
| `STATUS_ID` | varchar | 20 | Status code |
| `STATUS_DATETIME` | timestamptz |  | Status date and time |
| `STATUS_END_DATETIME` | timestamptz |  | Status end date and time |
| `CHANGE_BY_USER_LOGIN_ID` | varchar | 255 | Changed by user |
| `OWNER_PARTY_ID` | varchar | 20 | Owner |
| `PRODUCT_ID` | varchar | 20 | Product |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`INVENTORY_ITEM`](#inventory_item) | matches INVENTORY_ITEM_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `CHANGE_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |

## INVENTORY_ITEM_TEMP_RES

Temporary stock reservations for carts

**Primary key:** `VISIT_ID + PRODUCT_ID + PRODUCT_STORE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `VISIT_ID` | varchar | 20 | Visit |
| `PRODUCT_ID` | varchar | 20 | Product |
| `PRODUCT_STORE_ID` | varchar | 20 | Product store |
| `QUANTITY` | numeric | 18,6 | Quantity |
| `RESERVED_DATE` | timestamptz |  | Reserved date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](07-magaza.md#product_store) | matches PRODUCT_STORE_ID |

## INVENTORY_ITEM_VARIANCE

Count variances

**Primary key:** `INVENTORY_ITEM_ID + PHYSICAL_INVENTORY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVENTORY_ITEM_ID` | varchar | 20 | Inventory item |
| `PHYSICAL_INVENTORY_ID` | varchar | 20 | Physical inventory |
| `VARIANCE_REASON_ID` | varchar | 20 | Variance reason |
| `AVAILABLE_TO_PROMISE_VAR` | numeric | 18,6 | Variance of quantity available to promise |
| `QUANTITY_ON_HAND_VAR` | numeric | 18,6 | Variance of quantity on hand |
| `COMMENTS` | varchar | 255 | Comments |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PHYSICAL_INVENTORY_ID` | [`PHYSICAL_INVENTORY`](#physical_inventory) | matches PHYSICAL_INVENTORY_ID |
| `VARIANCE_REASON_ID` | [`VARIANCE_REASON`](#variance_reason) | matches VARIANCE_REASON_ID |
| `INVENTORY_ITEM_ID` | [`INVENTORY_ITEM`](#inventory_item) | matches INVENTORY_ITEM_ID |

## INVENTORY_ITEM_LABEL

Stock labels

**Primary key:** `INVENTORY_ITEM_LABEL_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVENTORY_ITEM_LABEL_ID` | varchar | 20 | Record ID (primary key) |
| `INVENTORY_ITEM_LABEL_TYPE_ID` | varchar | 20 | Inventory item label type |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_ITEM_LABEL_TYPE_ID` | [`INVENTORY_ITEM_LABEL_TYPE`](#inventory_item_label_type) | matches INVENTORY_ITEM_LABEL_TYPE_ID |

## INVENTORY_ITEM_LABEL_TYPE

Inventory item label types

**Primary key:** `INVENTORY_ITEM_LABEL_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVENTORY_ITEM_LABEL_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## INVENTORY_ITEM_LABEL_APPL

Labels assigned to stock records

**Primary key:** `INVENTORY_ITEM_ID + INVENTORY_ITEM_LABEL_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVENTORY_ITEM_ID` | varchar | 20 | Inventory item |
| `INVENTORY_ITEM_LABEL_TYPE_ID` | varchar | 20 | Inventory item label type |
| `INVENTORY_ITEM_LABEL_ID` | varchar | 20 | Inventory item label |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`INVENTORY_ITEM`](#inventory_item) | matches INVENTORY_ITEM_ID |
| `INVENTORY_ITEM_LABEL_TYPE_ID` | [`INVENTORY_ITEM_LABEL_TYPE`](#inventory_item_label_type) | matches INVENTORY_ITEM_LABEL_TYPE_ID |
| `INVENTORY_ITEM_LABEL_ID` | [`INVENTORY_ITEM_LABEL`](#inventory_item_label) | matches INVENTORY_ITEM_LABEL_ID |

## INVENTORY_TRANSFER

Stock transfers between facilities

**Primary key:** `INVENTORY_TRANSFER_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVENTORY_TRANSFER_ID` | varchar | 20 | Record ID (primary key) |
| `STATUS_ID` | varchar | 20 | Status code |
| `INVENTORY_ITEM_ID` | varchar | 20 | Inventory item |
| `FACILITY_ID` | varchar | 20 | Facility |
| `LOCATION_SEQ_ID` | varchar | 20 | Location number |
| `CONTAINER_ID` | varchar | 20 | Container |
| `FACILITY_ID_TO` | varchar | 20 | Target facility |
| `LOCATION_SEQ_ID_TO` | varchar | 20 | Target location number |
| `CONTAINER_ID_TO` | varchar | 20 | Target container |
| `ITEM_ISSUANCE_ID` | varchar | 20 | Item issuance |
| `SEND_DATE` | timestamptz |  | Date sent |
| `RECEIVE_DATE` | timestamptz |  | Receive date |
| `COMMENTS` | varchar | 255 | Comments |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`INVENTORY_ITEM`](#inventory_item) | matches INVENTORY_ITEM_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `FACILITY_ID` | [`FACILITY`](#facility) | matches FACILITY_ID |
| `LOCATION_SEQ_ID` | [`FACILITY_LOCATION`](#facility_location) | FACILITY_ID, LOCATION_SEQ_ID match together |
| `CONTAINER_ID` | [`CONTAINER`](#container) | matches CONTAINER_ID |
| `FACILITY_ID_TO` | [`FACILITY`](#facility) | matches FACILITY_ID |
| `LOCATION_SEQ_ID_TO` | [`FACILITY_LOCATION`](#facility_location) | FACILITY_ID_TO, LOCATION_SEQ_ID_TO match together |
| `CONTAINER_ID_TO` | [`CONTAINER`](#container) | matches CONTAINER_ID |
| `ITEM_ISSUANCE_ID` | [`ITEM_ISSUANCE`](13-sevkiyat.md#item_issuance) | matches ITEM_ISSUANCE_ID |

## LOT

Lots

**Primary key:** `LOT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LOT_ID` | varchar | 20 | Record ID (primary key) |
| `CREATION_DATE` | timestamptz |  | Creation date |
| `QUANTITY` | numeric | 18,6 | Quantity |
| `EXPIRATION_DATE` | timestamptz |  | Expiration date |

## PHYSICAL_INVENTORY

Physical inventories

**Primary key:** `PHYSICAL_INVENTORY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PHYSICAL_INVENTORY_ID` | varchar | 20 | Record ID (primary key) |
| `PHYSICAL_INVENTORY_DATE` | timestamptz |  | Count date |
| `PARTY_ID` | varchar | 20 | Party |
| `GENERAL_COMMENTS` | varchar | 255 | General comments |

## VARIANCE_REASON

Variance reasons

**Primary key:** `VARIANCE_REASON_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `VARIANCE_REASON_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## CONTAINER

Containers in a facility

**Primary key:** `CONTAINER_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTAINER_ID` | varchar | 20 | Record ID (primary key) |
| `CONTAINER_TYPE_ID` | varchar | 20 | Container type |
| `FACILITY_ID` | varchar | 20 | Facility |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONTAINER_TYPE_ID` | [`CONTAINER_TYPE`](#container_type) | matches CONTAINER_TYPE_ID |
| `FACILITY_ID` | [`FACILITY`](#facility) | matches FACILITY_ID |

## CONTAINER_TYPE

Container types

**Primary key:** `CONTAINER_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTAINER_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## CONTAINER_GEO_POINT

Locations of a container

**Primary key:** `CONTAINER_ID + GEO_POINT_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTAINER_ID` | varchar | 20 | Container |
| `GEO_POINT_ID` | varchar | 20 | Geographic point |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONTAINER_ID` | [`CONTAINER`](#container) | matches CONTAINER_ID |
| `GEO_POINT_ID` | [`GEO_POINT`](23-ortak.md#geo_point) | matches GEO_POINT_ID |

## FACILITY

Facilities: warehouses, shops, plants

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `FACILITY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FACILITY_ID` | varchar | 20 | Record ID (primary key) |
| `FACILITY_TYPE_ID` | varchar | 20 | Facility type |
| `PARENT_FACILITY_ID` | varchar | 20 | Parent facility |
| `OWNER_PARTY_ID` | varchar | 20 | Owner |
| `FACILITY_NAME` | varchar | 100 | Facility name |
| `FACILITY_SIZE` | numeric | 18,6 | Facility size |
| `FACILITY_SIZE_UOM_ID` | varchar | 20 | Facility size unit |
| `PRODUCT_STORE_ID` | varchar | 20 | Product store |
| `DEFAULT_DAYS_TO_SHIP` | numeric | 20,0 | Default days to ship |
| `OPENED_DATE` | timestamptz |  | Opening date |
| `CLOSED_DATE` | timestamptz |  | Closing date |
| `DESCRIPTION` | varchar | 255 | Description |
| `GEO_POINT_ID` | varchar | 20 | Geographic point |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FACILITY_TYPE_ID` | [`FACILITY_TYPE`](#facility_type) | matches FACILITY_TYPE_ID |
| `OWNER_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](07-magaza.md#product_store) | matches PRODUCT_STORE_ID |
| `GEO_POINT_ID` | [`GEO_POINT`](23-ortak.md#geo_point) | matches GEO_POINT_ID |
| `FACILITY_SIZE_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |

## FACILITY_TYPE_ATTR

Attributes of facility types

**Primary key:** `FACILITY_TYPE_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FACILITY_TYPE_ID` | varchar | 20 | Facility type |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FACILITY_TYPE_ID` | [`FACILITY_TYPE`](#facility_type) | matches FACILITY_TYPE_ID |

## FACILITY_TYPE

Facility types

**Primary key:** `FACILITY_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FACILITY_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## FACILITY_CONTENT

Content linked to facility records (documents, images, text)

**Primary key:** `FACILITY_ID + CONTENT_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FACILITY_ID` | varchar | 20 | Facility |
| `CONTENT_ID` | varchar | 20 | Content |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FACILITY_ID` | [`FACILITY`](#facility) | matches FACILITY_ID |
| `CONTENT_ID` | [`CONTENT`](22-icerik.md#content) | matches CONTENT_ID |

## FACILITY_ATTRIBUTE

Attributes of facility records

**Primary key:** `FACILITY_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FACILITY_ID` | varchar | 20 | Facility |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |
| `ATTR_DESCRIPTION` | varchar | 255 | Attribute description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FACILITY_ID` | [`FACILITY`](#facility) | matches FACILITY_ID |

## FACILITY_CALENDAR

Working calendar of a facility

**Primary key:** `FACILITY_ID + CALENDAR_ID + FACILITY_CALENDAR_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FACILITY_ID` | varchar | 20 | Facility |
| `CALENDAR_ID` | varchar | 20 | Production calendar |
| `FACILITY_CALENDAR_TYPE_ID` | varchar | 20 | Type code |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FACILITY_ID` | [`FACILITY`](#facility) | matches FACILITY_ID |
| `FACILITY_CALENDAR_TYPE_ID` | [`FACILITY_CALENDAR_TYPE`](#facility_calendar_type) | matches FACILITY_CALENDAR_TYPE_ID |

## FACILITY_CARRIER_SHIPMENT

Carriers and shipment methods of a facility

**Primary key:** `FACILITY_ID + PARTY_ID + ROLE_TYPE_ID + SHIPMENT_METHOD_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FACILITY_ID` | varchar | 20 | Facility |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `SHIPMENT_METHOD_TYPE_ID` | varchar | 20 | Shipment method type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `FACILITY_ID` | [`FACILITY`](#facility) | matches FACILITY_ID |
| `SHIPMENT_METHOD_TYPE_ID` | [`SHIPMENT_METHOD_TYPE`](13-sevkiyat.md#shipment_method_type) | matches SHIPMENT_METHOD_TYPE_ID |
| `ROLE_TYPE_ID` | [`CARRIER_SHIPMENT_METHOD`](13-sevkiyat.md#carrier_shipment_method) | SHIPMENT_METHOD_TYPE_ID, PARTY_ID, ROLE_TYPE_ID match together |

## FACILITY_CONTACT_MECH

Contact details of a facility

**Primary key:** `FACILITY_ID + CONTACT_MECH_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FACILITY_ID` | varchar | 20 | Facility |
| `CONTACT_MECH_ID` | varchar | 20 | Contact detail |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `EXTENSION` | varchar | 10 | Extension |
| `COMMENTS` | varchar | 255 | Comments |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FACILITY_ID` | [`FACILITY`](#facility) | matches FACILITY_ID |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | matches CONTACT_MECH_ID |
| `CONTACT_MECH_ID` | [`TELECOM_NUMBER`](02-iletisim.md#telecom_number) | matches CONTACT_MECH_ID |

## FACILITY_CONTACT_MECH_PURPOSE

Purpose of a facility contact detail

**Primary key:** `FACILITY_ID + CONTACT_MECH_ID + CONTACT_MECH_PURPOSE_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FACILITY_ID` | varchar | 20 | Facility |
| `CONTACT_MECH_ID` | varchar | 20 | Contact detail |
| `CONTACT_MECH_PURPOSE_TYPE_ID` | varchar | 20 | Contact detail purpose type |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONTACT_MECH_PURPOSE_TYPE_ID` | [`CONTACT_MECH_PURPOSE_TYPE`](02-iletisim.md#contact_mech_purpose_type) | matches CONTACT_MECH_PURPOSE_TYPE_ID |
| `FACILITY_ID` | [`FACILITY`](#facility) | matches FACILITY_ID |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | matches CONTACT_MECH_ID |

## FACILITY_GROUP

Facility groups

**Primary key:** `FACILITY_GROUP_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FACILITY_GROUP_ID` | varchar | 20 | Record ID (primary key) |
| `FACILITY_GROUP_TYPE_ID` | varchar | 20 | Facility group type |
| `PRIMARY_PARENT_GROUP_ID` | varchar | 20 | Primary parent group |
| `FACILITY_GROUP_NAME` | varchar | 100 | Facility group name |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FACILITY_GROUP_TYPE_ID` | [`FACILITY_GROUP_TYPE`](#facility_group_type) | matches FACILITY_GROUP_TYPE_ID |

## FACILITY_GROUP_TYPE

Facility group types

**Primary key:** `FACILITY_GROUP_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FACILITY_GROUP_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## FACILITY_GROUP_ROLE

Parties of facility group records and their roles

**Primary key:** `FACILITY_GROUP_ID + PARTY_ID + ROLE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FACILITY_GROUP_ID` | varchar | 20 | Facility group |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FACILITY_GROUP_ID` | [`FACILITY_GROUP`](#facility_group) | matches FACILITY_GROUP_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |

## FACILITY_GROUP_MEMBER

Facilities in a group

**Primary key:** `FACILITY_ID + FACILITY_GROUP_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FACILITY_ID` | varchar | 20 | Facility |
| `FACILITY_GROUP_ID` | varchar | 20 | Facility group |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FACILITY_ID` | [`FACILITY`](#facility) | matches FACILITY_ID |
| `FACILITY_GROUP_ID` | [`FACILITY_GROUP`](#facility_group) | matches FACILITY_GROUP_ID |

## FACILITY_GROUP_ROLLUP

Parent groups of facility groups

**Primary key:** `FACILITY_GROUP_ID + PARENT_FACILITY_GROUP_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FACILITY_GROUP_ID` | varchar | 20 | Facility group |
| `PARENT_FACILITY_GROUP_ID` | varchar | 20 | Parent facility group |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FACILITY_GROUP_ID` | [`FACILITY_GROUP`](#facility_group) | matches FACILITY_GROUP_ID |
| `PARENT_FACILITY_GROUP_ID` | [`FACILITY_GROUP`](#facility_group) | matches FACILITY_GROUP_ID |

## FACILITY_LOCATION

Storage locations in a facility

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `FACILITY_ID + LOCATION_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FACILITY_ID` | varchar | 20 | Facility |
| `LOCATION_SEQ_ID` | varchar | 20 | Location number |
| `AREA_ID` | varchar | 20 | Area ID |
| `AISLE_ID` | varchar | 20 | Aisle ID |
| `SECTION_ID` | varchar | 20 | Section ID |
| `LEVEL_ID` | varchar | 20 | Level ID |
| `POSITION_ID` | varchar | 20 | Position ID |
| `GEO_POINT_ID` | varchar | 20 | Geographic point |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FACILITY_ID` | [`FACILITY`](#facility) | matches FACILITY_ID |
| `GEO_POINT_ID` | [`GEO_POINT`](23-ortak.md#geo_point) | matches GEO_POINT_ID |

## FACILITY_LOCATION_GEO_POINT

Geographic points of a storage location

**Primary key:** `FACILITY_ID + LOCATION_SEQ_ID + GEO_POINT_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FACILITY_ID` | varchar | 20 | Facility |
| `LOCATION_SEQ_ID` | varchar | 20 | Location number |
| `GEO_POINT_ID` | varchar | 20 | Geographic point |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LOCATION_SEQ_ID` | [`FACILITY_LOCATION`](#facility_location) | FACILITY_ID, LOCATION_SEQ_ID match together |
| `GEO_POINT_ID` | [`GEO_POINT`](23-ortak.md#geo_point) | matches GEO_POINT_ID |

## FACILITY_PARTY

Parties linked to a facility

**Primary key:** `FACILITY_ID + PARTY_ID + ROLE_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FACILITY_ID` | varchar | 20 | Facility |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FACILITY_ID` | [`FACILITY`](#facility) | matches FACILITY_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |

## FACILITY_ASSOC_TYPE

Facility association types

**Primary key:** `FACILITY_ASSOC_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FACILITY_ASSOC_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## PRODUCT_FACILITY

Minimum stock and reorder settings of a product in a facility

**Primary key:** `PRODUCT_ID + FACILITY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Product |
| `FACILITY_ID` | varchar | 20 | Facility |
| `MINIMUM_STOCK` | numeric | 18,6 | Minimum stock |
| `REORDER_QUANTITY` | numeric | 18,6 | Reorder quantity |
| `DAYS_TO_SHIP` | numeric | 20,0 | Days to ship |
| `REPLENISH_METHOD_ENUM_ID` | varchar | 20 | Replenishment method |
| `LAST_INVENTORY_COUNT` | numeric | 18,6 | Last inventory count |
| `REQUIREMENT_METHOD_ENUM_ID` | varchar | 20 | Requirement method |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `FACILITY_ID` | [`FACILITY`](#facility) | matches FACILITY_ID |
| `REQUIREMENT_METHOD_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | matches ENUM_ID |
| `REPLENISH_METHOD_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | matches ENUM_ID |

## PRODUCT_FACILITY_ASSOC

Facilities supplying each other for a product

**Primary key:** `PRODUCT_ID + FACILITY_ID + FACILITY_ID_TO + FACILITY_ASSOC_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Product |
| `FACILITY_ID` | varchar | 20 | Facility |
| `FACILITY_ID_TO` | varchar | 20 | Target facility |
| `FACILITY_ASSOC_TYPE_ID` | varchar | 20 | Facility assoc type |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |
| `TRANSIT_TIME` | numeric | 20,0 | Transit time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `FACILITY_ID` | [`FACILITY`](#facility) | matches FACILITY_ID |
| `FACILITY_ID_TO` | [`FACILITY`](#facility) | matches FACILITY_ID |
| `FACILITY_ASSOC_TYPE_ID` | [`FACILITY_ASSOC_TYPE`](#facility_assoc_type) | matches FACILITY_ASSOC_TYPE_ID |

## PRODUCT_FACILITY_LOCATION

Minimum stock settings of a product in a location

**Primary key:** `PRODUCT_ID + FACILITY_ID + LOCATION_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Product |
| `FACILITY_ID` | varchar | 20 | Facility |
| `LOCATION_SEQ_ID` | varchar | 20 | Location number |
| `MINIMUM_STOCK` | numeric | 18,6 | Minimum stock |
| `MOVE_QUANTITY` | numeric | 18,6 | Move quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `FACILITY_ID` | [`FACILITY`](#facility) | matches FACILITY_ID |
| `LOCATION_SEQ_ID` | [`FACILITY_LOCATION`](#facility_location) | FACILITY_ID, LOCATION_SEQ_ID match together |

## FACILITY_CALENDAR_TYPE

Facility calendar types

**Primary key:** `FACILITY_CALENDAR_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FACILITY_CALENDAR_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `DESCRIPTION` | varchar | 255 | Description |
