# Products

[← Home](../README.md) · [Türkçe](../../moduller/04-urun.md) · 34 tables

| Table | Description |
|---|---|
| [`PRODUCT`](#product) | Products and services |
| [`PRODUCT_TYPE_ATTR`](#product_type_attr) | Attributes of product types |
| [`PRODUCT_TYPE`](#product_type) | Product types |
| [`PRODUCT_KEYWORD_NEW`](#product_keyword_new) | Keywords used to search product records |
| [`PRODUCT_CONTENT_TYPE`](#product_content_type) | Product content types |
| [`PRODUCT_CONTENT`](#product_content) | Content linked to product records (documents, images, text) |
| [`PRODUCT_ATTRIBUTE`](#product_attribute) | Attributes of product records |
| [`PRODUCT_ROLE`](#product_role) | Parties of product records and their roles |
| [`PRODUCT_ASSOC`](#product_assoc) | Product associations: variants, bills of materials, substitutes, cross-sells |
| [`GOOD_IDENTIFICATION`](#good_identification) | Barcodes and other codes of a product |
| [`PRODUCT_CALCULATED_INFO`](#product_calculated_info) | Calculated sales and view counts of a product |
| [`PRODUCT_GEO`](#product_geo) | Regions where a product can be sold |
| [`PRODUCT_GL_ACCOUNT`](#product_gl_account) | Ledger accounts of a product |
| [`PRODUCT_METER`](#product_meter) | Meters on a product |
| [`PRODUCT_MAINT`](#product_maint) | Maintenance plan of a product |
| [`PRODUCT_REVIEW`](#product_review) | Customer reviews |
| [`PRODUCT_SEARCH_CONSTRAINT`](#product_search_constraint) | Filters used in product searches |
| [`PRODUCT_SEARCH_RESULT`](#product_search_result) | Product searches made |
| [`PRODUCT_GROUP_ORDER`](#product_group_order) | Group order campaigns |
| [`VENDOR_PRODUCT`](#vendor_product) | Products of marketplace vendors |
| [`PRODUCT_CONFIG`](#product_config) | Questions of a configurable product |
| [`PRODUCT_CONFIG_ITEM`](#product_config_item) | Configuration items |
| [`PRODUCT_CONFIG_OPTION`](#product_config_option) | Configuration options |
| [`PRODUCT_CONFIG_OPTION_IACTN`](#product_config_option_iactn) | Interactions between configuration options |
| [`PRODUCT_CONFIG_PRODUCT`](#product_config_product) | Products included in a configuration option |
| [`PRODUCT_CONFIG_CONFIG`](#product_config_config) | Configurations chosen by customers |
| [`PRODUCT_CONFIG_STATS`](#product_config_stats) | How often each configuration was chosen |
| [`CONFIG_OPTION_PRODUCT_OPTION`](#config_option_product_option) | Sub-options of a product in a configuration option |
| [`PROD_CONF_ITEM_CONTENT`](#prod_conf_item_content) | Content of a configuration item |
| [`PROD_CONF_ITEM_CONTENT_TYPE`](#prod_conf_item_content_type) | Configuration item content types |
| [`GOOD_IDENTIFICATION_TYPE`](#good_identification_type) | Product identification types (EAN, UPC, SKU) |
| [`PRODUCT_ASSOC_TYPE`](#product_assoc_type) | Product association types |
| [`PRODUCT_METER_TYPE`](#product_meter_type) | Meter types |
| [`PRODUCT_MAINT_TYPE`](#product_maint_type) | Maintenance types |

## PRODUCT

Products and services

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PRODUCT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Record ID (primary key) |
| `PRODUCT_TYPE_ID` | varchar | 20 | Product type |
| `PRIMARY_PRODUCT_CATEGORY_ID` | varchar | 20 | Primary category |
| `FACILITY_ID` | varchar | 20 | Facility |
| `INTRODUCTION_DATE` | timestamptz |  | Introduction date |
| `RELEASE_DATE` | timestamptz |  | Release date |
| `SUPPORT_DISCONTINUATION_DATE` | timestamptz |  | End of support date |
| `SALES_DISCONTINUATION_DATE` | timestamptz |  | End of sales date |
| `INTERNAL_NAME` | varchar | 255 | Internal name |
| `BRAND_NAME` | varchar | 100 | Brand name |
| `COMMENTS` | varchar | 255 | Comments |
| `PRODUCT_NAME` | varchar | 100 | Product name shown to customers |
| `DESCRIPTION` | varchar | 255 | Description |
| `LONG_DESCRIPTION` | text |  | Long description |
| `PRICE_DETAIL_TEXT` | varchar | 255 | Price detail text |
| `SMALL_IMAGE_URL` | varchar | 2000 | Small image |
| `MEDIUM_IMAGE_URL` | varchar | 2000 | Medium image |
| `LARGE_IMAGE_URL` | varchar | 2000 | Large image |
| `DETAIL_IMAGE_URL` | varchar | 2000 | Detail image |
| `ORIGINAL_IMAGE_URL` | varchar | 2000 | Original image |
| `DETAIL_SCREEN` | varchar | 255 | Detail screen |
| `INVENTORY_MESSAGE` | varchar | 255 | Inventory message |
| `INVENTORY_ITEM_TYPE_ID` | varchar | 20 | Inventory item type |
| `REQUIRE_INVENTORY` | char | 1 | Stock required? (`Y`, `N`) |
| `QUANTITY_UOM_ID` | varchar | 20 | Quantity unit |
| `QUANTITY_INCLUDED` | numeric | 18,6 | Quantity included |
| `PIECES_INCLUDED` | numeric | 20,0 | Pieces included |
| `REQUIRE_AMOUNT` | char | 1 | Amount required? (`Y`, `N`) |
| `FIXED_AMOUNT` | numeric | 18,2 | Fixed amount |
| `WEIGHT_UOM_ID` | varchar | 20 | Weight unit |
| `SHIPPING_WEIGHT` | numeric | 18,6 | Shipping weight |
| `PRODUCT_WEIGHT` | numeric | 18,6 | Product weight |
| `HEIGHT_UOM_ID` | varchar | 20 | Height unit |
| `PRODUCT_HEIGHT` | numeric | 18,6 | Product height |
| `SHIPPING_HEIGHT` | numeric | 18,6 | Shipping height |
| `WIDTH_UOM_ID` | varchar | 20 | Width unit |
| `PRODUCT_WIDTH` | numeric | 18,6 | Product width |
| `SHIPPING_WIDTH` | numeric | 18,6 | Shipping width |
| `DEPTH_UOM_ID` | varchar | 20 | Depth unit |
| `PRODUCT_DEPTH` | numeric | 18,6 | Product depth |
| `SHIPPING_DEPTH` | numeric | 18,6 | Shipping depth |
| `DIAMETER_UOM_ID` | varchar | 20 | Diameter unit |
| `PRODUCT_DIAMETER` | numeric | 18,6 | Product diameter |
| `PRODUCT_RATING` | numeric | 18,6 | Rating given |
| `RETURNABLE` | char | 1 | Returnable? (`Y`, `N`) |
| `TAXABLE` | char | 1 | Taxable? (`Y`, `N`) |
| `CHARGE_SHIPPING` | char | 1 | Shipping charged? (`Y`, `N`) |
| `INCLUDE_IN_PROMOTIONS` | char | 1 | Included in promotions? (`Y`, `N`) |
| `IS_VIRTUAL` | char | 1 | Virtual (parent) product? (`Y`, `N`) |
| `IS_VARIANT` | char | 1 | Variant? (`Y`, `N`) |
| `ORIGIN_GEO_ID` | varchar | 20 | Country of origin |
| `REQUIREMENT_METHOD_ENUM_ID` | varchar | 20 | Requirement method |
| `BILL_OF_MATERIAL_LEVEL` | numeric | 20,0 | Bill of materials level |
| `RESERV_MAX_PERSONS` | numeric | 18,6 | Maximum number of persons |
| `RESERV2ND_P_P_PERC` | numeric | 18,6 | Price percentage for the second person |
| `RESERV_NTH_P_P_PERC` | numeric | 18,6 | Price percentage for further persons |
| `CONFIG_ID` | varchar | 20 | Configuration ID |
| `CREATED_DATE` | timestamptz |  | Creation date |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Created by user |
| `LAST_MODIFIED_DATE` | timestamptz |  | Last modified date |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Last modified by user |
| `IN_SHIPPING_BOX` | char | 1 | Shipped in its own box? (`Y`, `N`) |
| `ORDER_DECIMAL_QUANTITY` | char | 1 | Decimal quantities allowed? (`Y`, `N`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_TYPE_ID` | [`PRODUCT_TYPE`](#product_type) | matches PRODUCT_TYPE_ID |
| `PRIMARY_PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](05-kategori.md#product_category) | matches PRODUCT_CATEGORY_ID |
| `FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | matches FACILITY_ID |
| `QUANTITY_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `WEIGHT_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `HEIGHT_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `WIDTH_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `DEPTH_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `DIAMETER_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `REQUIREMENT_METHOD_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | matches ENUM_ID |
| `ORIGIN_GEO_ID` | [`GEO`](23-ortak.md#geo) | matches GEO_ID |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |
| `LAST_MODIFIED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |
| `INVENTORY_ITEM_TYPE_ID` | [`INVENTORY_ITEM_TYPE`](08-stok.md#inventory_item_type) | matches INVENTORY_ITEM_TYPE_ID |

## PRODUCT_TYPE_ATTR

Attributes of product types

**Primary key:** `PRODUCT_TYPE_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_TYPE_ID` | varchar | 20 | Product type |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_TYPE_ID` | [`PRODUCT_TYPE`](#product_type) | matches PRODUCT_TYPE_ID |

## PRODUCT_TYPE

Product types

**Primary key:** `PRODUCT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `IS_PHYSICAL` | char | 1 | Physical? (`Y`, `N`) |
| `IS_DIGITAL` | char | 1 | Digital? (`Y`, `N`) |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## PRODUCT_KEYWORD_NEW

Keywords used to search product records

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PRODUCT_ID + KEYWORD + KEYWORD_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Product |
| `KEYWORD` | varchar | 60 | Keyword |
| `RELEVANCY_WEIGHT` | numeric | 20,0 | Relevancy weight |
| `STATUS_ID` | varchar | 20 | Status code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](#product) | matches PRODUCT_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |

## PRODUCT_CONTENT_TYPE

Product content types

**Primary key:** `PRODUCT_CONTENT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_CONTENT_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## PRODUCT_CONTENT

Content linked to product records (documents, images, text)

**Primary key:** `PRODUCT_ID + CONTENT_ID + PRODUCT_CONTENT_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Product |
| `CONTENT_ID` | varchar | 20 | Content |
| `PRODUCT_CONTENT_TYPE_ID` | varchar | 20 | Product content type |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `PURCHASE_FROM_DATE` | timestamptz |  | First purchase date |
| `PURCHASE_THRU_DATE` | timestamptz |  | Last purchase date |
| `USE_COUNT_LIMIT` | numeric | 20,0 | Use count limit |
| `USE_TIME` | numeric | 20,0 | Use time |
| `USE_TIME_UOM_ID` | varchar | 20 | Unit of the use time |
| `USE_ROLE_TYPE_ID` | varchar | 20 | Role of the user |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](#product) | matches PRODUCT_ID |
| `CONTENT_ID` | [`CONTENT`](22-icerik.md#content) | matches CONTENT_ID |
| `PRODUCT_CONTENT_TYPE_ID` | [`PRODUCT_CONTENT_TYPE`](#product_content_type) | matches PRODUCT_CONTENT_TYPE_ID |
| `USE_ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `USE_TIME_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |

## PRODUCT_ATTRIBUTE

Attributes of product records

**Primary key:** `PRODUCT_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Product |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |
| `ATTR_TYPE` | varchar | 255 | Attribute type |
| `ATTR_DESCRIPTION` | varchar | 255 | Attribute description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](#product) | matches PRODUCT_ID |

## PRODUCT_ROLE

Parties of product records and their roles

**Primary key:** `PRODUCT_ID + PARTY_ID + ROLE_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Product |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |
| `COMMENTS` | varchar | 255 | Comments |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |
| `PRODUCT_ID` | [`PRODUCT`](#product) | matches PRODUCT_ID |

## PRODUCT_ASSOC

Product associations: variants, bills of materials, substitutes, cross-sells

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PRODUCT_ID + PRODUCT_ID_TO + PRODUCT_ASSOC_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Main product |
| `PRODUCT_ID_TO` | varchar | 20 | Associated product or component |
| `PRODUCT_ASSOC_TYPE_ID` | varchar | 20 | Product assoc type |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |
| `REASON` | varchar | 255 | Reason |
| `QUANTITY` | numeric | 18,6 | Quantity (component quantity in a bill of materials) |
| `SCRAP_FACTOR` | numeric | 18,6 | Scrap factor (percent) |
| `INSTRUCTION` | varchar | 255 | Production instruction |
| `ROUTING_WORK_EFFORT_ID` | varchar | 20 | Routing work effort |
| `RECURRENCE_INFO_ID` | varchar | 20 | Recurrence info |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_ASSOC_TYPE_ID` | [`PRODUCT_ASSOC_TYPE`](#product_assoc_type) | matches PRODUCT_ASSOC_TYPE_ID |
| `PRODUCT_ID` | [`PRODUCT`](#product) | matches PRODUCT_ID |
| `PRODUCT_ID_TO` | [`PRODUCT`](#product) | matches PRODUCT_ID |
| `ROUTING_WORK_EFFORT_ID` | [`WORK_EFFORT`](19-is.md#work_effort) | matches WORK_EFFORT_ID |
| `RECURRENCE_INFO_ID` | [`RECURRENCE_INFO`](24-sistem.md#recurrence_info) | matches RECURRENCE_INFO_ID |

## GOOD_IDENTIFICATION

Barcodes and other codes of a product

**Primary key:** `GOOD_IDENTIFICATION_TYPE_ID + PRODUCT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GOOD_IDENTIFICATION_TYPE_ID` | varchar | 20 | Good identification type |
| `PRODUCT_ID` | varchar | 20 | Product |
| `ID_VALUE` | varchar | 60 | Value of the identification |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `GOOD_IDENTIFICATION_TYPE_ID` | [`GOOD_IDENTIFICATION_TYPE`](#good_identification_type) | matches GOOD_IDENTIFICATION_TYPE_ID |
| `PRODUCT_ID` | [`PRODUCT`](#product) | matches PRODUCT_ID |

## PRODUCT_CALCULATED_INFO

Calculated sales and view counts of a product

**Primary key:** `PRODUCT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Product |
| `TOTAL_QUANTITY_ORDERED` | numeric | 18,6 | Total quantity ordered |
| `TOTAL_TIMES_VIEWED` | numeric | 20,0 | Total times viewed |
| `AVERAGE_CUSTOMER_RATING` | numeric | 18,6 | Average customer rating |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](#product) | matches PRODUCT_ID |

## PRODUCT_GEO

Regions where a product can be sold

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PRODUCT_ID + GEO_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Product |
| `GEO_ID` | varchar | 20 | Region |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](#product) | matches PRODUCT_ID |
| `GEO_ID` | [`GEO`](23-ortak.md#geo) | matches GEO_ID |

## PRODUCT_GL_ACCOUNT

Ledger accounts of a product

**Primary key:** `PRODUCT_ID + ORGANIZATION_PARTY_ID + GL_ACCOUNT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Product |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Organization (company whose books are kept) |
| `GL_ACCOUNT_TYPE_ID` | varchar | 20 | Ledger account type |
| `GL_ACCOUNT_ID` | varchar | 20 | Ledger account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](#product) | matches PRODUCT_ID |
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `GL_ACCOUNT_TYPE_ID` | [`GL_ACCOUNT_TYPE`](16-muhasebe.md#gl_account_type) | matches GL_ACCOUNT_TYPE_ID |
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | matches GL_ACCOUNT_ID |

## PRODUCT_METER

Meters on a product

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PRODUCT_ID + PRODUCT_METER_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Product |
| `PRODUCT_METER_TYPE_ID` | varchar | 20 | Product meter type |
| `METER_NAME` | varchar | 100 | Meter name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](#product) | matches PRODUCT_ID |
| `PRODUCT_METER_TYPE_ID` | [`PRODUCT_METER_TYPE`](#product_meter_type) | matches PRODUCT_METER_TYPE_ID |

## PRODUCT_MAINT

Maintenance plan of a product

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PRODUCT_ID + PRODUCT_MAINT_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Product |
| `PRODUCT_MAINT_SEQ_ID` | varchar | 20 | Maintenance plan number |
| `PRODUCT_MAINT_TYPE_ID` | varchar | 20 | Product maint type |
| `MAINT_NAME` | varchar | 100 | Maintenance name |
| `INTERVAL_QUANTITY` | numeric | 18,6 | Interval |
| `INTERVAL_UOM_ID` | varchar | 20 | Unit of the interval |
| `REPEAT_COUNT` | numeric | 20,0 | Repeat count |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](#product) | matches PRODUCT_ID |
| `PRODUCT_MAINT_TYPE_ID` | [`PRODUCT_MAINT_TYPE`](#product_maint_type) | matches PRODUCT_MAINT_TYPE_ID |
| `INTERVAL_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |

## PRODUCT_REVIEW

Customer reviews

**Primary key:** `PRODUCT_REVIEW_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_REVIEW_ID` | varchar | 20 | Record ID (primary key) |
| `PRODUCT_STORE_ID` | varchar | 20 | Product store |
| `PRODUCT_ID` | varchar | 20 | Product |
| `USER_LOGIN_ID` | varchar | 255 | User login |
| `STATUS_ID` | varchar | 20 | Status code |
| `POSTED_ANONYMOUS` | char | 1 | Posted anonymously? (`Y`, `N`) |
| `POSTED_DATE_TIME` | timestamptz |  | Date and time posted |
| `PRODUCT_RATING` | numeric | 18,6 | Rating given |
| `PRODUCT_REVIEW` | text |  | Review text |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](07-magaza.md#product_store) | matches PRODUCT_STORE_ID |
| `PRODUCT_ID` | [`PRODUCT`](#product) | matches PRODUCT_ID |
| `USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |

## PRODUCT_SEARCH_CONSTRAINT

Filters used in product searches

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PRODUCT_SEARCH_RESULT_ID + CONSTRAINT_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_SEARCH_RESULT_ID` | varchar | 20 | Product search result |
| `CONSTRAINT_SEQ_ID` | varchar | 20 | Constraint number |
| `CONSTRAINT_NAME` | varchar | 255 | Constraint name |
| `INFO_STRING` | varchar | 255 | Contact text (address, phone or e-mail) |
| `INCLUDE_SUB_CATEGORIES` | char | 1 | Subcategories included? (`Y`, `N`) |
| `IS_AND` | char | 1 | All conditions required? (`Y`, `N`) |
| `LOW_VALUE` | varchar | 60 | Low value |
| `HIGH_VALUE` | varchar | 60 | High value |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_SEARCH_RESULT_ID` | [`PRODUCT_SEARCH_RESULT`](#product_search_result) | matches PRODUCT_SEARCH_RESULT_ID |

## PRODUCT_SEARCH_RESULT

Product searches made

**Primary key:** `PRODUCT_SEARCH_RESULT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_SEARCH_RESULT_ID` | varchar | 20 | Record ID (primary key) |
| `VISIT_ID` | varchar | 20 | Visit |
| `ORDER_BY_NAME` | varchar | 255 | Sort field |
| `IS_ASCENDING` | char | 1 | Ascending? (`Y`, `N`) |
| `NUM_RESULTS` | numeric | 20,0 | Number of results |
| `SECONDS_TOTAL` | float8 |  | Elapsed seconds |
| `SEARCH_DATE` | timestamptz |  | Search date |

## PRODUCT_GROUP_ORDER

Group order campaigns

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `GROUP_ORDER_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GROUP_ORDER_ID` | varchar | 20 | Record ID (primary key) |
| `PRODUCT_ID` | varchar | 20 | Product |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `STATUS_ID` | varchar | 20 | Status code |
| `JOB_ID` | varchar | 20 | Job sandbox |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](#product) | matches PRODUCT_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `JOB_ID` | [`JOB_SANDBOX`](24-sistem.md#job_sandbox) | matches JOB_ID |

## VENDOR_PRODUCT

Products of marketplace vendors

**Primary key:** `PRODUCT_ID + VENDOR_PARTY_ID + PRODUCT_STORE_GROUP_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Product |
| `VENDOR_PARTY_ID` | varchar | 20 | Vendor |
| `PRODUCT_STORE_GROUP_ID` | varchar | 20 | Product store group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](#product) | matches PRODUCT_ID |
| `VENDOR_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `PRODUCT_STORE_GROUP_ID` | [`PRODUCT_STORE_GROUP`](07-magaza.md#product_store_group) | matches PRODUCT_STORE_GROUP_ID |

## PRODUCT_CONFIG

Questions of a configurable product

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PRODUCT_ID + CONFIG_ITEM_ID + SEQUENCE_NUM + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Product |
| `CONFIG_ITEM_ID` | varchar | 20 | Configuration item |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |
| `FROM_DATE` | timestamptz |  | Start date |
| `DESCRIPTION` | varchar | 255 | Description |
| `LONG_DESCRIPTION` | text |  | Long description |
| `THRU_DATE` | timestamptz |  | End date |
| `IS_MANDATORY` | char | 1 | Mandatory? (`Y`, `N`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](#product) | matches PRODUCT_ID |
| `CONFIG_ITEM_ID` | [`PRODUCT_CONFIG_ITEM`](#product_config_item) | matches CONFIG_ITEM_ID |

## PRODUCT_CONFIG_ITEM

Configuration items

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `CONFIG_ITEM_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONFIG_ITEM_ID` | varchar | 20 | Record ID (primary key) |
| `CONFIG_ITEM_NAME` | varchar | 100 | Name of the configuration item |
| `DESCRIPTION` | varchar | 255 | Description |
| `LONG_DESCRIPTION` | text |  | Long description |
| `IMAGE_URL` | varchar | 2000 | Image address |

## PRODUCT_CONFIG_OPTION

Configuration options

**Primary key:** `CONFIG_ITEM_ID + CONFIG_OPTION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONFIG_ITEM_ID` | varchar | 20 | Configuration item |
| `CONFIG_OPTION_ID` | varchar | 20 | Configuration option |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `CONFIG_OPTION_NAME` | varchar | 100 | Name of the configuration option |
| `DESCRIPTION` | varchar | 255 | Description |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONFIG_ITEM_ID` | [`PRODUCT_CONFIG_ITEM`](#product_config_item) | matches CONFIG_ITEM_ID |

## PRODUCT_CONFIG_OPTION_IACTN

Interactions between configuration options

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `CONFIG_ITEM_ID + CONFIG_OPTION_ID + CONFIG_ITEM_ID_TO + CONFIG_OPTION_ID_TO + SEQUENCE_NUM`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONFIG_ITEM_ID` | varchar | 20 | Configuration item |
| `CONFIG_OPTION_ID` | varchar | 20 | Configuration option |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONFIG_ITEM_ID` | [`PRODUCT_CONFIG_ITEM`](#product_config_item) | matches CONFIG_ITEM_ID |
| `CONFIG_OPTION_ID` | [`PRODUCT_CONFIG_OPTION`](#product_config_option) | CONFIG_ITEM_ID, CONFIG_OPTION_ID match together |

## PRODUCT_CONFIG_PRODUCT

Products included in a configuration option

**Primary key:** `CONFIG_ITEM_ID + CONFIG_OPTION_ID + PRODUCT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONFIG_ITEM_ID` | varchar | 20 | Configuration item |
| `CONFIG_OPTION_ID` | varchar | 20 | Configuration option |
| `PRODUCT_ID` | varchar | 20 | Product |
| `QUANTITY` | numeric | 18,6 | Quantity |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONFIG_ITEM_ID` | [`PRODUCT_CONFIG_ITEM`](#product_config_item) | matches CONFIG_ITEM_ID |
| `CONFIG_OPTION_ID` | [`PRODUCT_CONFIG_OPTION`](#product_config_option) | CONFIG_ITEM_ID, CONFIG_OPTION_ID match together |
| `PRODUCT_ID` | [`PRODUCT`](#product) | matches PRODUCT_ID |

## PRODUCT_CONFIG_CONFIG

Configurations chosen by customers

**Primary key:** `CONFIG_ID + CONFIG_ITEM_ID + CONFIG_OPTION_ID + SEQUENCE_NUM`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONFIG_ID` | varchar | 20 | Configuration ID |
| `CONFIG_ITEM_ID` | varchar | 20 | Configuration item |
| `CONFIG_OPTION_ID` | varchar | 20 | Configuration option |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONFIG_ITEM_ID` | [`PRODUCT_CONFIG_ITEM`](#product_config_item) | matches CONFIG_ITEM_ID |
| `CONFIG_OPTION_ID` | [`PRODUCT_CONFIG_OPTION`](#product_config_option) | CONFIG_ITEM_ID, CONFIG_OPTION_ID match together |

## PRODUCT_CONFIG_STATS

How often each configuration was chosen

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `CONFIG_ID + PRODUCT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONFIG_ID` | varchar | 20 | Configuration ID |
| `PRODUCT_ID` | varchar | 20 | Product |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](#product) | matches PRODUCT_ID |

## CONFIG_OPTION_PRODUCT_OPTION

Sub-options of a product in a configuration option

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `CONFIG_ID + CONFIG_ITEM_ID + CONFIG_OPTION_ID + SEQUENCE_NUM + PRODUCT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONFIG_ID` | varchar | 20 | Configuration ID |
| `CONFIG_ITEM_ID` | varchar | 20 | Configuration item |
| `CONFIG_OPTION_ID` | varchar | 20 | Configuration option |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |
| `PRODUCT_ID` | varchar | 20 | Product |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SEQUENCE_NUM` | [`PRODUCT_CONFIG_CONFIG`](#product_config_config) | CONFIG_ID, CONFIG_ITEM_ID, CONFIG_OPTION_ID, SEQUENCE_NUM match together |
| `PRODUCT_ID` | [`PRODUCT_CONFIG_PRODUCT`](#product_config_product) | CONFIG_ITEM_ID, CONFIG_OPTION_ID, PRODUCT_ID match together |

## PROD_CONF_ITEM_CONTENT

Content of a configuration item

**Primary key:** `CONFIG_ITEM_ID + CONTENT_ID + CONF_ITEM_CONTENT_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONFIG_ITEM_ID` | varchar | 20 | Configuration item |
| `CONTENT_ID` | varchar | 20 | Content |
| `CONF_ITEM_CONTENT_TYPE_ID` | varchar | 20 | Type code |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONFIG_ITEM_ID` | [`PRODUCT_CONFIG_ITEM`](#product_config_item) | matches CONFIG_ITEM_ID |
| `CONTENT_ID` | [`CONTENT`](22-icerik.md#content) | matches CONTENT_ID |
| `CONF_ITEM_CONTENT_TYPE_ID` | [`PROD_CONF_ITEM_CONTENT_TYPE`](#prod_conf_item_content_type) | matches CONF_ITEM_CONTENT_TYPE_ID |

## PROD_CONF_ITEM_CONTENT_TYPE

Configuration item content types

**Primary key:** `CONF_ITEM_CONTENT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONF_ITEM_CONTENT_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## GOOD_IDENTIFICATION_TYPE

Product identification types (EAN, UPC, SKU)

**Primary key:** `GOOD_IDENTIFICATION_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GOOD_IDENTIFICATION_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## PRODUCT_ASSOC_TYPE

Product association types

**Primary key:** `PRODUCT_ASSOC_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_ASSOC_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## PRODUCT_METER_TYPE

Meter types

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PRODUCT_METER_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_METER_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## PRODUCT_MAINT_TYPE

Maintenance types

**Primary key:** `PRODUCT_MAINT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_MAINT_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
