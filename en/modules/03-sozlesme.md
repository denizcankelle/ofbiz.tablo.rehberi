# Agreements

[← Home](../README.md) · [Türkçe](../../moduller/03-sozlesme.md) · 24 tables

| Table | Description |
|---|---|
| [`AGREEMENT`](#agreement) | Agreements |
| [`AGREEMENT_TYPE_ATTR`](#agreement_type_attr) | Attributes of agreement types |
| [`AGREEMENT_TYPE`](#agreement_type) | Agreement types |
| [`AGREEMENT_TERM`](#agreement_term) | Agreement terms |
| [`AGREEMENT_STATUS`](#agreement_status) | Agreement status history |
| [`AGREEMENT_ROLE`](#agreement_role) | Parties of agreement records and their roles |
| [`AGREEMENT_CONTENT_TYPE`](#agreement_content_type) | Agreement content types |
| [`AGREEMENT_CONTENT`](#agreement_content) | Content linked to agreement records (documents, images, text) |
| [`AGREEMENT_ATTRIBUTE`](#agreement_attribute) | Attributes of agreement records |
| [`AGREEMENT_ITEM`](#agreement_item) | Agreement items |
| [`AGREEMENT_ITEM_TYPE_ATTR`](#agreement_item_type_attr) | Attributes of agreement item types |
| [`AGREEMENT_ITEM_TYPE`](#agreement_item_type) | Agreement item types |
| [`AGREEMENT_ITEM_ATTRIBUTE`](#agreement_item_attribute) | Attributes of agreement item records |
| [`ADDENDUM`](#addendum) | Agreement addenda |
| [`AGREEMENT_GEOGRAPHICAL_APPLIC`](#agreement_geographical_applic) | Regions where an agreement applies |
| [`AGREEMENT_PARTY_APPLIC`](#agreement_party_applic) | Parties an agreement item applies to |
| [`AGREEMENT_PRODUCT_APPL`](#agreement_product_appl) | Products and prices in an agreement |
| [`AGREEMENT_PROMO_APPL`](#agreement_promo_appl) | Promotions in an agreement |
| [`AGREEMENT_FACILITY_APPL`](#agreement_facility_appl) | Facilities an agreement applies to |
| [`AGREEMENT_WORK_EFFORT_APPLIC`](#agreement_work_effort_applic) | Work efforts linked to an agreement |
| [`AGREEMENT_EMPLOYMENT_APPL`](#agreement_employment_appl) | Agreements linked to employments |
| [`TERM_TYPE`](#term_type) | Term types (payment, delivery, discount) |
| [`AGREEMENT_TERM_ATTRIBUTE`](#agreement_term_attribute) | Attributes of agreement terms |
| [`TERM_TYPE_ATTR`](#term_type_attr) | Attributes of term types |

## AGREEMENT

Agreements

**Primary key:** `AGREEMENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AGREEMENT_ID` | varchar | 20 | Record ID (primary key) |
| `PRODUCT_ID` | varchar | 20 | Product |
| `PARTY_ID_FROM` | varchar | 20 | First party of the relationship |
| `PARTY_ID_TO` | varchar | 20 | Second party of the relationship |
| `ROLE_TYPE_ID_FROM` | varchar | 20 | Role of the first party |
| `ROLE_TYPE_ID_TO` | varchar | 20 | Role of the second party |
| `AGREEMENT_TYPE_ID` | varchar | 20 | Agreement type |
| `AGREEMENT_DATE` | timestamptz |  | Agreement date |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `DESCRIPTION` | varchar | 255 | Description |
| `TEXT_DATA` | text |  | Text data |
| `STATUS_ID` | varchar | 20 | Status code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `PARTY_ID_FROM` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID_FROM` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `ROLE_TYPE_ID_FROM` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID_FROM, ROLE_TYPE_ID_FROM match together |
| `PARTY_ID_TO` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID_TO` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `ROLE_TYPE_ID_TO` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID_TO, ROLE_TYPE_ID_TO match together |
| `AGREEMENT_TYPE_ID` | [`AGREEMENT_TYPE`](#agreement_type) | matches AGREEMENT_TYPE_ID |

## AGREEMENT_TYPE_ATTR

Attributes of agreement types

**Primary key:** `AGREEMENT_TYPE_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AGREEMENT_TYPE_ID` | varchar | 20 | Agreement type |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AGREEMENT_TYPE_ID` | [`AGREEMENT_TYPE`](#agreement_type) | matches AGREEMENT_TYPE_ID |

## AGREEMENT_TYPE

Agreement types

**Primary key:** `AGREEMENT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AGREEMENT_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## AGREEMENT_TERM

Agreement terms

**Primary key:** `AGREEMENT_TERM_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AGREEMENT_TERM_ID` | varchar | 20 | Record ID (primary key) |
| `TERM_TYPE_ID` | varchar | 20 | Term type |
| `AGREEMENT_ID` | varchar | 20 | Agreement |
| `AGREEMENT_ITEM_SEQ_ID` | varchar | 20 | Agreement item number |
| `INVOICE_ITEM_TYPE_ID` | varchar | 20 | Invoice item type |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `TERM_VALUE` | numeric | 18,3 | Value of the term |
| `TERM_DAYS` | numeric | 20,0 | Number of days of the term |
| `TEXT_VALUE` | varchar | 255 | Text value |
| `MIN_QUANTITY` | float8 |  | Min quantity |
| `MAX_QUANTITY` | float8 |  | Max quantity |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TERM_TYPE_ID` | [`TERM_TYPE`](#term_type) | matches TERM_TYPE_ID |
| `AGREEMENT_ID` | [`AGREEMENT`](#agreement) | matches AGREEMENT_ID |
| `AGREEMENT_ITEM_SEQ_ID` | [`AGREEMENT_ITEM`](#agreement_item) | AGREEMENT_ID, AGREEMENT_ITEM_SEQ_ID match together |
| `INVOICE_ITEM_TYPE_ID` | [`INVOICE_ITEM_TYPE`](14-fatura.md#invoice_item_type) | matches INVOICE_ITEM_TYPE_ID |

## AGREEMENT_STATUS

Agreement status history

**Primary key:** `AGREEMENT_ID + STATUS_ID + STATUS_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AGREEMENT_ID` | varchar | 20 | Agreement |
| `STATUS_ID` | varchar | 20 | Status code |
| `STATUS_DATE` | timestamptz |  | Status date |
| `COMMENTS` | varchar | 255 | Comments |
| `CHANGE_BY_USER_LOGIN_ID` | varchar | 255 | Changed by user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AGREEMENT_ID` | [`AGREEMENT`](#agreement) | matches AGREEMENT_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `CHANGE_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |

## AGREEMENT_ROLE

Parties of agreement records and their roles

**Primary key:** `AGREEMENT_ID + PARTY_ID + ROLE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AGREEMENT_ID` | varchar | 20 | Agreement |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AGREEMENT_ID` | [`AGREEMENT`](#agreement) | matches AGREEMENT_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |

## AGREEMENT_CONTENT_TYPE

Agreement content types

**Primary key:** `AGREEMENT_CONTENT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AGREEMENT_CONTENT_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## AGREEMENT_CONTENT

Content linked to agreement records (documents, images, text)

**Primary key:** `CONTENT_ID + AGREEMENT_ID + AGREEMENT_ITEM_SEQ_ID + AGREEMENT_CONTENT_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTENT_ID` | varchar | 20 | Content |
| `AGREEMENT_ID` | varchar | 20 | Agreement |
| `AGREEMENT_ITEM_SEQ_ID` | varchar | 20 | Agreement item number |
| `AGREEMENT_CONTENT_TYPE_ID` | varchar | 20 | Agreement content type |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AGREEMENT_ID` | [`AGREEMENT`](#agreement) | matches AGREEMENT_ID |
| `CONTENT_ID` | [`CONTENT`](22-icerik.md#content) | matches CONTENT_ID |
| `AGREEMENT_CONTENT_TYPE_ID` | [`AGREEMENT_CONTENT_TYPE`](#agreement_content_type) | matches AGREEMENT_CONTENT_TYPE_ID |

## AGREEMENT_ATTRIBUTE

Attributes of agreement records

**Primary key:** `AGREEMENT_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AGREEMENT_ID` | varchar | 20 | Agreement |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |
| `ATTR_DESCRIPTION` | varchar | 255 | Attribute description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AGREEMENT_ID` | [`AGREEMENT`](#agreement) | matches AGREEMENT_ID |

## AGREEMENT_ITEM

Agreement items

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AGREEMENT_ID + AGREEMENT_ITEM_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AGREEMENT_ID` | varchar | 20 | Agreement |
| `AGREEMENT_ITEM_SEQ_ID` | varchar | 20 | Agreement item number |
| `AGREEMENT_ITEM_TYPE_ID` | varchar | 20 | Agreement item type |
| `CURRENCY_UOM_ID` | varchar | 20 | Currency |
| `AGREEMENT_TEXT` | text |  | Agreement text |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AGREEMENT_ID` | [`AGREEMENT`](#agreement) | matches AGREEMENT_ID |
| `AGREEMENT_ITEM_TYPE_ID` | [`AGREEMENT_ITEM_TYPE`](#agreement_item_type) | matches AGREEMENT_ITEM_TYPE_ID |

## AGREEMENT_ITEM_TYPE_ATTR

Attributes of agreement item types

**Primary key:** `AGREEMENT_ITEM_TYPE_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AGREEMENT_ITEM_TYPE_ID` | varchar | 20 | Agreement item type |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AGREEMENT_ITEM_TYPE_ID` | [`AGREEMENT_ITEM_TYPE`](#agreement_item_type) | matches AGREEMENT_ITEM_TYPE_ID |

## AGREEMENT_ITEM_TYPE

Agreement item types

**Primary key:** `AGREEMENT_ITEM_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AGREEMENT_ITEM_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## AGREEMENT_ITEM_ATTRIBUTE

Attributes of agreement item records

**Primary key:** `AGREEMENT_ID + AGREEMENT_ITEM_SEQ_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AGREEMENT_ID` | varchar | 20 | Agreement |
| `AGREEMENT_ITEM_SEQ_ID` | varchar | 20 | Agreement item number |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |
| `ATTR_DESCRIPTION` | varchar | 255 | Attribute description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AGREEMENT_ITEM_SEQ_ID` | [`AGREEMENT_ITEM`](#agreement_item) | AGREEMENT_ID, AGREEMENT_ITEM_SEQ_ID match together |

## ADDENDUM

Agreement addenda

**Primary key:** `ADDENDUM_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ADDENDUM_ID` | varchar | 20 | Record ID (primary key) |
| `AGREEMENT_ID` | varchar | 20 | Agreement |
| `AGREEMENT_ITEM_SEQ_ID` | varchar | 20 | Agreement item number |
| `ADDENDUM_CREATION_DATE` | timestamptz |  | Creation date of the addendum |
| `ADDENDUM_EFFECTIVE_DATE` | timestamptz |  | Effective date of the addendum |
| `ADDENDUM_TEXT` | varchar | 255 | Text of the addendum |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AGREEMENT_ID` | [`AGREEMENT`](#agreement) | matches AGREEMENT_ID |
| `AGREEMENT_ITEM_SEQ_ID` | [`AGREEMENT_ITEM`](#agreement_item) | AGREEMENT_ID, AGREEMENT_ITEM_SEQ_ID match together |

## AGREEMENT_GEOGRAPHICAL_APPLIC

Regions where an agreement applies

**Primary key:** `AGREEMENT_ID + AGREEMENT_ITEM_SEQ_ID + GEO_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AGREEMENT_ID` | varchar | 20 | Agreement |
| `AGREEMENT_ITEM_SEQ_ID` | varchar | 20 | Agreement item number |
| `GEO_ID` | varchar | 20 | Region |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AGREEMENT_ID` | [`AGREEMENT`](#agreement) | matches AGREEMENT_ID |
| `AGREEMENT_ITEM_SEQ_ID` | [`AGREEMENT_ITEM`](#agreement_item) | AGREEMENT_ID, AGREEMENT_ITEM_SEQ_ID match together |
| `GEO_ID` | [`GEO`](23-ortak.md#geo) | matches GEO_ID |

## AGREEMENT_PARTY_APPLIC

Parties an agreement item applies to

**Primary key:** `AGREEMENT_ID + AGREEMENT_ITEM_SEQ_ID + PARTY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AGREEMENT_ID` | varchar | 20 | Agreement |
| `AGREEMENT_ITEM_SEQ_ID` | varchar | 20 | Agreement item number |
| `PARTY_ID` | varchar | 20 | Party |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AGREEMENT_ID` | [`AGREEMENT`](#agreement) | matches AGREEMENT_ID |
| `AGREEMENT_ITEM_SEQ_ID` | [`AGREEMENT_ITEM`](#agreement_item) | AGREEMENT_ID, AGREEMENT_ITEM_SEQ_ID match together |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |

## AGREEMENT_PRODUCT_APPL

Products and prices in an agreement

**Primary key:** `AGREEMENT_ID + AGREEMENT_ITEM_SEQ_ID + PRODUCT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AGREEMENT_ID` | varchar | 20 | Agreement |
| `AGREEMENT_ITEM_SEQ_ID` | varchar | 20 | Agreement item number |
| `PRODUCT_ID` | varchar | 20 | Product |
| `PRICE` | numeric | 18,3 | Price |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AGREEMENT_ID` | [`AGREEMENT`](#agreement) | matches AGREEMENT_ID |
| `AGREEMENT_ITEM_SEQ_ID` | [`AGREEMENT_ITEM`](#agreement_item) | AGREEMENT_ID, AGREEMENT_ITEM_SEQ_ID match together |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |

## AGREEMENT_PROMO_APPL

Promotions in an agreement

**Primary key:** `AGREEMENT_ID + AGREEMENT_ITEM_SEQ_ID + PRODUCT_PROMO_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AGREEMENT_ID` | varchar | 20 | Agreement |
| `AGREEMENT_ITEM_SEQ_ID` | varchar | 20 | Agreement item number |
| `PRODUCT_PROMO_ID` | varchar | 20 | Product promo |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_PROMO_ID` | [`PRODUCT_PROMO`](06-fiyat.md#product_promo) | matches PRODUCT_PROMO_ID |
| `AGREEMENT_ID` | [`AGREEMENT`](#agreement) | matches AGREEMENT_ID |
| `AGREEMENT_ITEM_SEQ_ID` | [`AGREEMENT_ITEM`](#agreement_item) | AGREEMENT_ID, AGREEMENT_ITEM_SEQ_ID match together |

## AGREEMENT_FACILITY_APPL

Facilities an agreement applies to

**Primary key:** `AGREEMENT_ID + AGREEMENT_ITEM_SEQ_ID + FACILITY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AGREEMENT_ID` | varchar | 20 | Agreement |
| `AGREEMENT_ITEM_SEQ_ID` | varchar | 20 | Agreement item number |
| `FACILITY_ID` | varchar | 20 | Facility |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AGREEMENT_ID` | [`AGREEMENT`](#agreement) | matches AGREEMENT_ID |
| `AGREEMENT_ITEM_SEQ_ID` | [`AGREEMENT_ITEM`](#agreement_item) | AGREEMENT_ID, AGREEMENT_ITEM_SEQ_ID match together |
| `FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | matches FACILITY_ID |

## AGREEMENT_WORK_EFFORT_APPLIC

Work efforts linked to an agreement

**Primary key:** `AGREEMENT_ID + AGREEMENT_ITEM_SEQ_ID + WORK_EFFORT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AGREEMENT_ID` | varchar | 20 | Agreement |
| `AGREEMENT_ITEM_SEQ_ID` | varchar | 20 | Agreement item number |
| `WORK_EFFORT_ID` | varchar | 20 | Work effort |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AGREEMENT_ID` | [`AGREEMENT`](#agreement) | matches AGREEMENT_ID |
| `AGREEMENT_ITEM_SEQ_ID` | [`AGREEMENT_ITEM`](#agreement_item) | AGREEMENT_ID, AGREEMENT_ITEM_SEQ_ID match together |
| `WORK_EFFORT_ID` | [`WORK_EFFORT`](19-is.md#work_effort) | matches WORK_EFFORT_ID |

## AGREEMENT_EMPLOYMENT_APPL

Agreements linked to employments

**Primary key:** `AGREEMENT_ID + AGREEMENT_ITEM_SEQ_ID + PARTY_ID_TO + PARTY_ID_FROM + ROLE_TYPE_ID_TO + ROLE_TYPE_ID_FROM + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AGREEMENT_ID` | varchar | 20 | Agreement |
| `AGREEMENT_ITEM_SEQ_ID` | varchar | 20 | Agreement item number |
| `PARTY_ID_TO` | varchar | 20 | Second party of the relationship |
| `PARTY_ID_FROM` | varchar | 20 | First party of the relationship |
| `ROLE_TYPE_ID_TO` | varchar | 20 | Role of the second party |
| `ROLE_TYPE_ID_FROM` | varchar | 20 | Role of the first party |
| `FROM_DATE` | timestamptz |  | Start date |
| `AGREEMENT_DATE` | timestamptz |  | Agreement date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FROM_DATE` | [`EMPLOYMENT`](20-ik.md#employment) | ROLE_TYPE_ID_FROM, ROLE_TYPE_ID_TO, PARTY_ID_FROM, PARTY_ID_TO, FROM_DATE match together |
| `AGREEMENT_ITEM_SEQ_ID` | [`AGREEMENT_ITEM`](#agreement_item) | AGREEMENT_ID, AGREEMENT_ITEM_SEQ_ID match together |

## TERM_TYPE

Term types (payment, delivery, discount)

**Primary key:** `TERM_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TERM_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## AGREEMENT_TERM_ATTRIBUTE

Attributes of agreement terms

**Primary key:** `AGREEMENT_TERM_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AGREEMENT_TERM_ID` | varchar | 20 | Agreement term |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |
| `ATTR_DESCRIPTION` | varchar | 255 | Attribute description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AGREEMENT_TERM_ID` | [`AGREEMENT_TERM`](#agreement_term) | matches AGREEMENT_TERM_ID |

## TERM_TYPE_ATTR

Attributes of term types

**Primary key:** `TERM_TYPE_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TERM_TYPE_ID` | varchar | 20 | Term type |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TERM_TYPE_ID` | [`TERM_TYPE`](#term_type) | matches TERM_TYPE_ID |
