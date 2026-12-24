# Categories, Catalogs and Features

[← Home](../README.md) · [Türkçe](../../moduller/05-kategori.md) · 29 tables

| Table | Description |
|---|---|
| [`PRODUCT_CATEGORY`](#product_category) | Product categories |
| [`PRODUCT_CATEGORY_TYPE_ATTR`](#product_category_type_attr) | Attributes of product category types |
| [`PRODUCT_CATEGORY_TYPE`](#product_category_type) | Product category types |
| [`PRODUCT_CATEGORY_ROLE`](#product_category_role) | Parties of product category records and their roles |
| [`PRODUCT_CATEGORY_CONTENT_TYPE`](#product_category_content_type) | Product category content types |
| [`PRODUCT_CATEGORY_CONTENT`](#product_category_content) | Content linked to product category records (documents, images, text) |
| [`PRODUCT_CATEGORY_ATTRIBUTE`](#product_category_attribute) | Attributes of product category records |
| [`PRODUCT_CATEGORY_MEMBER`](#product_category_member) | Products in a category |
| [`PRODUCT_CATEGORY_ROLLUP`](#product_category_rollup) | Parent categories of categories |
| [`PRODUCT_CATEGORY_LINK`](#product_category_link) | Links shown on a category page |
| [`PRODUCT_CATEGORY_GL_ACCOUNT`](#product_category_gl_account) | Ledger accounts of a category |
| [`PROD_CATALOG`](#prod_catalog) | Product catalogs |
| [`PROD_CATALOG_ROLE`](#prod_catalog_role) | Parties of product catalog records and their roles |
| [`PROD_CATALOG_CATEGORY`](#prod_catalog_category) | Categories in a catalog |
| [`PROD_CATALOG_INV_FACILITY`](#prod_catalog_inv_facility) | Facilities a catalog takes stock from |
| [`PRODUCT_FEATURE`](#product_feature) | Product features such as colour and size |
| [`PRODUCT_FEATURE_TYPE`](#product_feature_type) | Product feature types |
| [`PRODUCT_FEATURE_APPL`](#product_feature_appl) | Features assigned to products |
| [`PRODUCT_FEATURE_CATEGORY`](#product_feature_category) | Feature categories |
| [`PRODUCT_FEATURE_CATEGORY_APPL`](#product_feature_category_appl) | Feature categories assigned to product categories |
| [`PRODUCT_FEATURE_CAT_GRP_APPL`](#product_feature_cat_grp_appl) | Feature groups assigned to product categories |
| [`PRODUCT_FEATURE_DATA_RESOURCE`](#product_feature_data_resource) | Images and data linked to a feature |
| [`PRODUCT_FEATURE_GROUP`](#product_feature_group) | Feature groups |
| [`PRODUCT_FEATURE_GROUP_APPL`](#product_feature_group_appl) | Features in a feature group |
| [`PRODUCT_FEATURE_IACTN`](#product_feature_iactn) | Interactions between features |
| [`PROD_CATALOG_CATEGORY_TYPE`](#prod_catalog_category_type) | Catalog category types |
| [`PRODUCT_FEATURE_APPL_TYPE`](#product_feature_appl_type) | Feature application types (standard, selectable, required) |
| [`PRODUCT_FEATURE_APPL_ATTR`](#product_feature_appl_attr) | Attributes of assigned features |
| [`PRODUCT_FEATURE_IACTN_TYPE`](#product_feature_iactn_type) | Feature interaction types |

## PRODUCT_CATEGORY

Product categories

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PRODUCT_CATEGORY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Record ID (primary key) |
| `PRODUCT_CATEGORY_TYPE_ID` | varchar | 20 | Product category type |
| `PRIMARY_PARENT_CATEGORY_ID` | varchar | 20 | Primary parent category |
| `CATEGORY_NAME` | varchar | 100 | Category name |
| `DESCRIPTION` | varchar | 255 | Description |
| `LONG_DESCRIPTION` | text |  | Long description |
| `CATEGORY_IMAGE_URL` | varchar | 2000 | Category image |
| `LINK_ONE_IMAGE_URL` | varchar | 2000 | First link image |
| `LINK_TWO_IMAGE_URL` | varchar | 2000 | Second link image |
| `DETAIL_SCREEN` | varchar | 255 | Detail screen |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_CATEGORY_TYPE_ID` | [`PRODUCT_CATEGORY_TYPE`](#product_category_type) | matches PRODUCT_CATEGORY_TYPE_ID |

## PRODUCT_CATEGORY_TYPE_ATTR

Attributes of product category types

**Primary key:** `PRODUCT_CATEGORY_TYPE_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_CATEGORY_TYPE_ID` | varchar | 20 | Product category type |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_CATEGORY_TYPE_ID` | [`PRODUCT_CATEGORY_TYPE`](#product_category_type) | matches PRODUCT_CATEGORY_TYPE_ID |

## PRODUCT_CATEGORY_TYPE

Product category types

**Primary key:** `PRODUCT_CATEGORY_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_CATEGORY_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## PRODUCT_CATEGORY_ROLE

Parties of product category records and their roles

**Primary key:** `PRODUCT_CATEGORY_ID + PARTY_ID + ROLE_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Product category |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `COMMENTS` | varchar | 255 | Comments |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](#product_category) | matches PRODUCT_CATEGORY_ID |

## PRODUCT_CATEGORY_CONTENT_TYPE

Product category content types

**Primary key:** `PROD_CAT_CONTENT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PROD_CAT_CONTENT_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## PRODUCT_CATEGORY_CONTENT

Content linked to product category records (documents, images, text)

**Primary key:** `PRODUCT_CATEGORY_ID + CONTENT_ID + PROD_CAT_CONTENT_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Product category |
| `CONTENT_ID` | varchar | 20 | Content |
| `PROD_CAT_CONTENT_TYPE_ID` | varchar | 20 | Product category content type |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `PURCHASE_FROM_DATE` | timestamptz |  | First purchase date |
| `PURCHASE_THRU_DATE` | timestamptz |  | Last purchase date |
| `USE_COUNT_LIMIT` | numeric | 20,0 | Use count limit |
| `USE_DAYS_LIMIT` | numeric | 18,6 | Use days limit |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](#product_category) | matches PRODUCT_CATEGORY_ID |
| `CONTENT_ID` | [`CONTENT`](22-icerik.md#content) | matches CONTENT_ID |
| `PROD_CAT_CONTENT_TYPE_ID` | [`PRODUCT_CATEGORY_CONTENT_TYPE`](#product_category_content_type) | matches PROD_CAT_CONTENT_TYPE_ID |

## PRODUCT_CATEGORY_ATTRIBUTE

Attributes of product category records

**Primary key:** `PRODUCT_CATEGORY_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Product category |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |
| `ATTR_DESCRIPTION` | varchar | 255 | Attribute description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](#product_category) | matches PRODUCT_CATEGORY_ID |

## PRODUCT_CATEGORY_MEMBER

Products in a category

**Primary key:** `PRODUCT_CATEGORY_ID + PRODUCT_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Product category |
| `PRODUCT_ID` | varchar | 20 | Product |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `COMMENTS` | varchar | 255 | Comments |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |
| `QUANTITY` | numeric | 18,6 | Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](#product_category) | matches PRODUCT_CATEGORY_ID |

## PRODUCT_CATEGORY_ROLLUP

Parent categories of categories

**Primary key:** `PRODUCT_CATEGORY_ID + PARENT_PRODUCT_CATEGORY_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Product category |
| `PARENT_PRODUCT_CATEGORY_ID` | varchar | 20 | Parent category |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](#product_category) | matches PRODUCT_CATEGORY_ID |
| `PARENT_PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](#product_category) | matches PRODUCT_CATEGORY_ID |

## PRODUCT_CATEGORY_LINK

Links shown on a category page

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PRODUCT_CATEGORY_ID + LINK_SEQ_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Product category |
| `LINK_SEQ_ID` | varchar | 20 | Link number |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `COMMENTS` | varchar | 255 | Comments |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |
| `TITLE_TEXT` | varchar | 255 | Title text |
| `DETAIL_TEXT` | text |  | Detail text |
| `IMAGE_URL` | varchar | 2000 | Image address |
| `IMAGE_TWO_URL` | varchar | 2000 | Second image address |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](#product_category) | matches PRODUCT_CATEGORY_ID |

## PRODUCT_CATEGORY_GL_ACCOUNT

Ledger accounts of a category

**Primary key:** `PRODUCT_CATEGORY_ID + ORGANIZATION_PARTY_ID + GL_ACCOUNT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Product category |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Organization (company whose books are kept) |
| `GL_ACCOUNT_TYPE_ID` | varchar | 20 | Ledger account type |
| `GL_ACCOUNT_ID` | varchar | 20 | Ledger account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](#product_category) | matches PRODUCT_CATEGORY_ID |
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `GL_ACCOUNT_TYPE_ID` | [`GL_ACCOUNT_TYPE`](16-muhasebe.md#gl_account_type) | matches GL_ACCOUNT_TYPE_ID |
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | matches GL_ACCOUNT_ID |

## PROD_CATALOG

Product catalogs

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PROD_CATALOG_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PROD_CATALOG_ID` | varchar | 20 | Record ID (primary key) |
| `CATALOG_NAME` | varchar | 100 | Catalog name |
| `USE_QUICK_ADD` | char | 1 | Quick add used? (`Y`, `N`) |

## PROD_CATALOG_ROLE

Parties of product catalog records and their roles

**Primary key:** `PARTY_ID + ROLE_TYPE_ID + PROD_CATALOG_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `PROD_CATALOG_ID` | varchar | 20 | Product catalog |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `PARTY_ID` | [`PERSON`](01-kisi.md#person) | matches PARTY_ID |
| `PARTY_ID` | [`PARTY_GROUP`](01-kisi.md#party_group) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |
| `PROD_CATALOG_ID` | [`PROD_CATALOG`](#prod_catalog) | matches PROD_CATALOG_ID |

## PROD_CATALOG_CATEGORY

Categories in a catalog

**Primary key:** `PROD_CATALOG_ID + PRODUCT_CATEGORY_ID + PROD_CATALOG_CATEGORY_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PROD_CATALOG_ID` | varchar | 20 | Product catalog |
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Product category |
| `PROD_CATALOG_CATEGORY_TYPE_ID` | varchar | 20 | Product catalog category type |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PROD_CATALOG_ID` | [`PROD_CATALOG`](#prod_catalog) | matches PROD_CATALOG_ID |
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](#product_category) | matches PRODUCT_CATEGORY_ID |
| `PROD_CATALOG_CATEGORY_TYPE_ID` | [`PROD_CATALOG_CATEGORY_TYPE`](#prod_catalog_category_type) | matches PROD_CATALOG_CATEGORY_TYPE_ID |

## PROD_CATALOG_INV_FACILITY

Facilities a catalog takes stock from

**Primary key:** `PROD_CATALOG_ID + FACILITY_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PROD_CATALOG_ID` | varchar | 20 | Product catalog |
| `FACILITY_ID` | varchar | 20 | Facility |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PROD_CATALOG_ID` | [`PROD_CATALOG`](#prod_catalog) | matches PROD_CATALOG_ID |
| `FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | matches FACILITY_ID |

## PRODUCT_FEATURE

Product features such as colour and size

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PRODUCT_FEATURE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_FEATURE_ID` | varchar | 20 | Record ID (primary key) |
| `PRODUCT_FEATURE_TYPE_ID` | varchar | 20 | Product feature type |
| `PRODUCT_FEATURE_CATEGORY_ID` | varchar | 20 | Product feature category |
| `DESCRIPTION` | varchar | 255 | Description |
| `UOM_ID` | varchar | 20 | Unit of measure |
| `NUMBER_SPECIFIED` | numeric | 18,6 | Number specified |
| `DEFAULT_AMOUNT` | numeric | 18,2 | Default amount |
| `ABBREV` | varchar | 20 | Abbreviation |
| `ID_CODE` | varchar | 60 | Id code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_FEATURE_CATEGORY_ID` | [`PRODUCT_FEATURE_CATEGORY`](#product_feature_category) | matches PRODUCT_FEATURE_CATEGORY_ID |
| `PRODUCT_FEATURE_TYPE_ID` | [`PRODUCT_FEATURE_TYPE`](#product_feature_type) | matches PRODUCT_FEATURE_TYPE_ID |
| `UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |

## PRODUCT_FEATURE_TYPE

Product feature types

**Primary key:** `PRODUCT_FEATURE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_FEATURE_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## PRODUCT_FEATURE_APPL

Features assigned to products

**Primary key:** `PRODUCT_ID + PRODUCT_FEATURE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Product |
| `PRODUCT_FEATURE_ID` | varchar | 20 | Product feature |
| `FROM_DATE` | timestamptz |  | Start date |
| `PRODUCT_FEATURE_APPL_TYPE_ID` | varchar | 20 | Product feature appl type |
| `THRU_DATE` | timestamptz |  | End date |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |
| `AMOUNT` | numeric | 18,2 | Amount |
| `RECURRING_AMOUNT` | numeric | 18,2 | Recurring amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_FEATURE_APPL_TYPE_ID` | [`PRODUCT_FEATURE_APPL_TYPE`](#product_feature_appl_type) | matches PRODUCT_FEATURE_APPL_TYPE_ID |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `PRODUCT_FEATURE_ID` | [`PRODUCT_FEATURE`](#product_feature) | matches PRODUCT_FEATURE_ID |

## PRODUCT_FEATURE_CATEGORY

Feature categories

**Primary key:** `PRODUCT_FEATURE_CATEGORY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_FEATURE_CATEGORY_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_CATEGORY_ID` | varchar | 20 | Parent category |
| `DESCRIPTION` | varchar | 255 | Description |

## PRODUCT_FEATURE_CATEGORY_APPL

Feature categories assigned to product categories

**Primary key:** `PRODUCT_CATEGORY_ID + PRODUCT_FEATURE_CATEGORY_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Product category |
| `PRODUCT_FEATURE_CATEGORY_ID` | varchar | 20 | Product feature category |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](#product_category) | matches PRODUCT_CATEGORY_ID |
| `PRODUCT_FEATURE_CATEGORY_ID` | [`PRODUCT_FEATURE_CATEGORY`](#product_feature_category) | matches PRODUCT_FEATURE_CATEGORY_ID |

## PRODUCT_FEATURE_CAT_GRP_APPL

Feature groups assigned to product categories

**Primary key:** `PRODUCT_CATEGORY_ID + PRODUCT_FEATURE_GROUP_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Product category |
| `PRODUCT_FEATURE_GROUP_ID` | varchar | 20 | Product feature group |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](#product_category) | matches PRODUCT_CATEGORY_ID |
| `PRODUCT_FEATURE_GROUP_ID` | [`PRODUCT_FEATURE_GROUP`](#product_feature_group) | matches PRODUCT_FEATURE_GROUP_ID |

## PRODUCT_FEATURE_DATA_RESOURCE

Images and data linked to a feature

**Primary key:** `DATA_RESOURCE_ID + PRODUCT_FEATURE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DATA_RESOURCE_ID` | varchar | 20 | Data resource |
| `PRODUCT_FEATURE_ID` | varchar | 20 | Product feature |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DATA_RESOURCE_ID` | [`DATA_RESOURCE`](22-icerik.md#data_resource) | matches DATA_RESOURCE_ID |
| `PRODUCT_FEATURE_ID` | [`PRODUCT_FEATURE`](#product_feature) | matches PRODUCT_FEATURE_ID |

## PRODUCT_FEATURE_GROUP

Feature groups

**Primary key:** `PRODUCT_FEATURE_GROUP_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_FEATURE_GROUP_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## PRODUCT_FEATURE_GROUP_APPL

Features in a feature group

**Primary key:** `PRODUCT_FEATURE_GROUP_ID + PRODUCT_FEATURE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_FEATURE_GROUP_ID` | varchar | 20 | Product feature group |
| `PRODUCT_FEATURE_ID` | varchar | 20 | Product feature |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_FEATURE_GROUP_ID` | [`PRODUCT_FEATURE_GROUP`](#product_feature_group) | matches PRODUCT_FEATURE_GROUP_ID |
| `PRODUCT_FEATURE_ID` | [`PRODUCT_FEATURE`](#product_feature) | matches PRODUCT_FEATURE_ID |

## PRODUCT_FEATURE_IACTN

Interactions between features

**Primary key:** `PRODUCT_FEATURE_ID + PRODUCT_FEATURE_ID_TO`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_FEATURE_ID` | varchar | 20 | Product feature |
| `PRODUCT_FEATURE_ID_TO` | varchar | 20 | Second feature |
| `PRODUCT_FEATURE_IACTN_TYPE_ID` | varchar | 20 | Type code |
| `PRODUCT_ID` | varchar | 20 | Product |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_FEATURE_IACTN_TYPE_ID` | [`PRODUCT_FEATURE_IACTN_TYPE`](#product_feature_iactn_type) | matches PRODUCT_FEATURE_IACTN_TYPE_ID |
| `PRODUCT_FEATURE_ID` | [`PRODUCT_FEATURE`](#product_feature) | matches PRODUCT_FEATURE_ID |
| `PRODUCT_FEATURE_ID_TO` | [`PRODUCT_FEATURE`](#product_feature) | matches PRODUCT_FEATURE_ID |

## PROD_CATALOG_CATEGORY_TYPE

Catalog category types

**Primary key:** `PROD_CATALOG_CATEGORY_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PROD_CATALOG_CATEGORY_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `DESCRIPTION` | varchar | 255 | Description |

## PRODUCT_FEATURE_APPL_TYPE

Feature application types (standard, selectable, required)

**Primary key:** `PRODUCT_FEATURE_APPL_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_FEATURE_APPL_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## PRODUCT_FEATURE_APPL_ATTR

Attributes of assigned features

**Primary key:** `PRODUCT_ID + PRODUCT_FEATURE_ID + FROM_DATE + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Product |
| `PRODUCT_FEATURE_ID` | varchar | 20 | Product feature |
| `FROM_DATE` | timestamptz |  | Start date |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `PRODUCT_FEATURE_ID` | [`PRODUCT_FEATURE`](#product_feature) | matches PRODUCT_FEATURE_ID |
| `FROM_DATE` | [`PRODUCT_FEATURE_APPL`](#product_feature_appl) | PRODUCT_ID, PRODUCT_FEATURE_ID, FROM_DATE match together |

## PRODUCT_FEATURE_IACTN_TYPE

Feature interaction types

**Primary key:** `PRODUCT_FEATURE_IACTN_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_FEATURE_IACTN_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |
