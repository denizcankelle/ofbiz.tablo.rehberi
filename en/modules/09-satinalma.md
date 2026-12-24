# Purchasing and Requirements

[← Home](../README.md) · [Türkçe](../../moduller/09-satinalma.md) · 18 tables

| Table | Description |
|---|---|
| [`SUPPLIER_PRODUCT`](#supplier_product) | Supplier prices and lead times of products |
| [`SUPPLIER_PRODUCT_FEATURE`](#supplier_product_feature) | Product features of a supplier |
| [`SUPPLIER_PREF_ORDER`](#supplier_pref_order) | Supplier preference orders |
| [`SUPPLIER_RATING_TYPE`](#supplier_rating_type) | Supplier rating types |
| [`REORDER_GUIDELINE`](#reorder_guideline) | Reorder guidelines |
| [`MARKET_INTEREST`](#market_interest) | Categories a party classification is interested in |
| [`REQUIREMENT`](#requirement) | Purchasing and production requirements |
| [`REQUIREMENT_TYPE_ATTR`](#requirement_type_attr) | Attributes of requirement types |
| [`REQUIREMENT_TYPE`](#requirement_type) | Requirement types |
| [`REQUIREMENT_STATUS`](#requirement_status) | Requirement status history |
| [`REQUIREMENT_ROLE`](#requirement_role) | Parties of requirement records and their roles |
| [`REQUIREMENT_ATTRIBUTE`](#requirement_attribute) | Attributes of requirement records |
| [`REQUIREMENT_BUDGET_ALLOCATION`](#requirement_budget_allocation) | Budget allocated to a requirement |
| [`REQUIREMENT_CUST_REQUEST`](#requirement_cust_request) | Requirements arising from customer requests |
| [`ORDER_REQUIREMENT_COMMITMENT`](#order_requirement_commitment) | Order lines fulfilling a requirement |
| [`DESIRED_FEATURE`](#desired_feature) | Features wanted in a requirement |
| [`WORK_REQUIREMENT_FULFILLMENT`](#work_requirement_fulfillment) | Work efforts fulfilling a requirement |
| [`WORK_REQ_FULF_TYPE`](#work_req_fulf_type) | Requirement fulfilment types |

## SUPPLIER_PRODUCT

Supplier prices and lead times of products

**Primary key:** `PRODUCT_ID + PARTY_ID + CURRENCY_UOM_ID + MINIMUM_ORDER_QUANTITY + AVAILABLE_FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Product |
| `PARTY_ID` | varchar | 20 | Party |
| `CURRENCY_UOM_ID` | varchar | 20 | Currency |
| `MINIMUM_ORDER_QUANTITY` | numeric | 18,6 | Minimum order quantity |
| `AVAILABLE_FROM_DATE` | timestamptz |  | First purchase date |
| `AVAILABLE_THRU_DATE` | timestamptz |  | Last purchase date |
| `SUPPLIER_PREF_ORDER_ID` | varchar | 20 | Supplier pref order |
| `SUPPLIER_RATING_TYPE_ID` | varchar | 20 | Supplier rating type |
| `STANDARD_LEAD_TIME_DAYS` | numeric | 18,6 | Standard lead time in days |
| `ORDER_QTY_INCREMENTS` | numeric | 18,6 | Order quantity increments |
| `UNITS_INCLUDED` | numeric | 18,6 | Units included |
| `QUANTITY_UOM_ID` | varchar | 20 | Quantity unit |
| `AGREEMENT_ID` | varchar | 20 | Agreement |
| `AGREEMENT_ITEM_SEQ_ID` | varchar | 20 | Agreement item number |
| `LAST_PRICE` | numeric | 18,3 | Last price |
| `SHIPPING_PRICE` | numeric | 18,3 | Shipping price |
| `SUPPLIER_PRODUCT_NAME` | varchar | 100 | Product name of the supplier |
| `SUPPLIER_PRODUCT_ID` | varchar | 60 | Product ID of the supplier |
| `CAN_DROP_SHIP` | char | 1 | Can drop ship? (`Y`, `N`) |
| `COMMENTS` | varchar | 255 | Comments |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `SUPPLIER_PREF_ORDER_ID` | [`SUPPLIER_PREF_ORDER`](#supplier_pref_order) | matches SUPPLIER_PREF_ORDER_ID |
| `SUPPLIER_RATING_TYPE_ID` | [`SUPPLIER_RATING_TYPE`](#supplier_rating_type) | matches SUPPLIER_RATING_TYPE_ID |
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `QUANTITY_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `AGREEMENT_ITEM_SEQ_ID` | [`AGREEMENT_ITEM`](03-sozlesme.md#agreement_item) | AGREEMENT_ID, AGREEMENT_ITEM_SEQ_ID match together |

## SUPPLIER_PRODUCT_FEATURE

Product features of a supplier

**Primary key:** `PARTY_ID + PRODUCT_FEATURE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Party |
| `PRODUCT_FEATURE_ID` | varchar | 20 | Product feature |
| `DESCRIPTION` | varchar | 100 | Description |
| `UOM_ID` | varchar | 20 | Unit of measure |
| `ID_CODE` | varchar | 20 | Id code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `PRODUCT_FEATURE_ID` | [`PRODUCT_FEATURE`](05-kategori.md#product_feature) | matches PRODUCT_FEATURE_ID |
| `UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |

## SUPPLIER_PREF_ORDER

Supplier preference orders

**Primary key:** `SUPPLIER_PREF_ORDER_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SUPPLIER_PREF_ORDER_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## SUPPLIER_RATING_TYPE

Supplier rating types

**Primary key:** `SUPPLIER_RATING_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SUPPLIER_RATING_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## REORDER_GUIDELINE

Reorder guidelines

**Primary key:** `REORDER_GUIDELINE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `REORDER_GUIDELINE_ID` | varchar | 20 | Record ID (primary key) |
| `PRODUCT_ID` | varchar | 20 | Product |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `FACILITY_ID` | varchar | 20 | Facility |
| `GEO_ID` | varchar | 20 | Region |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `REORDER_QUANTITY` | numeric | 18,6 | Reorder quantity |
| `REORDER_LEVEL` | numeric | 18,6 | Reorder level |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | matches FACILITY_ID |
| `GEO_ID` | [`GEO`](23-ortak.md#geo) | matches GEO_ID |

## MARKET_INTEREST

Categories a party classification is interested in

**Primary key:** `PRODUCT_CATEGORY_ID + PARTY_CLASSIFICATION_GROUP_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Product category |
| `PARTY_CLASSIFICATION_GROUP_ID` | varchar | 20 | Party classification group |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](05-kategori.md#product_category) | matches PRODUCT_CATEGORY_ID |
| `PARTY_CLASSIFICATION_GROUP_ID` | [`PARTY_CLASSIFICATION_GROUP`](01-kisi.md#party_classification_group) | matches PARTY_CLASSIFICATION_GROUP_ID |

## REQUIREMENT

Purchasing and production requirements

**Primary key:** `REQUIREMENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `REQUIREMENT_ID` | varchar | 20 | Record ID (primary key) |
| `REQUIREMENT_TYPE_ID` | varchar | 20 | Requirement type |
| `FACILITY_ID` | varchar | 20 | Facility |
| `DELIVERABLE_ID` | varchar | 20 | Deliverable |
| `FIXED_ASSET_ID` | varchar | 20 | Fixed asset |
| `PRODUCT_ID` | varchar | 20 | Product |
| `STATUS_ID` | varchar | 20 | Status code |
| `DESCRIPTION` | varchar | 255 | Description |
| `REQUIREMENT_START_DATE` | timestamptz |  | Requirement start date |
| `REQUIRED_BY_DATE` | timestamptz |  | Required by |
| `ESTIMATED_BUDGET` | numeric | 18,2 | Estimated budget |
| `QUANTITY` | numeric | 18,6 | Quantity |
| `USE_CASE` | text |  | Use case |
| `REASON` | varchar | 255 | Reason |
| `CREATED_DATE` | timestamptz |  | Creation date |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Created by user |
| `LAST_MODIFIED_DATE` | timestamptz |  | Last modified date |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Last modified by user |
| `FACILITY_ID_TO` | varchar | 20 | Target facility |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `REQUIREMENT_TYPE_ID` | [`REQUIREMENT_TYPE`](#requirement_type) | matches REQUIREMENT_TYPE_ID |
| `FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | matches FACILITY_ID |
| `DELIVERABLE_ID` | [`DELIVERABLE`](19-is.md#deliverable) | matches DELIVERABLE_ID |
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](17-varlik.md#fixed_asset) | matches FIXED_ASSET_ID |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |

## REQUIREMENT_TYPE_ATTR

Attributes of requirement types

**Primary key:** `REQUIREMENT_TYPE_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `REQUIREMENT_TYPE_ID` | varchar | 20 | Requirement type |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `REQUIREMENT_TYPE_ID` | [`REQUIREMENT_TYPE`](#requirement_type) | matches REQUIREMENT_TYPE_ID |

## REQUIREMENT_TYPE

Requirement types

**Primary key:** `REQUIREMENT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `REQUIREMENT_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## REQUIREMENT_STATUS

Requirement status history

**Primary key:** `REQUIREMENT_ID + STATUS_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `REQUIREMENT_ID` | varchar | 20 | Requirement |
| `STATUS_ID` | varchar | 20 | Status code |
| `STATUS_DATE` | timestamptz |  | Status date |
| `CHANGE_BY_USER_LOGIN_ID` | varchar | 255 | Changed by user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `REQUIREMENT_ID` | [`REQUIREMENT`](#requirement) | matches REQUIREMENT_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `CHANGE_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |

## REQUIREMENT_ROLE

Parties of requirement records and their roles

**Primary key:** `REQUIREMENT_ID + PARTY_ID + ROLE_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `REQUIREMENT_ID` | varchar | 20 | Requirement |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `REQUIREMENT_ID` | [`REQUIREMENT`](#requirement) | matches REQUIREMENT_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |

## REQUIREMENT_ATTRIBUTE

Attributes of requirement records

**Primary key:** `REQUIREMENT_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `REQUIREMENT_ID` | varchar | 20 | Requirement |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |
| `ATTR_DESCRIPTION` | varchar | 255 | Attribute description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `REQUIREMENT_ID` | [`REQUIREMENT`](#requirement) | matches REQUIREMENT_ID |

## REQUIREMENT_BUDGET_ALLOCATION

Budget allocated to a requirement

**Primary key:** `BUDGET_ID + BUDGET_ITEM_SEQ_ID + REQUIREMENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BUDGET_ID` | varchar | 20 | Budget |
| `BUDGET_ITEM_SEQ_ID` | varchar | 20 | Budget item number |
| `REQUIREMENT_ID` | varchar | 20 | Requirement |
| `AMOUNT` | numeric | 18,2 | Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BUDGET_ID` | [`BUDGET`](16-muhasebe.md#budget) | matches BUDGET_ID |
| `BUDGET_ITEM_SEQ_ID` | [`BUDGET_ITEM`](16-muhasebe.md#budget_item) | BUDGET_ID, BUDGET_ITEM_SEQ_ID match together |
| `REQUIREMENT_ID` | [`REQUIREMENT`](#requirement) | matches REQUIREMENT_ID |

## REQUIREMENT_CUST_REQUEST

Requirements arising from customer requests

**Primary key:** `CUST_REQUEST_ID + CUST_REQUEST_ITEM_SEQ_ID + REQUIREMENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CUST_REQUEST_ID` | varchar | 20 | Customer request |
| `CUST_REQUEST_ITEM_SEQ_ID` | varchar | 20 | Request line number |
| `REQUIREMENT_ID` | varchar | 20 | Requirement |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CUST_REQUEST_ID` | [`CUST_REQUEST`](11-teklif.md#cust_request) | matches CUST_REQUEST_ID |
| `CUST_REQUEST_ITEM_SEQ_ID` | [`CUST_REQUEST_ITEM`](11-teklif.md#cust_request_item) | CUST_REQUEST_ID, CUST_REQUEST_ITEM_SEQ_ID match together |
| `REQUIREMENT_ID` | [`REQUIREMENT`](#requirement) | matches REQUIREMENT_ID |

## ORDER_REQUIREMENT_COMMITMENT

Order lines fulfilling a requirement

**Primary key:** `ORDER_ID + ORDER_ITEM_SEQ_ID + REQUIREMENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Order |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Order line number |
| `REQUIREMENT_ID` | varchar | 20 | Requirement |
| `QUANTITY` | numeric | 18,6 | Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](10-siparis.md#order_header) | matches ORDER_ID |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](10-siparis.md#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID match together |
| `REQUIREMENT_ID` | [`REQUIREMENT`](#requirement) | matches REQUIREMENT_ID |

## DESIRED_FEATURE

Features wanted in a requirement

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `DESIRED_FEATURE_ID + REQUIREMENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `REQUIREMENT_ID` | varchar | 20 | Requirement |
| `PRODUCT_FEATURE_ID` | varchar | 20 | Product feature |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `REQUIREMENT_ID` | [`REQUIREMENT`](#requirement) | matches REQUIREMENT_ID |
| `PRODUCT_FEATURE_ID` | [`PRODUCT_FEATURE`](05-kategori.md#product_feature) | matches PRODUCT_FEATURE_ID |

## WORK_REQUIREMENT_FULFILLMENT

Work efforts fulfilling a requirement

**Primary key:** `REQUIREMENT_ID + WORK_EFFORT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `REQUIREMENT_ID` | varchar | 20 | Requirement |
| `WORK_EFFORT_ID` | varchar | 20 | Work effort |
| `WORK_REQ_FULF_TYPE_ID` | varchar | 20 | Work req fulf type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `REQUIREMENT_ID` | [`REQUIREMENT`](#requirement) | matches REQUIREMENT_ID |
| `WORK_EFFORT_ID` | [`WORK_EFFORT`](19-is.md#work_effort) | matches WORK_EFFORT_ID |
| `WORK_REQ_FULF_TYPE_ID` | [`WORK_REQ_FULF_TYPE`](#work_req_fulf_type) | matches WORK_REQ_FULF_TYPE_ID |

## WORK_REQ_FULF_TYPE

Requirement fulfilment types

**Primary key:** `WORK_REQ_FULF_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WORK_REQ_FULF_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |
