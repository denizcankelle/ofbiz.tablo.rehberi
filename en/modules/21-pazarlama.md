# Marketing and Sales Opportunities

[← Home](../README.md) · [Türkçe](../../moduller/21-pazarlama.md) · 32 tables

| Table | Description |
|---|---|
| [`MARKETING_CAMPAIGN`](#marketing_campaign) | Marketing campaigns |
| [`MARKETING_CAMPAIGN_ROLE`](#marketing_campaign_role) | Parties of marketing campaign records and their roles |
| [`MARKETING_CAMPAIGN_NOTE`](#marketing_campaign_note) | Marketing campaign notes |
| [`MARKETING_CAMPAIGN_PRICE`](#marketing_campaign_price) | Price rules of a marketing campaign |
| [`MARKETING_CAMPAIGN_PROMO`](#marketing_campaign_promo) | Promotions of a marketing campaign |
| [`CONTACT_LIST`](#contact_list) | Contact lists |
| [`CONTACT_LIST_TYPE`](#contact_list_type) | Contact list types |
| [`CONTACT_LIST_PARTY`](#contact_list_party) | Parties in a contact list |
| [`CONTACT_LIST_PARTY_STATUS`](#contact_list_party_status) | Status history of parties in a contact list |
| [`CONTACT_LIST_COMM_STATUS`](#contact_list_comm_status) | Status of messages sent to a contact list |
| [`WEB_SITE_CONTACT_LIST`](#web_site_contact_list) | Contact lists of a website |
| [`SEGMENT_GROUP`](#segment_group) | Customer segments |
| [`SEGMENT_GROUP_TYPE`](#segment_group_type) | Segment group types |
| [`SEGMENT_GROUP_ROLE`](#segment_group_role) | Parties of segment group records and their roles |
| [`SEGMENT_GROUP_CLASSIFICATION`](#segment_group_classification) | Classifications in a segment |
| [`SEGMENT_GROUP_GEO`](#segment_group_geo) | Regions in a segment |
| [`TRACKING_CODE`](#tracking_code) | Advertising tracking codes |
| [`TRACKING_CODE_TYPE`](#tracking_code_type) | Tracking code types |
| [`TRACKING_CODE_ORDER`](#tracking_code_order) | Orders from a tracking code |
| [`TRACKING_CODE_ORDER_RETURN`](#tracking_code_order_return) | Returns of orders from a tracking code |
| [`TRACKING_CODE_VISIT`](#tracking_code_visit) | Visits from a tracking code |
| [`SALES_OPPORTUNITY`](#sales_opportunity) | Sales opportunities |
| [`SALES_OPPORTUNITY_ROLE`](#sales_opportunity_role) | Parties of sales opportunity records and their roles |
| [`SALES_OPPORTUNITY_HISTORY`](#sales_opportunity_history) | Change history of sales opportunities |
| [`SALES_OPPORTUNITY_STAGE`](#sales_opportunity_stage) | Sales opportunity stages |
| [`SALES_OPPORTUNITY_WORK_EFFORT`](#sales_opportunity_work_effort) | Work efforts linked to an opportunity |
| [`SALES_OPPORTUNITY_QUOTE`](#sales_opportunity_quote) | Quotations linked to an opportunity |
| [`SALES_OPPORTUNITY_COMPETITOR`](#sales_opportunity_competitor) | Competitors in an opportunity |
| [`SALES_OPPORTUNITY_TRCK_CODE`](#sales_opportunity_trck_code) | Tracking codes of an opportunity |
| [`SALES_FORECAST`](#sales_forecast) | Sales forecasts |
| [`SALES_FORECAST_DETAIL`](#sales_forecast_detail) | Sales forecast details |
| [`SALES_FORECAST_HISTORY`](#sales_forecast_history) | Change history of sales forecasts |

## MARKETING_CAMPAIGN

Marketing campaigns

**Primary key:** `MARKETING_CAMPAIGN_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `MARKETING_CAMPAIGN_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_CAMPAIGN_ID` | varchar | 20 | Parent campaign |
| `STATUS_ID` | varchar | 20 | Status code |
| `CAMPAIGN_NAME` | varchar | 100 | Promotion name |
| `CAMPAIGN_SUMMARY` | text |  | Campaign summary |
| `BUDGETED_COST` | numeric | 18,2 | Budgeted cost |
| `ACTUAL_COST` | numeric | 18,2 | Actual cost |
| `ESTIMATED_COST` | numeric | 18,2 | Estimated cost |
| `CURRENCY_UOM_ID` | varchar | 20 | Currency |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `IS_ACTIVE` | char | 1 | Active? (`Y`, `N`) |
| `CONVERTED_LEADS` | varchar | 20 | Converted leads |
| `EXPECTED_RESPONSE_PERCENT` | float8 |  | Expected response percent |
| `EXPECTED_REVENUE` | numeric | 18,2 | Expected revenue |
| `NUM_SENT` | numeric | 20,0 | Number sent |
| `START_DATE` | timestamptz |  | Start date |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Created by user |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Last modified by user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |

## MARKETING_CAMPAIGN_ROLE

Parties of marketing campaign records and their roles

**Primary key:** `MARKETING_CAMPAIGN_ID + PARTY_ID + ROLE_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `MARKETING_CAMPAIGN_ID` | varchar | 20 | Marketing campaign |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `MARKETING_CAMPAIGN_ID` | [`MARKETING_CAMPAIGN`](#marketing_campaign) | matches MARKETING_CAMPAIGN_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |

## MARKETING_CAMPAIGN_NOTE

Marketing campaign notes

**Primary key:** `MARKETING_CAMPAIGN_ID + NOTE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `MARKETING_CAMPAIGN_ID` | varchar | 20 | Marketing campaign |
| `NOTE_ID` | varchar | 20 | Note data |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `MARKETING_CAMPAIGN_ID` | [`MARKETING_CAMPAIGN`](#marketing_campaign) | matches MARKETING_CAMPAIGN_ID |
| `NOTE_ID` | [`NOTE_DATA`](23-ortak.md#note_data) | matches NOTE_ID |

## MARKETING_CAMPAIGN_PRICE

Price rules of a marketing campaign

**Primary key:** `MARKETING_CAMPAIGN_ID + PRODUCT_PRICE_RULE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `MARKETING_CAMPAIGN_ID` | varchar | 20 | Marketing campaign |
| `PRODUCT_PRICE_RULE_ID` | varchar | 20 | Product price rule |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `MARKETING_CAMPAIGN_ID` | [`MARKETING_CAMPAIGN`](#marketing_campaign) | matches MARKETING_CAMPAIGN_ID |
| `PRODUCT_PRICE_RULE_ID` | [`PRODUCT_PRICE_RULE`](06-fiyat.md#product_price_rule) | matches PRODUCT_PRICE_RULE_ID |

## MARKETING_CAMPAIGN_PROMO

Promotions of a marketing campaign

**Primary key:** `MARKETING_CAMPAIGN_ID + PRODUCT_PROMO_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `MARKETING_CAMPAIGN_ID` | varchar | 20 | Marketing campaign |
| `PRODUCT_PROMO_ID` | varchar | 20 | Product promo |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `MARKETING_CAMPAIGN_ID` | [`MARKETING_CAMPAIGN`](#marketing_campaign) | matches MARKETING_CAMPAIGN_ID |
| `PRODUCT_PROMO_ID` | [`PRODUCT_PROMO`](06-fiyat.md#product_promo) | matches PRODUCT_PROMO_ID |

## CONTACT_LIST

Contact lists

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `CONTACT_LIST_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTACT_LIST_ID` | varchar | 20 | Record ID (primary key) |
| `CONTACT_LIST_TYPE_ID` | varchar | 20 | Contact list type |
| `CONTACT_MECH_TYPE_ID` | varchar | 20 | Contact detail type |
| `MARKETING_CAMPAIGN_ID` | varchar | 20 | Marketing campaign |
| `CONTACT_LIST_NAME` | varchar | 100 | List name |
| `DESCRIPTION` | varchar | 255 | Description |
| `COMMENTS` | varchar | 255 | Comments |
| `IS_PUBLIC` | char | 1 | Public? (`Y`, `N`) |
| `OWNER_PARTY_ID` | varchar | 20 | Owner |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Created by user |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Last modified by user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `MARKETING_CAMPAIGN_ID` | [`MARKETING_CAMPAIGN`](#marketing_campaign) | matches MARKETING_CAMPAIGN_ID |
| `CONTACT_LIST_TYPE_ID` | [`CONTACT_LIST_TYPE`](#contact_list_type) | matches CONTACT_LIST_TYPE_ID |
| `CONTACT_MECH_TYPE_ID` | [`CONTACT_MECH_TYPE`](02-iletisim.md#contact_mech_type) | matches CONTACT_MECH_TYPE_ID |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |
| `LAST_MODIFIED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |
| `OWNER_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |

## CONTACT_LIST_TYPE

Contact list types

**Primary key:** `CONTACT_LIST_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTACT_LIST_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## CONTACT_LIST_PARTY

Parties in a contact list

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `CONTACT_LIST_ID + PARTY_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTACT_LIST_ID` | varchar | 20 | Contact list |
| `PARTY_ID` | varchar | 20 | Party |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `STATUS_ID` | varchar | 20 | Status code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONTACT_LIST_ID` | [`CONTACT_LIST`](#contact_list) | matches CONTACT_LIST_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |

## CONTACT_LIST_PARTY_STATUS

Status history of parties in a contact list

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `CONTACT_LIST_ID + PARTY_ID + FROM_DATE + STATUS_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTACT_LIST_ID` | varchar | 20 | Contact list |
| `PARTY_ID` | varchar | 20 | Party |
| `FROM_DATE` | timestamptz |  | Start date |
| `STATUS_DATE` | timestamptz |  | Status date |
| `STATUS_ID` | varchar | 20 | Status code |
| `SET_BY_USER_LOGIN_ID` | varchar | 255 | User who changed the status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FROM_DATE` | [`CONTACT_LIST_PARTY`](#contact_list_party) | CONTACT_LIST_ID, PARTY_ID, FROM_DATE match together |

## CONTACT_LIST_COMM_STATUS

Status of messages sent to a contact list

**Primary key:** `CONTACT_LIST_ID + COMMUNICATION_EVENT_ID + CONTACT_MECH_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTACT_LIST_ID` | varchar | 20 | Contact list |
| `COMMUNICATION_EVENT_ID` | varchar | 20 | Communication event |
| `CONTACT_MECH_ID` | varchar | 20 | Contact detail |
| `PARTY_ID` | varchar | 20 | Party |
| `MESSAGE_ID` | varchar | 255 | Message ID |
| `STATUS_ID` | varchar | 20 | Status code |
| `CHANGE_BY_USER_LOGIN_ID` | varchar | 255 | Changed by user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONTACT_LIST_ID` | [`CONTACT_LIST`](#contact_list) | matches CONTACT_LIST_ID |
| `COMMUNICATION_EVENT_ID` | [`COMMUNICATION_EVENT`](02-iletisim.md#communication_event) | matches COMMUNICATION_EVENT_ID |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | matches CONTACT_MECH_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `CHANGE_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |

## WEB_SITE_CONTACT_LIST

Contact lists of a website

**Primary key:** `WEB_SITE_ID + CONTACT_LIST_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WEB_SITE_ID` | varchar | 20 | Website |
| `CONTACT_LIST_ID` | varchar | 20 | Contact list |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WEB_SITE_ID` | [`WEB_SITE`](24-sistem.md#web_site) | matches WEB_SITE_ID |
| `CONTACT_LIST_ID` | [`CONTACT_LIST`](#contact_list) | matches CONTACT_LIST_ID |

## SEGMENT_GROUP

Customer segments

**Primary key:** `SEGMENT_GROUP_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SEGMENT_GROUP_ID` | varchar | 20 | Record ID (primary key) |
| `SEGMENT_GROUP_TYPE_ID` | varchar | 20 | Segment group type |
| `DESCRIPTION` | varchar | 255 | Description |
| `PRODUCT_STORE_ID` | varchar | 20 | Product store |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SEGMENT_GROUP_TYPE_ID` | [`SEGMENT_GROUP_TYPE`](#segment_group_type) | matches SEGMENT_GROUP_TYPE_ID |
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](07-magaza.md#product_store) | matches PRODUCT_STORE_ID |

## SEGMENT_GROUP_TYPE

Segment group types

**Primary key:** `SEGMENT_GROUP_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SEGMENT_GROUP_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## SEGMENT_GROUP_ROLE

Parties of segment group records and their roles

**Primary key:** `SEGMENT_GROUP_ID + PARTY_ID + ROLE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SEGMENT_GROUP_ID` | varchar | 20 | Segment group |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SEGMENT_GROUP_ID` | [`SEGMENT_GROUP`](#segment_group) | matches SEGMENT_GROUP_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |

## SEGMENT_GROUP_CLASSIFICATION

Classifications in a segment

**Primary key:** `SEGMENT_GROUP_ID + PARTY_CLASSIFICATION_GROUP_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SEGMENT_GROUP_ID` | varchar | 20 | Segment group |
| `PARTY_CLASSIFICATION_GROUP_ID` | varchar | 20 | Party classification group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SEGMENT_GROUP_ID` | [`SEGMENT_GROUP`](#segment_group) | matches SEGMENT_GROUP_ID |
| `PARTY_CLASSIFICATION_GROUP_ID` | [`PARTY_CLASSIFICATION_GROUP`](01-kisi.md#party_classification_group) | matches PARTY_CLASSIFICATION_GROUP_ID |

## SEGMENT_GROUP_GEO

Regions in a segment

**Primary key:** `SEGMENT_GROUP_ID + GEO_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SEGMENT_GROUP_ID` | varchar | 20 | Segment group |
| `GEO_ID` | varchar | 20 | Region |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SEGMENT_GROUP_ID` | [`SEGMENT_GROUP`](#segment_group) | matches SEGMENT_GROUP_ID |
| `GEO_ID` | [`GEO`](23-ortak.md#geo) | matches GEO_ID |

## TRACKING_CODE

Advertising tracking codes

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `TRACKING_CODE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TRACKING_CODE_ID` | varchar | 20 | Record ID (primary key) |
| `TRACKING_CODE_TYPE_ID` | varchar | 20 | Tracking code type |
| `MARKETING_CAMPAIGN_ID` | varchar | 20 | Marketing campaign |
| `PROD_CATALOG_ID` | varchar | 20 | Product catalog |
| `COMMENTS` | varchar | 255 | Comments |
| `DESCRIPTION` | varchar | 255 | Description |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `GROUP_ID` | varchar | 20 | Group ID |
| `CREATED_DATE` | timestamptz |  | Creation date |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Created by user |
| `LAST_MODIFIED_DATE` | timestamptz |  | Last modified date |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Last modified by user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `MARKETING_CAMPAIGN_ID` | [`MARKETING_CAMPAIGN`](#marketing_campaign) | matches MARKETING_CAMPAIGN_ID |
| `TRACKING_CODE_TYPE_ID` | [`TRACKING_CODE_TYPE`](#tracking_code_type) | matches TRACKING_CODE_TYPE_ID |

## TRACKING_CODE_TYPE

Tracking code types

**Primary key:** `TRACKING_CODE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TRACKING_CODE_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## TRACKING_CODE_ORDER

Orders from a tracking code

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `ORDER_ID + TRACKING_CODE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Order |
| `TRACKING_CODE_TYPE_ID` | varchar | 20 | Tracking code type |
| `TRACKING_CODE_ID` | varchar | 20 | Tracking code |
| `IS_BILLABLE` | char | 1 | Billable? (`Y`, `N`) |
| `HAS_EXPORTED` | char | 1 | Exported? (`Y`, `N`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](10-siparis.md#order_header) | matches ORDER_ID |
| `TRACKING_CODE_ID` | [`TRACKING_CODE`](#tracking_code) | matches TRACKING_CODE_ID |
| `TRACKING_CODE_TYPE_ID` | [`TRACKING_CODE_TYPE`](#tracking_code_type) | matches TRACKING_CODE_TYPE_ID |

## TRACKING_CODE_ORDER_RETURN

Returns of orders from a tracking code

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `RETURN_ID + ORDER_ID + TRACKING_CODE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RETURN_ID` | varchar | 20 | Return |
| `ORDER_ID` | varchar | 20 | Order |
| `TRACKING_CODE_TYPE_ID` | varchar | 20 | Tracking code type |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Order line number |
| `TRACKING_CODE_ID` | varchar | 20 | Tracking code |
| `IS_BILLABLE` | char | 1 | Billable? (`Y`, `N`) |
| `HAS_EXPORTED` | char | 1 | Exported? (`Y`, `N`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `RETURN_ID` | [`RETURN_HEADER`](12-iade.md#return_header) | matches RETURN_ID |
| `ORDER_ID` | [`ORDER_HEADER`](10-siparis.md#order_header) | matches ORDER_ID |
| `TRACKING_CODE_ID` | [`TRACKING_CODE`](#tracking_code) | matches TRACKING_CODE_ID |
| `TRACKING_CODE_TYPE_ID` | [`TRACKING_CODE_TYPE`](#tracking_code_type) | matches TRACKING_CODE_TYPE_ID |

## TRACKING_CODE_VISIT

Visits from a tracking code

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `TRACKING_CODE_ID + VISIT_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TRACKING_CODE_ID` | varchar | 20 | Tracking code |
| `VISIT_ID` | varchar | 20 | Visit |
| `FROM_DATE` | timestamptz |  | Start date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TRACKING_CODE_ID` | [`TRACKING_CODE`](#tracking_code) | matches TRACKING_CODE_ID |

## SALES_OPPORTUNITY

Sales opportunities

**Primary key:** `SALES_OPPORTUNITY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SALES_OPPORTUNITY_ID` | varchar | 20 | Record ID (primary key) |
| `OPPORTUNITY_NAME` | varchar | 100 | Opportunity name |
| `DESCRIPTION` | text |  | Description |
| `NEXT_STEP` | text |  | Next step |
| `NEXT_STEP_DATE` | timestamptz |  | Next step date |
| `ESTIMATED_AMOUNT` | numeric | 18,2 | Estimated amount |
| `ESTIMATED_PROBABILITY` | numeric | 18,6 | Estimated probability |
| `CURRENCY_UOM_ID` | varchar | 20 | Currency |
| `MARKETING_CAMPAIGN_ID` | varchar | 20 | Marketing campaign |
| `DATA_SOURCE_ID` | varchar | 20 | Data source |
| `ESTIMATED_CLOSE_DATE` | timestamptz |  | Estimated close date |
| `OPPORTUNITY_STAGE_ID` | varchar | 20 | Opportunity stage |
| `TYPE_ENUM_ID` | varchar | 20 | Type |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Created by user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `OPPORTUNITY_STAGE_ID` | [`SALES_OPPORTUNITY_STAGE`](#sales_opportunity_stage) | matches OPPORTUNITY_STAGE_ID |
| `TYPE_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | matches ENUM_ID |
| `MARKETING_CAMPAIGN_ID` | [`MARKETING_CAMPAIGN`](#marketing_campaign) | matches MARKETING_CAMPAIGN_ID |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |
| `DATA_SOURCE_ID` | [`DATA_SOURCE`](23-ortak.md#data_source) | matches DATA_SOURCE_ID |

## SALES_OPPORTUNITY_ROLE

Parties of sales opportunity records and their roles

**Primary key:** `SALES_OPPORTUNITY_ID + PARTY_ID + ROLE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SALES_OPPORTUNITY_ID` | varchar | 20 | Sales opportunity |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SALES_OPPORTUNITY_ID` | [`SALES_OPPORTUNITY`](#sales_opportunity) | matches SALES_OPPORTUNITY_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |

## SALES_OPPORTUNITY_HISTORY

Change history of sales opportunities

**Primary key:** `SALES_OPPORTUNITY_HISTORY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SALES_OPPORTUNITY_HISTORY_ID` | varchar | 20 | Record ID (primary key) |
| `SALES_OPPORTUNITY_ID` | varchar | 20 | Sales opportunity |
| `DESCRIPTION` | text |  | Description |
| `NEXT_STEP` | text |  | Next step |
| `ESTIMATED_AMOUNT` | numeric | 18,2 | Estimated amount |
| `ESTIMATED_PROBABILITY` | numeric | 18,6 | Estimated probability |
| `CURRENCY_UOM_ID` | varchar | 20 | Currency |
| `ESTIMATED_CLOSE_DATE` | timestamptz |  | Estimated close date |
| `OPPORTUNITY_STAGE_ID` | varchar | 20 | Opportunity stage |
| `CHANGE_NOTE` | text |  | Change note |
| `MODIFIED_BY_USER_LOGIN` | varchar | 255 | Changed by user |
| `MODIFIED_TIMESTAMP` | timestamptz |  | Date and time of the change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `OPPORTUNITY_STAGE_ID` | [`SALES_OPPORTUNITY_STAGE`](#sales_opportunity_stage) | matches OPPORTUNITY_STAGE_ID |
| `SALES_OPPORTUNITY_ID` | [`SALES_OPPORTUNITY`](#sales_opportunity) | matches SALES_OPPORTUNITY_ID |
| `MODIFIED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |

## SALES_OPPORTUNITY_STAGE

Sales opportunity stages

**Primary key:** `OPPORTUNITY_STAGE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OPPORTUNITY_STAGE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |
| `DEFAULT_PROBABILITY` | numeric | 18,6 | Default probability |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |

## SALES_OPPORTUNITY_WORK_EFFORT

Work efforts linked to an opportunity

**Primary key:** `SALES_OPPORTUNITY_ID + WORK_EFFORT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SALES_OPPORTUNITY_ID` | varchar | 20 | Sales opportunity |
| `WORK_EFFORT_ID` | varchar | 20 | Work effort |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SALES_OPPORTUNITY_ID` | [`SALES_OPPORTUNITY`](#sales_opportunity) | matches SALES_OPPORTUNITY_ID |
| `WORK_EFFORT_ID` | [`WORK_EFFORT`](19-is.md#work_effort) | matches WORK_EFFORT_ID |

## SALES_OPPORTUNITY_QUOTE

Quotations linked to an opportunity

**Primary key:** `SALES_OPPORTUNITY_ID + QUOTE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SALES_OPPORTUNITY_ID` | varchar | 20 | Sales opportunity |
| `QUOTE_ID` | varchar | 20 | Quote |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SALES_OPPORTUNITY_ID` | [`SALES_OPPORTUNITY`](#sales_opportunity) | matches SALES_OPPORTUNITY_ID |
| `QUOTE_ID` | [`QUOTE`](11-teklif.md#quote) | matches QUOTE_ID |

## SALES_OPPORTUNITY_COMPETITOR

Competitors in an opportunity

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `SALES_OPPORTUNITY_ID + COMPETITOR_PARTY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SALES_OPPORTUNITY_ID` | varchar | 20 | Sales opportunity |
| `COMPETITOR_PARTY_ID` | varchar | 20 | Competitor |
| `STRENGTHS` | text |  | Strengths |
| `WEAKNESSES` | text |  | Weaknesses |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SALES_OPPORTUNITY_ID` | [`SALES_OPPORTUNITY`](#sales_opportunity) | matches SALES_OPPORTUNITY_ID |

## SALES_OPPORTUNITY_TRCK_CODE

Tracking codes of an opportunity

**Primary key:** `SALES_OPPORTUNITY_ID + TRACKING_CODE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SALES_OPPORTUNITY_ID` | varchar | 20 | Sales opportunity |
| `TRACKING_CODE_ID` | varchar | 20 | Tracking code |
| `RECEIVED_DATE` | timestamptz |  | Received date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SALES_OPPORTUNITY_ID` | [`SALES_OPPORTUNITY`](#sales_opportunity) | matches SALES_OPPORTUNITY_ID |

## SALES_FORECAST

Sales forecasts

**Primary key:** `SALES_FORECAST_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SALES_FORECAST_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_SALES_FORECAST_ID` | varchar | 20 | Parent sales forecast |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Organization (company whose books are kept) |
| `INTERNAL_PARTY_ID` | varchar | 20 | Internal party |
| `CUSTOM_TIME_PERIOD_ID` | varchar | 20 | Custom time period |
| `CURRENCY_UOM_ID` | varchar | 20 | Currency |
| `QUOTA_AMOUNT` | numeric | 18,2 | Quota amount |
| `FORECAST_AMOUNT` | numeric | 18,2 | Forecast amount |
| `BEST_CASE_AMOUNT` | numeric | 18,2 | Best case amount |
| `CLOSED_AMOUNT` | numeric | 18,2 | Closed amount |
| `PERCENT_OF_QUOTA_FORECAST` | numeric | 18,6 | Forecast as a percentage of the quota |
| `PERCENT_OF_QUOTA_CLOSED` | numeric | 18,6 | Closed amount as a percentage of the quota |
| `PIPELINE_AMOUNT` | numeric | 18,2 | Pipeline amount |
| `CREATED_BY_USER_LOGIN_ID` | varchar | 255 | Created by user |
| `MODIFIED_BY_USER_LOGIN_ID` | varchar | 255 | Changed by user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `INTERNAL_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `CUSTOM_TIME_PERIOD_ID` | [`CUSTOM_TIME_PERIOD`](23-ortak.md#custom_time_period) | matches CUSTOM_TIME_PERIOD_ID |
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `CREATED_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |
| `MODIFIED_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |

## SALES_FORECAST_DETAIL

Sales forecast details

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `SALES_FORECAST_ID + SALES_FORECAST_DETAIL_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SALES_FORECAST_ID` | varchar | 20 | Sales forecast |
| `AMOUNT` | numeric | 18,2 | Amount |
| `QUANTITY_UOM_ID` | varchar | 20 | Quantity unit |
| `QUANTITY` | numeric | 18,6 | Quantity |
| `PRODUCT_ID` | varchar | 20 | Product |
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Product category |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SALES_FORECAST_ID` | [`SALES_FORECAST`](#sales_forecast) | matches SALES_FORECAST_ID |
| `QUANTITY_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](05-kategori.md#product_category) | matches PRODUCT_CATEGORY_ID |

## SALES_FORECAST_HISTORY

Change history of sales forecasts

**Primary key:** `SALES_FORECAST_HISTORY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SALES_FORECAST_HISTORY_ID` | varchar | 20 | Record ID (primary key) |
| `SALES_FORECAST_ID` | varchar | 20 | Sales forecast |
| `PARENT_SALES_FORECAST_ID` | varchar | 20 | Parent sales forecast |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Organization (company whose books are kept) |
| `INTERNAL_PARTY_ID` | varchar | 20 | Internal party |
| `CUSTOM_TIME_PERIOD_ID` | varchar | 20 | Custom time period |
| `CURRENCY_UOM_ID` | varchar | 20 | Currency |
| `QUOTA_AMOUNT` | numeric | 18,2 | Quota amount |
| `FORECAST_AMOUNT` | numeric | 18,2 | Forecast amount |
| `BEST_CASE_AMOUNT` | numeric | 18,2 | Best case amount |
| `CLOSED_AMOUNT` | numeric | 18,2 | Closed amount |
| `PERCENT_OF_QUOTA_FORECAST` | numeric | 18,6 | Forecast as a percentage of the quota |
| `PERCENT_OF_QUOTA_CLOSED` | numeric | 18,6 | Closed amount as a percentage of the quota |
| `CHANGE_NOTE` | text |  | Change note |
| `MODIFIED_BY_USER_LOGIN_ID` | varchar | 255 | Changed by user |
| `MODIFIED_TIMESTAMP` | timestamptz |  | Date and time of the change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SALES_FORECAST_ID` | [`SALES_FORECAST`](#sales_forecast) | matches SALES_FORECAST_ID |
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `INTERNAL_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `CUSTOM_TIME_PERIOD_ID` | [`CUSTOM_TIME_PERIOD`](23-ortak.md#custom_time_period) | matches CUSTOM_TIME_PERIOD_ID |
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `MODIFIED_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |
