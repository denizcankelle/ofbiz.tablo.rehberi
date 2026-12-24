# Fixed Assets

[← Home](../README.md) · [Türkçe](../../moduller/17-varlik.md) · 22 tables

| Table | Description |
|---|---|
| [`FIXED_ASSET`](#fixed_asset) | Fixed assets, machines, vehicles |
| [`FIXED_ASSET_TYPE_ATTR`](#fixed_asset_type_attr) | Attributes of fixed asset types |
| [`FIXED_ASSET_TYPE`](#fixed_asset_type) | Fixed asset types |
| [`FIXED_ASSET_ATTRIBUTE`](#fixed_asset_attribute) | Attributes of fixed asset records |
| [`FIXED_ASSET_DEP_METHOD`](#fixed_asset_dep_method) | Depreciation methods |
| [`FIXED_ASSET_GEO_POINT`](#fixed_asset_geo_point) | Locations of a fixed asset |
| [`FIXED_ASSET_IDENT`](#fixed_asset_ident) | Identification numbers of a fixed asset |
| [`FIXED_ASSET_IDENT_TYPE`](#fixed_asset_ident_type) | Fixed asset identification types |
| [`FIXED_ASSET_MAINT`](#fixed_asset_maint) | Maintenance of fixed assets |
| [`FIXED_ASSET_MAINT_ORDER`](#fixed_asset_maint_order) | Orders placed for maintenance |
| [`FIXED_ASSET_METER`](#fixed_asset_meter) | Meter readings of fixed assets |
| [`FIXED_ASSET_PRODUCT`](#fixed_asset_product) | Products linked to a fixed asset |
| [`FIXED_ASSET_TYPE_GL_ACCOUNT`](#fixed_asset_type_gl_account) | Ledger accounts of a fixed asset type |
| [`FIXED_ASSET_REGISTRATION`](#fixed_asset_registration) | Registrations of a fixed asset |
| [`FIXED_ASSET_STD_COST`](#fixed_asset_std_cost) | Standard costs of a fixed asset |
| [`PARTY_FIXED_ASSET_ASSIGNMENT`](#party_fixed_asset_assignment) | Assignments of fixed assets to parties |
| [`ACCOMMODATION_CLASS`](#accommodation_class) | Accommodation classes |
| [`ACCOMMODATION_MAP`](#accommodation_map) | Accommodation maps |
| [`ACCOMMODATION_MAP_TYPE`](#accommodation_map_type) | Accommodation map types |
| [`ACCOMMODATION_SPOT`](#accommodation_spot) | Accommodation spots |
| [`FIXED_ASSET_PRODUCT_TYPE`](#fixed_asset_product_type) | Fixed asset product types |
| [`FIXED_ASSET_STD_COST_TYPE`](#fixed_asset_std_cost_type) | Fixed asset standard cost types |

## FIXED_ASSET

Fixed assets, machines, vehicles

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `FIXED_ASSET_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIXED_ASSET_ID` | varchar | 20 | Record ID (primary key) |
| `FIXED_ASSET_TYPE_ID` | varchar | 20 | Fixed asset type |
| `PARENT_FIXED_ASSET_ID` | varchar | 20 | Parent fixed asset |
| `INSTANCE_OF_PRODUCT_ID` | varchar | 20 | Product it is an instance of |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `FIXED_ASSET_NAME` | varchar | 100 | Fixed asset name |
| `ACQUIRE_ORDER_ID` | varchar | 20 | Purchase order |
| `DATE_ACQUIRED` | timestamptz |  | Acquisition date |
| `DATE_LAST_SERVICED` | timestamptz |  | Last service date |
| `DATE_NEXT_SERVICE` | timestamptz |  | Next service date |
| `EXPECTED_END_OF_LIFE` | date |  | Expected end of life |
| `ACTUAL_END_OF_LIFE` | date |  | Actual end of life |
| `PRODUCTION_CAPACITY` | numeric | 18,6 | Production capacity |
| `UOM_ID` | varchar | 20 | Unit of measure |
| `CALENDAR_ID` | varchar | 20 | Production calendar |
| `SERIAL_NUMBER` | varchar | 255 | Serial number |
| `LOCATED_AT_FACILITY_ID` | varchar | 20 | Facility it is located at |
| `SALVAGE_VALUE` | numeric | 18,2 | Salvage value |
| `DEPRECIATION` | numeric | 18,2 | Accumulated depreciation |
| `PURCHASE_COST` | numeric | 18,2 | Purchase cost |
| `PURCHASE_COST_UOM_ID` | varchar | 20 | Currency of the purchase cost |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FIXED_ASSET_TYPE_ID` | [`FIXED_ASSET_TYPE`](#fixed_asset_type) | matches FIXED_ASSET_TYPE_ID |
| `INSTANCE_OF_PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |
| `ACQUIRE_ORDER_ID` | [`ORDER_HEADER`](10-siparis.md#order_header) | matches ORDER_ID |
| `UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `CALENDAR_ID` | [`TECH_DATA_CALENDAR`](18-uretim.md#tech_data_calendar) | matches CALENDAR_ID |
| `LOCATED_AT_FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | matches FACILITY_ID |

## FIXED_ASSET_TYPE_ATTR

Attributes of fixed asset types

**Primary key:** `FIXED_ASSET_TYPE_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIXED_ASSET_TYPE_ID` | varchar | 20 | Fixed asset type |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FIXED_ASSET_TYPE_ID` | [`FIXED_ASSET_TYPE`](#fixed_asset_type) | matches FIXED_ASSET_TYPE_ID |

## FIXED_ASSET_TYPE

Fixed asset types

**Primary key:** `FIXED_ASSET_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIXED_ASSET_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## FIXED_ASSET_ATTRIBUTE

Attributes of fixed asset records

**Primary key:** `FIXED_ASSET_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIXED_ASSET_ID` | varchar | 20 | Fixed asset |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |
| `ATTR_DESCRIPTION` | varchar | 255 | Attribute description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](#fixed_asset) | matches FIXED_ASSET_ID |

## FIXED_ASSET_DEP_METHOD

Depreciation methods

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `DEPRECIATION_CUSTOM_METHOD_ID + FIXED_ASSET_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIXED_ASSET_ID` | varchar | 20 | Fixed asset |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](#fixed_asset) | matches FIXED_ASSET_ID |

## FIXED_ASSET_GEO_POINT

Locations of a fixed asset

**Primary key:** `FIXED_ASSET_ID + GEO_POINT_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIXED_ASSET_ID` | varchar | 20 | Fixed asset |
| `GEO_POINT_ID` | varchar | 20 | Geographic point |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](#fixed_asset) | matches FIXED_ASSET_ID |
| `GEO_POINT_ID` | [`GEO_POINT`](23-ortak.md#geo_point) | matches GEO_POINT_ID |

## FIXED_ASSET_IDENT

Identification numbers of a fixed asset

**Primary key:** `FIXED_ASSET_ID + FIXED_ASSET_IDENT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIXED_ASSET_ID` | varchar | 20 | Fixed asset |
| `FIXED_ASSET_IDENT_TYPE_ID` | varchar | 20 | Type code |
| `ID_VALUE` | varchar | 255 | Value of the identification |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](#fixed_asset) | matches FIXED_ASSET_ID |
| `FIXED_ASSET_IDENT_TYPE_ID` | [`FIXED_ASSET_IDENT_TYPE`](#fixed_asset_ident_type) | matches FIXED_ASSET_IDENT_TYPE_ID |

## FIXED_ASSET_IDENT_TYPE

Fixed asset identification types

**Primary key:** `FIXED_ASSET_IDENT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIXED_ASSET_IDENT_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## FIXED_ASSET_MAINT

Maintenance of fixed assets

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `FIXED_ASSET_ID + MAINT_HIST_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIXED_ASSET_ID` | varchar | 20 | Fixed asset |
| `MAINT_HIST_SEQ_ID` | varchar | 20 | Maintenance number |
| `STATUS_ID` | varchar | 20 | Status code |
| `PRODUCT_MAINT_TYPE_ID` | varchar | 20 | Product maint type |
| `PRODUCT_MAINT_SEQ_ID` | varchar | 20 | Maintenance plan number |
| `SCHEDULE_WORK_EFFORT_ID` | varchar | 20 | Scheduled work effort |
| `INTERVAL_QUANTITY` | numeric | 18,6 | Interval |
| `INTERVAL_UOM_ID` | varchar | 20 | Unit of the interval |
| `PURCHASE_ORDER_ID` | varchar | 20 | Purchase order |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](#fixed_asset) | matches FIXED_ASSET_ID |
| `PRODUCT_MAINT_TYPE_ID` | [`PRODUCT_MAINT_TYPE`](04-urun.md#product_maint_type) | matches PRODUCT_MAINT_TYPE_ID |
| `SCHEDULE_WORK_EFFORT_ID` | [`WORK_EFFORT`](19-is.md#work_effort) | matches WORK_EFFORT_ID |
| `INTERVAL_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `PURCHASE_ORDER_ID` | [`ORDER_HEADER`](10-siparis.md#order_header) | matches ORDER_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |

## FIXED_ASSET_MAINT_ORDER

Orders placed for maintenance

**Primary key:** `FIXED_ASSET_ID + MAINT_HIST_SEQ_ID + ORDER_ID + ORDER_ITEM_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIXED_ASSET_ID` | varchar | 20 | Fixed asset |
| `MAINT_HIST_SEQ_ID` | varchar | 20 | Maintenance number |
| `ORDER_ID` | varchar | 20 | Order |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Order line number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](#fixed_asset) | matches FIXED_ASSET_ID |
| `ORDER_ID` | [`ORDER_HEADER`](10-siparis.md#order_header) | matches ORDER_ID |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](10-siparis.md#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID match together |

## FIXED_ASSET_METER

Meter readings of fixed assets

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `FIXED_ASSET_ID + PRODUCT_METER_TYPE_ID + READING_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIXED_ASSET_ID` | varchar | 20 | Fixed asset |
| `PRODUCT_METER_TYPE_ID` | varchar | 20 | Product meter type |
| `READING_DATE` | timestamptz |  | Reading date |
| `METER_VALUE` | numeric | 18,6 | Meter value |
| `MAINT_HIST_SEQ_ID` | varchar | 20 | Maintenance number |
| `WORK_EFFORT_ID` | varchar | 20 | Work effort |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `MAINT_HIST_SEQ_ID` | [`FIXED_ASSET_MAINT`](#fixed_asset_maint) | FIXED_ASSET_ID, MAINT_HIST_SEQ_ID match together |
| `PRODUCT_METER_TYPE_ID` | [`PRODUCT_METER_TYPE`](04-urun.md#product_meter_type) | matches PRODUCT_METER_TYPE_ID |

## FIXED_ASSET_PRODUCT

Products linked to a fixed asset

**Primary key:** `FIXED_ASSET_ID + PRODUCT_ID + FIXED_ASSET_PRODUCT_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIXED_ASSET_ID` | varchar | 20 | Fixed asset |
| `PRODUCT_ID` | varchar | 20 | Product |
| `FIXED_ASSET_PRODUCT_TYPE_ID` | varchar | 20 | Type code |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `COMMENTS` | varchar | 255 | Comments |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |
| `QUANTITY` | numeric | 18,6 | Quantity |
| `QUANTITY_UOM_ID` | varchar | 20 | Quantity unit |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](#fixed_asset) | matches FIXED_ASSET_ID |
| `FIXED_ASSET_PRODUCT_TYPE_ID` | [`FIXED_ASSET_PRODUCT_TYPE`](#fixed_asset_product_type) | matches FIXED_ASSET_PRODUCT_TYPE_ID |
| `QUANTITY_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |

## FIXED_ASSET_TYPE_GL_ACCOUNT

Ledger accounts of a fixed asset type

**Primary key:** `FIXED_ASSET_TYPE_ID + FIXED_ASSET_ID + ORGANIZATION_PARTY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIXED_ASSET_TYPE_ID` | varchar | 20 | Fixed asset type |
| `FIXED_ASSET_ID` | varchar | 20 | Fixed asset |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Organization (company whose books are kept) |
| `ASSET_GL_ACCOUNT_ID` | varchar | 20 | Asset account |
| `ACC_DEP_GL_ACCOUNT_ID` | varchar | 20 | Accumulated depreciation account |
| `DEP_GL_ACCOUNT_ID` | varchar | 20 | Depreciation expense account |
| `PROFIT_GL_ACCOUNT_ID` | varchar | 20 | Profit account |
| `LOSS_GL_ACCOUNT_ID` | varchar | 20 | Loss account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FIXED_ASSET_TYPE_ID` | [`FIXED_ASSET_TYPE`](#fixed_asset_type) | matches FIXED_ASSET_TYPE_ID |
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](#fixed_asset) | matches FIXED_ASSET_ID |
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ASSET_GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | matches GL_ACCOUNT_ID |
| `ACC_DEP_GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | matches GL_ACCOUNT_ID |
| `DEP_GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | matches GL_ACCOUNT_ID |
| `PROFIT_GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | matches GL_ACCOUNT_ID |
| `LOSS_GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | matches GL_ACCOUNT_ID |

## FIXED_ASSET_REGISTRATION

Registrations of a fixed asset

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `FIXED_ASSET_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIXED_ASSET_ID` | varchar | 20 | Fixed asset |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `REGISTRATION_DATE` | timestamptz |  | Registration date |
| `REGISTRATION_NUMBER` | varchar | 255 | Registration number |
| `LICENSE_NUMBER` | varchar | 255 | License number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](#fixed_asset) | matches FIXED_ASSET_ID |

## FIXED_ASSET_STD_COST

Standard costs of a fixed asset

**Primary key:** `FIXED_ASSET_ID + FIXED_ASSET_STD_COST_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIXED_ASSET_ID` | varchar | 20 | Fixed asset |
| `FIXED_ASSET_STD_COST_TYPE_ID` | varchar | 20 | Type code |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `AMOUNT_UOM_ID` | varchar | 20 | Currency of the amount |
| `AMOUNT` | numeric | 18,2 | Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](#fixed_asset) | matches FIXED_ASSET_ID |
| `FIXED_ASSET_STD_COST_TYPE_ID` | [`FIXED_ASSET_STD_COST_TYPE`](#fixed_asset_std_cost_type) | matches FIXED_ASSET_STD_COST_TYPE_ID |
| `AMOUNT_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |

## PARTY_FIXED_ASSET_ASSIGNMENT

Assignments of fixed assets to parties

**Primary key:** `PARTY_ID + ROLE_TYPE_ID + FIXED_ASSET_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `FIXED_ASSET_ID` | varchar | 20 | Fixed asset |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `ALLOCATED_DATE` | timestamptz |  | Date allocated |
| `STATUS_ID` | varchar | 20 | Status code |
| `COMMENTS` | varchar | 255 | Comments |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](#fixed_asset) | matches FIXED_ASSET_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |

## ACCOMMODATION_CLASS

Accommodation classes

**Primary key:** `ACCOMMODATION_CLASS_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ACCOMMODATION_CLASS_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_CLASS_ID` | varchar | 20 | Parent class |
| `DESCRIPTION` | varchar | 255 | Description |

## ACCOMMODATION_MAP

Accommodation maps

**Primary key:** `ACCOMMODATION_MAP_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ACCOMMODATION_MAP_ID` | varchar | 20 | Record ID (primary key) |
| `ACCOMMODATION_CLASS_ID` | varchar | 20 | Accommodation class |
| `FIXED_ASSET_ID` | varchar | 20 | Fixed asset |
| `ACCOMMODATION_MAP_TYPE_ID` | varchar | 20 | Accommodation map type |
| `NUMBER_OF_SPACES` | numeric | 20,0 | Number of spaces |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ACCOMMODATION_CLASS_ID` | [`ACCOMMODATION_CLASS`](#accommodation_class) | matches ACCOMMODATION_CLASS_ID |
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](#fixed_asset) | matches FIXED_ASSET_ID |
| `ACCOMMODATION_MAP_TYPE_ID` | [`ACCOMMODATION_MAP_TYPE`](#accommodation_map_type) | matches ACCOMMODATION_MAP_TYPE_ID |

## ACCOMMODATION_MAP_TYPE

Accommodation map types

**Primary key:** `ACCOMMODATION_MAP_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ACCOMMODATION_MAP_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## ACCOMMODATION_SPOT

Accommodation spots

**Primary key:** `ACCOMMODATION_SPOT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ACCOMMODATION_SPOT_ID` | varchar | 20 | Record ID (primary key) |
| `ACCOMMODATION_CLASS_ID` | varchar | 20 | Accommodation class |
| `FIXED_ASSET_ID` | varchar | 20 | Fixed asset |
| `NUMBER_OF_SPACES` | numeric | 20,0 | Number of spaces |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ACCOMMODATION_CLASS_ID` | [`ACCOMMODATION_CLASS`](#accommodation_class) | matches ACCOMMODATION_CLASS_ID |
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](#fixed_asset) | matches FIXED_ASSET_ID |

## FIXED_ASSET_PRODUCT_TYPE

Fixed asset product types

**Primary key:** `FIXED_ASSET_PRODUCT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIXED_ASSET_PRODUCT_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## FIXED_ASSET_STD_COST_TYPE

Fixed asset standard cost types

**Primary key:** `FIXED_ASSET_STD_COST_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIXED_ASSET_STD_COST_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |
