# Quotations and Customer Requests

[← Home](../README.md) · [Türkçe](../../moduller/11-teklif.md) · 28 tables

| Table | Description |
|---|---|
| [`QUOTE`](#quote) | Quotations |
| [`QUOTE_TYPE_ATTR`](#quote_type_attr) | Attributes of quote types |
| [`QUOTE_TYPE`](#quote_type) | Quote types |
| [`QUOTE_TERM`](#quote_term) | Quote terms |
| [`QUOTE_ROLE`](#quote_role) | Parties of quote records and their roles |
| [`QUOTE_NOTE`](#quote_note) | Quote notes |
| [`QUOTE_ATTRIBUTE`](#quote_attribute) | Attributes of quote records |
| [`QUOTE_ITEM`](#quote_item) | Quotation lines |
| [`QUOTE_ADJUSTMENT`](#quote_adjustment) | Taxes, shipping and discounts of a quotation |
| [`QUOTE_COEFFICIENT`](#quote_coefficient) | Coefficients used in a quotation |
| [`QUOTE_WORK_EFFORT`](#quote_work_effort) | Work efforts linked to a quotation |
| [`CUST_REQUEST`](#cust_request) | Customer requests |
| [`CUST_REQUEST_TYPE_ATTR`](#cust_request_type_attr) | Attributes of customer request types |
| [`CUST_REQUEST_TYPE`](#cust_request_type) | Customer request types |
| [`CUST_REQUEST_STATUS`](#cust_request_status) | Customer request status history |
| [`CUST_REQUEST_NOTE`](#cust_request_note) | Customer request notes |
| [`CUST_REQUEST_CONTENT`](#cust_request_content) | Content linked to customer request records (documents, images, text) |
| [`CUST_REQUEST_ATTRIBUTE`](#cust_request_attribute) | Attributes of customer request records |
| [`CUST_REQUEST_ITEM`](#cust_request_item) | Customer request lines |
| [`CUST_REQUEST_CATEGORY`](#cust_request_category) | Customer request categories |
| [`CUST_REQUEST_COMM_EVENT`](#cust_request_comm_event) | Communications about a request |
| [`CUST_REQUEST_ITEM_WORK_EFFORT`](#cust_request_item_work_effort) | Work efforts linked to a request line |
| [`CUST_REQUEST_RESOLUTION`](#cust_request_resolution) | Request resolutions |
| [`CUST_REQUEST_PARTY`](#cust_request_party) | Parties of a request |
| [`CUST_REQUEST_WORK_EFFORT`](#cust_request_work_effort) | Work efforts linked to a request |
| [`RESPONDING_PARTY`](#responding_party) | Suppliers asked to respond to a request |
| [`QUOTE_TERM_ATTRIBUTE`](#quote_term_attribute) | Attributes of quotation terms |
| [`CUST_REQUEST_ITEM_NOTE`](#cust_request_item_note) | Notes of request lines |

## QUOTE

Quotations

**Primary key:** `QUOTE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `QUOTE_ID` | varchar | 20 | Record ID (primary key) |
| `QUOTE_TYPE_ID` | varchar | 20 | Quote type |
| `PARTY_ID` | varchar | 20 | Party |
| `ISSUE_DATE` | timestamptz |  | Issue date |
| `STATUS_ID` | varchar | 20 | Status code |
| `CURRENCY_UOM_ID` | varchar | 20 | Currency |
| `PRODUCT_STORE_ID` | varchar | 20 | Product store |
| `SALES_CHANNEL_ENUM_ID` | varchar | 20 | Sales channel |
| `VALID_FROM_DATE` | timestamptz |  | Valid from date |
| `VALID_THRU_DATE` | timestamptz |  | Valid until |
| `QUOTE_NAME` | varchar | 100 | Quote name |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `QUOTE_TYPE_ID` | [`QUOTE_TYPE`](#quote_type) | matches QUOTE_TYPE_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](07-magaza.md#product_store) | matches PRODUCT_STORE_ID |
| `SALES_CHANNEL_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | matches ENUM_ID |

## QUOTE_TYPE_ATTR

Attributes of quote types

**Primary key:** `QUOTE_TYPE_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `QUOTE_TYPE_ID` | varchar | 20 | Quote type |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `QUOTE_TYPE_ID` | [`QUOTE_TYPE`](#quote_type) | matches QUOTE_TYPE_ID |

## QUOTE_TYPE

Quote types

**Primary key:** `QUOTE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `QUOTE_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## QUOTE_TERM

Quote terms

**Primary key:** `TERM_TYPE_ID + QUOTE_ID + QUOTE_ITEM_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TERM_TYPE_ID` | varchar | 20 | Term type |
| `QUOTE_ID` | varchar | 20 | Quote |
| `QUOTE_ITEM_SEQ_ID` | varchar | 20 | Quotation line number |
| `TERM_VALUE` | numeric | 20,0 | Value of the term |
| `UOM_ID` | varchar | 20 | Unit of measure |
| `TERM_DAYS` | numeric | 20,0 | Number of days of the term |
| `TEXT_VALUE` | varchar | 255 | Text value |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `QUOTE_ID` | [`QUOTE`](#quote) | matches QUOTE_ID |
| `QUOTE_ITEM_SEQ_ID` | [`QUOTE_ITEM`](#quote_item) | QUOTE_ID, QUOTE_ITEM_SEQ_ID match together |
| `TERM_TYPE_ID` | [`TERM_TYPE`](03-sozlesme.md#term_type) | matches TERM_TYPE_ID |

## QUOTE_ROLE

Parties of quote records and their roles

**Primary key:** `QUOTE_ID + PARTY_ID + ROLE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `QUOTE_ID` | varchar | 20 | Quote |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `QUOTE_ID` | [`QUOTE`](#quote) | matches QUOTE_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |

## QUOTE_NOTE

Quote notes

**Primary key:** `QUOTE_ID + NOTE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `QUOTE_ID` | varchar | 20 | Quote |
| `NOTE_ID` | varchar | 20 | Note data |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `QUOTE_ID` | [`QUOTE`](#quote) | matches QUOTE_ID |
| `NOTE_ID` | [`NOTE_DATA`](23-ortak.md#note_data) | matches NOTE_ID |

## QUOTE_ATTRIBUTE

Attributes of quote records

**Primary key:** `QUOTE_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `QUOTE_ID` | varchar | 20 | Quote |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |
| `ATTR_DESCRIPTION` | varchar | 255 | Attribute description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `QUOTE_ID` | [`QUOTE`](#quote) | matches QUOTE_ID |

## QUOTE_ITEM

Quotation lines

**Primary key:** `QUOTE_ID + QUOTE_ITEM_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `QUOTE_ID` | varchar | 20 | Quote |
| `QUOTE_ITEM_SEQ_ID` | varchar | 20 | Quotation line number |
| `PRODUCT_ID` | varchar | 20 | Product |
| `PRODUCT_FEATURE_ID` | varchar | 20 | Product feature |
| `DELIVERABLE_TYPE_ID` | varchar | 20 | Deliverable type |
| `SKILL_TYPE_ID` | varchar | 20 | Skill type |
| `UOM_ID` | varchar | 20 | Unit of measure |
| `WORK_EFFORT_ID` | varchar | 20 | Work effort |
| `CUST_REQUEST_ID` | varchar | 20 | Customer request |
| `CUST_REQUEST_ITEM_SEQ_ID` | varchar | 20 | Request line number |
| `QUANTITY` | numeric | 18,6 | Quantity |
| `SELECTED_AMOUNT` | numeric | 18,6 | Selected amount (kg, metres) |
| `QUOTE_UNIT_PRICE` | numeric | 18,2 | Quote unit price |
| `RESERV_START` | timestamptz |  | Reservation start |
| `RESERV_LENGTH` | numeric | 18,6 | Reservation length |
| `RESERV_PERSONS` | numeric | 18,6 | Number of persons in the reservation |
| `CONFIG_ID` | varchar | 20 | Configuration ID |
| `ESTIMATED_DELIVERY_DATE` | timestamptz |  | Estimated delivery date |
| `COMMENTS` | varchar | 255 | Comments |
| `IS_PROMO` | char | 1 | Promotion line? (`Y`, `N`) |
| `LEAD_TIME_DAYS` | numeric | 20,0 | Lead time in days |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `QUOTE_ID` | [`QUOTE`](#quote) | matches QUOTE_ID |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `PRODUCT_FEATURE_ID` | [`PRODUCT_FEATURE`](05-kategori.md#product_feature) | matches PRODUCT_FEATURE_ID |
| `DELIVERABLE_TYPE_ID` | [`DELIVERABLE_TYPE`](19-is.md#deliverable_type) | matches DELIVERABLE_TYPE_ID |
| `SKILL_TYPE_ID` | [`SKILL_TYPE`](20-ik.md#skill_type) | matches SKILL_TYPE_ID |
| `UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `WORK_EFFORT_ID` | [`WORK_EFFORT`](19-is.md#work_effort) | matches WORK_EFFORT_ID |
| `CUST_REQUEST_ID` | [`CUST_REQUEST`](#cust_request) | matches CUST_REQUEST_ID |
| `CUST_REQUEST_ITEM_SEQ_ID` | [`CUST_REQUEST_ITEM`](#cust_request_item) | CUST_REQUEST_ID, CUST_REQUEST_ITEM_SEQ_ID match together |

## QUOTE_ADJUSTMENT

Taxes, shipping and discounts of a quotation

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `QUOTE_ADJUSTMENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `QUOTE_ADJUSTMENT_ID` | varchar | 20 | Record ID (primary key) |
| `QUOTE_ID` | varchar | 20 | Quote |
| `QUOTE_ITEM_SEQ_ID` | varchar | 20 | Quotation line number |
| `COMMENTS` | varchar | 255 | Comments |
| `DESCRIPTION` | varchar | 255 | Description |
| `AMOUNT` | numeric | 18,2 | Amount |
| `PRODUCT_PROMO_ID` | varchar | 20 | Product promo |
| `PRODUCT_PROMO_RULE_ID` | varchar | 20 | Promotion rule |
| `PRODUCT_PROMO_ACTION_SEQ_ID` | varchar | 20 | Promotion action number |
| `PRODUCT_FEATURE_ID` | varchar | 20 | Product feature |
| `CORRESPONDING_PRODUCT_ID` | varchar | 20 | Corresponding product |
| `SOURCE_REFERENCE_ID` | varchar | 60 | Source reference |
| `SOURCE_PERCENTAGE` | numeric | 18,6 | Source percentage |
| `CUSTOMER_REFERENCE_ID` | varchar | 60 | Customer reference |
| `PRIMARY_GEO_ID` | varchar | 20 | Primary region |
| `SECONDARY_GEO_ID` | varchar | 20 | Secondary region |
| `EXEMPT_AMOUNT` | numeric | 18,2 | Exempt amount |
| `TAX_AUTH_GEO_ID` | varchar | 20 | Tax authority region |
| `TAX_AUTH_PARTY_ID` | varchar | 20 | Tax authority party |
| `OVERRIDE_GL_ACCOUNT_ID` | varchar | 20 | Overriding ledger account |
| `INCLUDE_IN_TAX` | char | 1 | Included in the tax base? (`Y`, `N`) |
| `INCLUDE_IN_SHIPPING` | char | 1 | Included in shipping? (`Y`, `N`) |
| `CREATED_DATE` | timestamptz |  | Creation date |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Created by user |
| `LAST_MODIFIED_DATE` | timestamptz |  | Last modified date |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Last modified by user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `QUOTE_ID` | [`QUOTE`](#quote) | matches QUOTE_ID |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |
| `QUOTE_ITEM_SEQ_ID` | [`QUOTE_ITEM`](#quote_item) | QUOTE_ID, QUOTE_ITEM_SEQ_ID match together |
| `PRODUCT_PROMO_ID` | [`PRODUCT_PROMO`](06-fiyat.md#product_promo) | matches PRODUCT_PROMO_ID |
| `PRODUCT_PROMO_RULE_ID` | [`PRODUCT_PROMO_RULE`](06-fiyat.md#product_promo_rule) | PRODUCT_PROMO_ID, PRODUCT_PROMO_RULE_ID match together |
| `PRODUCT_PROMO_ACTION_SEQ_ID` | [`PRODUCT_PROMO_ACTION`](06-fiyat.md#product_promo_action) | PRODUCT_PROMO_ID, PRODUCT_PROMO_RULE_ID, PRODUCT_PROMO_ACTION_SEQ_ID match together |
| `PRIMARY_GEO_ID` | [`GEO`](23-ortak.md#geo) | matches GEO_ID |
| `SECONDARY_GEO_ID` | [`GEO`](23-ortak.md#geo) | matches GEO_ID |
| `TAX_AUTH_PARTY_ID` | [`TAX_AUTHORITY`](14-fatura.md#tax_authority) | TAX_AUTH_GEO_ID, TAX_AUTH_PARTY_ID match together |
| `OVERRIDE_GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | matches GL_ACCOUNT_ID |

## QUOTE_COEFFICIENT

Coefficients used in a quotation

**Primary key:** `QUOTE_ID + COEFF_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `QUOTE_ID` | varchar | 20 | Quote |
| `COEFF_NAME` | varchar | 60 | Coeff name |
| `COEFF_VALUE` | numeric | 18,6 | Coeff value |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `QUOTE_ID` | [`QUOTE`](#quote) | matches QUOTE_ID |

## QUOTE_WORK_EFFORT

Work efforts linked to a quotation

**Primary key:** `QUOTE_ID + WORK_EFFORT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `QUOTE_ID` | varchar | 20 | Quote |
| `WORK_EFFORT_ID` | varchar | 20 | Work effort |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `QUOTE_ID` | [`QUOTE`](#quote) | matches QUOTE_ID |
| `WORK_EFFORT_ID` | [`WORK_EFFORT`](19-is.md#work_effort) | matches WORK_EFFORT_ID |

## CUST_REQUEST

Customer requests

**Primary key:** `CUST_REQUEST_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CUST_REQUEST_ID` | varchar | 20 | Record ID (primary key) |
| `CUST_REQUEST_TYPE_ID` | varchar | 20 | Customer request type |
| `CUST_REQUEST_CATEGORY_ID` | varchar | 20 | Customer request category |
| `STATUS_ID` | varchar | 20 | Status code |
| `FROM_PARTY_ID` | varchar | 20 | From party |
| `PRIORITY` | numeric | 20,0 | Priority |
| `CUST_REQUEST_DATE` | timestamptz |  | Request date |
| `RESPONSE_REQUIRED_DATE` | timestamptz |  | Response required by |
| `CUST_REQUEST_NAME` | varchar | 100 | Request name |
| `DESCRIPTION` | varchar | 255 | Description |
| `MAXIMUM_AMOUNT_UOM_ID` | varchar | 20 | Maximum amount unit |
| `PRODUCT_STORE_ID` | varchar | 20 | Product store |
| `SALES_CHANNEL_ENUM_ID` | varchar | 20 | Sales channel |
| `FULFILL_CONTACT_MECH_ID` | varchar | 20 | Fulfilment address |
| `CURRENCY_UOM_ID` | varchar | 20 | Currency |
| `OPEN_DATE_TIME` | timestamptz |  | Date and time opened |
| `CLOSED_DATE_TIME` | timestamptz |  | Date and time closed |
| `INTERNAL_COMMENT` | varchar | 255 | Internal comment |
| `REASON` | varchar | 255 | Reason |
| `CREATED_DATE` | timestamptz |  | Creation date |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Created by user |
| `LAST_MODIFIED_DATE` | timestamptz |  | Last modified date |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Last modified by user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CUST_REQUEST_TYPE_ID` | [`CUST_REQUEST_TYPE`](#cust_request_type) | matches CUST_REQUEST_TYPE_ID |
| `CUST_REQUEST_CATEGORY_ID` | [`CUST_REQUEST_CATEGORY`](#cust_request_category) | matches CUST_REQUEST_CATEGORY_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `FROM_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `MAXIMUM_AMOUNT_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](07-magaza.md#product_store) | matches PRODUCT_STORE_ID |
| `SALES_CHANNEL_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | matches ENUM_ID |
| `FULFILL_CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | matches CONTACT_MECH_ID |
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |

## CUST_REQUEST_TYPE_ATTR

Attributes of customer request types

**Primary key:** `CUST_REQUEST_TYPE_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CUST_REQUEST_TYPE_ID` | varchar | 20 | Customer request type |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CUST_REQUEST_TYPE_ID` | [`CUST_REQUEST_TYPE`](#cust_request_type) | matches CUST_REQUEST_TYPE_ID |

## CUST_REQUEST_TYPE

Customer request types

**Primary key:** `CUST_REQUEST_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CUST_REQUEST_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |
| `PARTY_ID` | varchar | 20 | Party |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |

## CUST_REQUEST_STATUS

Customer request status history

**Primary key:** `CUST_REQUEST_STATUS_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CUST_REQUEST_STATUS_ID` | varchar | 20 | Record ID (primary key) |
| `STATUS_ID` | varchar | 20 | Status code |
| `CUST_REQUEST_ID` | varchar | 20 | Customer request |
| `CUST_REQUEST_ITEM_SEQ_ID` | varchar | 20 | Request line number |
| `STATUS_DATE` | timestamptz |  | Status date |
| `CHANGE_BY_USER_LOGIN_ID` | varchar | 255 | Changed by user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `CUST_REQUEST_ID` | [`CUST_REQUEST`](#cust_request) | matches CUST_REQUEST_ID |
| `CUST_REQUEST_ITEM_SEQ_ID` | [`CUST_REQUEST_ITEM`](#cust_request_item) | CUST_REQUEST_ID, CUST_REQUEST_ITEM_SEQ_ID match together |
| `CHANGE_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |

## CUST_REQUEST_NOTE

Customer request notes

**Primary key:** `CUST_REQUEST_ID + NOTE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CUST_REQUEST_ID` | varchar | 20 | Customer request |
| `NOTE_ID` | varchar | 20 | Note data |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CUST_REQUEST_ID` | [`CUST_REQUEST`](#cust_request) | matches CUST_REQUEST_ID |
| `NOTE_ID` | [`NOTE_DATA`](23-ortak.md#note_data) | matches NOTE_ID |

## CUST_REQUEST_CONTENT

Content linked to customer request records (documents, images, text)

**Primary key:** `CUST_REQUEST_ID + CONTENT_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CUST_REQUEST_ID` | varchar | 20 | Customer request |
| `CONTENT_ID` | varchar | 20 | Content |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CUST_REQUEST_ID` | [`CUST_REQUEST`](#cust_request) | matches CUST_REQUEST_ID |
| `CONTENT_ID` | [`CONTENT`](22-icerik.md#content) | matches CONTENT_ID |

## CUST_REQUEST_ATTRIBUTE

Attributes of customer request records

**Primary key:** `CUST_REQUEST_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CUST_REQUEST_ID` | varchar | 20 | Customer request |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |
| `ATTR_DESCRIPTION` | varchar | 255 | Attribute description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CUST_REQUEST_ID` | [`CUST_REQUEST`](#cust_request) | matches CUST_REQUEST_ID |

## CUST_REQUEST_ITEM

Customer request lines

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `CUST_REQUEST_ID + CUST_REQUEST_ITEM_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CUST_REQUEST_ID` | varchar | 20 | Customer request |
| `CUST_REQUEST_ITEM_SEQ_ID` | varchar | 20 | Request line number |
| `CUST_REQUEST_RESOLUTION_ID` | varchar | 20 | Customer request resolution |
| `STATUS_ID` | varchar | 20 | Status code |
| `PRIORITY` | numeric | 20,0 | Priority |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |
| `REQUIRED_BY_DATE` | timestamptz |  | Required by |
| `PRODUCT_ID` | varchar | 20 | Product |
| `QUANTITY` | numeric | 18,6 | Quantity |
| `SELECTED_AMOUNT` | numeric | 18,6 | Selected amount (kg, metres) |
| `MAXIMUM_AMOUNT` | numeric | 18,2 | Maximum amount |
| `RESERV_START` | timestamptz |  | Reservation start |
| `RESERV_LENGTH` | numeric | 18,6 | Reservation length |
| `RESERV_PERSONS` | numeric | 18,6 | Number of persons in the reservation |
| `CONFIG_ID` | varchar | 20 | Configuration ID |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CUST_REQUEST_ID` | [`CUST_REQUEST`](#cust_request) | matches CUST_REQUEST_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `CUST_REQUEST_RESOLUTION_ID` | [`CUST_REQUEST_RESOLUTION`](#cust_request_resolution) | matches CUST_REQUEST_RESOLUTION_ID |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |

## CUST_REQUEST_CATEGORY

Customer request categories

**Primary key:** `CUST_REQUEST_CATEGORY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CUST_REQUEST_CATEGORY_ID` | varchar | 20 | Record ID (primary key) |
| `CUST_REQUEST_TYPE_ID` | varchar | 20 | Customer request type |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CUST_REQUEST_TYPE_ID` | [`CUST_REQUEST_TYPE`](#cust_request_type) | matches CUST_REQUEST_TYPE_ID |

## CUST_REQUEST_COMM_EVENT

Communications about a request

**Primary key:** `CUST_REQUEST_ID + COMMUNICATION_EVENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CUST_REQUEST_ID` | varchar | 20 | Customer request |
| `COMMUNICATION_EVENT_ID` | varchar | 20 | Communication event |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CUST_REQUEST_ID` | [`CUST_REQUEST`](#cust_request) | matches CUST_REQUEST_ID |
| `COMMUNICATION_EVENT_ID` | [`COMMUNICATION_EVENT`](02-iletisim.md#communication_event) | matches COMMUNICATION_EVENT_ID |

## CUST_REQUEST_ITEM_WORK_EFFORT

Work efforts linked to a request line

**Primary key:** `CUST_REQUEST_ID + CUST_REQUEST_ITEM_SEQ_ID + WORK_EFFORT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CUST_REQUEST_ID` | varchar | 20 | Customer request |
| `CUST_REQUEST_ITEM_SEQ_ID` | varchar | 20 | Request line number |
| `WORK_EFFORT_ID` | varchar | 20 | Work effort |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CUST_REQUEST_ITEM_SEQ_ID` | [`CUST_REQUEST_ITEM`](#cust_request_item) | CUST_REQUEST_ID, CUST_REQUEST_ITEM_SEQ_ID match together |
| `CUST_REQUEST_ID` | [`CUST_REQUEST`](#cust_request) | matches CUST_REQUEST_ID |
| `WORK_EFFORT_ID` | [`WORK_EFFORT`](19-is.md#work_effort) | matches WORK_EFFORT_ID |

## CUST_REQUEST_RESOLUTION

Request resolutions

**Primary key:** `CUST_REQUEST_RESOLUTION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CUST_REQUEST_RESOLUTION_ID` | varchar | 20 | Record ID (primary key) |
| `CUST_REQUEST_TYPE_ID` | varchar | 20 | Customer request type |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CUST_REQUEST_TYPE_ID` | [`CUST_REQUEST_TYPE`](#cust_request_type) | matches CUST_REQUEST_TYPE_ID |

## CUST_REQUEST_PARTY

Parties of a request

**Primary key:** `CUST_REQUEST_ID + PARTY_ID + ROLE_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CUST_REQUEST_ID` | varchar | 20 | Customer request |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CUST_REQUEST_ID` | [`CUST_REQUEST`](#cust_request) | matches CUST_REQUEST_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |

## CUST_REQUEST_WORK_EFFORT

Work efforts linked to a request

**Primary key:** `CUST_REQUEST_ID + WORK_EFFORT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CUST_REQUEST_ID` | varchar | 20 | Customer request |
| `WORK_EFFORT_ID` | varchar | 20 | Work effort |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CUST_REQUEST_ID` | [`CUST_REQUEST`](#cust_request) | matches CUST_REQUEST_ID |
| `WORK_EFFORT_ID` | [`WORK_EFFORT`](19-is.md#work_effort) | matches WORK_EFFORT_ID |

## RESPONDING_PARTY

Suppliers asked to respond to a request

**Primary key:** `RESPONDING_PARTY_SEQ_ID + CUST_REQUEST_ID + PARTY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RESPONDING_PARTY_SEQ_ID` | varchar | 20 | Responding party number |
| `CUST_REQUEST_ID` | varchar | 20 | Customer request |
| `PARTY_ID` | varchar | 20 | Party |
| `CONTACT_MECH_ID` | varchar | 20 | Contact detail |
| `DATE_SENT` | timestamptz |  | Date sent |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CUST_REQUEST_ID` | [`CUST_REQUEST`](#cust_request) | matches CUST_REQUEST_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | matches CONTACT_MECH_ID |

## QUOTE_TERM_ATTRIBUTE

Attributes of quotation terms

**Primary key:** `TERM_TYPE_ID + QUOTE_ID + QUOTE_ITEM_SEQ_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TERM_TYPE_ID` | varchar | 20 | Term type |
| `QUOTE_ID` | varchar | 20 | Quote |
| `QUOTE_ITEM_SEQ_ID` | varchar | 20 | Quotation line number |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |
| `ATTR_DESCRIPTION` | varchar | 255 | Attribute description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `QUOTE_ITEM_SEQ_ID` | [`QUOTE_TERM`](#quote_term) | TERM_TYPE_ID, QUOTE_ID, QUOTE_ITEM_SEQ_ID match together |

## CUST_REQUEST_ITEM_NOTE

Notes of request lines

**Primary key:** `CUST_REQUEST_ID + CUST_REQUEST_ITEM_SEQ_ID + NOTE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CUST_REQUEST_ID` | varchar | 20 | Customer request |
| `CUST_REQUEST_ITEM_SEQ_ID` | varchar | 20 | Request line number |
| `NOTE_ID` | varchar | 20 | Note data |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CUST_REQUEST_ITEM_SEQ_ID` | [`CUST_REQUEST_ITEM`](#cust_request_item) | CUST_REQUEST_ID, CUST_REQUEST_ITEM_SEQ_ID match together |
| `NOTE_ID` | [`NOTE_DATA`](23-ortak.md#note_data) | matches NOTE_ID |
