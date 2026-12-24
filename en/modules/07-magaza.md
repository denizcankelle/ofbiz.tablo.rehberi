# Stores and Subscriptions

[← Home](../README.md) · [Türkçe](../../moduller/07-magaza.md) · 28 tables

| Table | Description |
|---|---|
| [`PRODUCT_STORE`](#product_store) | Stores (sales channels) and their settings |
| [`PRODUCT_STORE_ROLE`](#product_store_role) | Parties of product store records and their roles |
| [`PRODUCT_STORE_CATALOG`](#product_store_catalog) | Catalogs in a store |
| [`PRODUCT_STORE_EMAIL_SETTING`](#product_store_email_setting) | Settings of e-mails sent by a store |
| [`PRODUCT_STORE_FIN_ACT_SETTING`](#product_store_fin_act_setting) | Gift certificate and store credit settings |
| [`PRODUCT_STORE_FACILITY`](#product_store_facility) | Facilities used by a store |
| [`PRODUCT_STORE_GROUP`](#product_store_group) | Store groups |
| [`PRODUCT_STORE_GROUP_TYPE`](#product_store_group_type) | Product store group types |
| [`PRODUCT_STORE_GROUP_ROLE`](#product_store_group_role) | Parties of product store group records and their roles |
| [`PRODUCT_STORE_GROUP_MEMBER`](#product_store_group_member) | Stores in a group |
| [`PRODUCT_STORE_GROUP_ROLLUP`](#product_store_group_rollup) | Parent groups of store groups |
| [`PRODUCT_STORE_KEYWORD_OVRD`](#product_store_keyword_ovrd) | Redirects for search keywords |
| [`PRODUCT_STORE_PAYMENT_SETTING`](#product_store_payment_setting) | Payment settings of a store |
| [`PRODUCT_STORE_PROMO_APPL`](#product_store_promo_appl) | Promotions valid in a store |
| [`PRODUCT_STORE_SHIPMENT_METH`](#product_store_shipment_meth) | Shipment methods of a store |
| [`PRODUCT_STORE_SURVEY_APPL`](#product_store_survey_appl) | Surveys used in a store |
| [`PRODUCT_STORE_VENDOR_PAYMENT`](#product_store_vendor_payment) | Payment methods of a marketplace vendor |
| [`PRODUCT_STORE_VENDOR_SHIPMENT`](#product_store_vendor_shipment) | Shipment methods of a marketplace vendor |
| [`PRODUCT_STORE_TELECOM_SETTING`](#product_store_telecom_setting) | SMS and messaging settings of a store |
| [`SUBSCRIPTION`](#subscription) | Subscriptions |
| [`SUBSCRIPTION_TYPE_ATTR`](#subscription_type_attr) | Attributes of subscription types |
| [`SUBSCRIPTION_TYPE`](#subscription_type) | Subscription types |
| [`SUBSCRIPTION_ATTRIBUTE`](#subscription_attribute) | Attributes of subscription records |
| [`SUBSCRIPTION_ACTIVITY`](#subscription_activity) | Activities sent under a subscription |
| [`SUBSCRIPTION_FULFILLMENT_PIECE`](#subscription_fulfillment_piece) | Fulfilled pieces of a subscription |
| [`SUBSCRIPTION_RESOURCE`](#subscription_resource) | Resources that can be subscribed to |
| [`SUBSCRIPTION_COMM_EVENT`](#subscription_comm_event) | Communications about a subscription |
| [`PRODUCT_SUBSCRIPTION_RESOURCE`](#product_subscription_resource) | Subscriptions granted with a product |

## PRODUCT_STORE

Stores (sales channels) and their settings

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PRODUCT_STORE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_STORE_ID` | varchar | 20 | Record ID (primary key) |
| `STORE_NAME` | varchar | 100 | Store name |
| `COMPANY_NAME` | varchar | 100 | Company name |
| `TITLE` | varchar | 100 | Title |
| `SUBTITLE` | varchar | 255 | Subtitle |
| `PAY_TO_PARTY_ID` | varchar | 20 | Company receiving the payment |
| `DAYS_TO_CANCEL_NON_PAY` | numeric | 20,0 | Days before cancelling unpaid orders |
| `IS_DEMO_STORE` | char | 1 | Demo store? (`Y`, `N`) |
| `IS_IMMEDIATELY_FULFILLED` | char | 1 | Fulfilled immediately? (`Y`, `N`) |
| `INVENTORY_FACILITY_ID` | varchar | 20 | Facility the stock comes from |
| `ONE_INVENTORY_FACILITY` | char | 1 | Stock from one facility only? (`Y`, `N`) |
| `CHECK_INVENTORY` | char | 1 | Stock checked? (`Y`, `N`) |
| `RESERVE_INVENTORY` | char | 1 | Stock reserved? (`Y`, `N`) |
| `RESERVE_ORDER_ENUM_ID` | varchar | 20 | Stock reservation order |
| `REQUIRE_INVENTORY` | char | 1 | Stock required? (`Y`, `N`) |
| `REQUIREMENT_METHOD_ENUM_ID` | varchar | 20 | Requirement method |
| `ORDER_NUMBER_PREFIX` | varchar | 60 | Order number prefix |
| `DEFAULT_LOCALE_STRING` | varchar | 10 | Default locale |
| `DEFAULT_CURRENCY_UOM_ID` | varchar | 20 | Default currency |
| `DEFAULT_TIME_ZONE_STRING` | varchar | 60 | Default time zone |
| `DEFAULT_SALES_CHANNEL_ENUM_ID` | varchar | 20 | Default sales channel |
| `VISUAL_THEME_ID` | varchar | 20 | Visual theme |
| `SHOW_PRICES_WITH_VAT_TAX` | char | 1 | Prices shown with VAT? (`Y`, `N`) |
| `STORE_CREDIT_VALID_DAYS` | numeric | 20,0 | Validity of store credit in days |
| `AUTO_APPROVE_INVOICE` | char | 1 | Invoices approved automatically? (`Y`, `N`) |
| `AUTO_APPROVE_ORDER` | char | 1 | Orders approved automatically? (`Y`, `N`) |
| `ORDER_DECIMAL_QUANTITY` | char | 1 | Decimal quantities allowed? (`Y`, `N`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | matches FACILITY_ID |
| `RESERVE_ORDER_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | matches ENUM_ID |
| `REQUIREMENT_METHOD_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | matches ENUM_ID |
| `PAY_TO_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `DEFAULT_CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `DEFAULT_SALES_CHANNEL_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | matches ENUM_ID |

## PRODUCT_STORE_ROLE

Parties of product store records and their roles

**Primary key:** `PARTY_ID + ROLE_TYPE_ID + PRODUCT_STORE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `PRODUCT_STORE_ID` | varchar | 20 | Product store |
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
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](#product_store) | matches PRODUCT_STORE_ID |

## PRODUCT_STORE_CATALOG

Catalogs in a store

**Primary key:** `PRODUCT_STORE_ID + PROD_CATALOG_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_STORE_ID` | varchar | 20 | Product store |
| `PROD_CATALOG_ID` | varchar | 20 | Product catalog |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](#product_store) | matches PRODUCT_STORE_ID |
| `PROD_CATALOG_ID` | [`PROD_CATALOG`](05-kategori.md#prod_catalog) | matches PROD_CATALOG_ID |

## PRODUCT_STORE_EMAIL_SETTING

Settings of e-mails sent by a store

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PRODUCT_STORE_ID + EMAIL_TYPE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_STORE_ID` | varchar | 20 | Product store |
| `EMAIL_TYPE` | varchar | 20 | E-mail type |
| `FROM_ADDRESS` | varchar | 320 | From address |
| `CC_ADDRESS` | varchar | 320 | CC address |
| `BCC_ADDRESS` | varchar | 320 | BCC address |
| `SUBJECT` | varchar | 255 | Subject |
| `CONTENT_TYPE` | varchar | 255 | Content type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](#product_store) | matches PRODUCT_STORE_ID |
| `EMAIL_TYPE` | [`ENUMERATION`](23-ortak.md#enumeration) | matches ENUM_ID |

## PRODUCT_STORE_FIN_ACT_SETTING

Gift certificate and store credit settings

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PRODUCT_STORE_ID + FIN_ACCOUNT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_STORE_ID` | varchar | 20 | Product store |
| `FIN_ACCOUNT_TYPE_ID` | varchar | 20 | Financial account type |
| `MIN_BALANCE` | numeric | 18,2 | Min balance |
| `REPLENISH_METHOD_ENUM_ID` | varchar | 20 | Replenishment method |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](#product_store) | matches PRODUCT_STORE_ID |
| `FIN_ACCOUNT_TYPE_ID` | [`FIN_ACCOUNT_TYPE`](15-odeme.md#fin_account_type) | matches FIN_ACCOUNT_TYPE_ID |
| `REPLENISH_METHOD_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | matches ENUM_ID |

## PRODUCT_STORE_FACILITY

Facilities used by a store

**Primary key:** `PRODUCT_STORE_ID + FACILITY_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_STORE_ID` | varchar | 20 | Product store |
| `FACILITY_ID` | varchar | 20 | Facility |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](#product_store) | matches PRODUCT_STORE_ID |
| `FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | matches FACILITY_ID |

## PRODUCT_STORE_GROUP

Store groups

**Primary key:** `PRODUCT_STORE_GROUP_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_STORE_GROUP_ID` | varchar | 20 | Record ID (primary key) |
| `PRODUCT_STORE_GROUP_TYPE_ID` | varchar | 20 | Product store group type |
| `PRIMARY_PARENT_GROUP_ID` | varchar | 20 | Primary parent group |
| `PRODUCT_STORE_GROUP_NAME` | varchar | 100 | Product store group name |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_STORE_GROUP_TYPE_ID` | [`PRODUCT_STORE_GROUP_TYPE`](#product_store_group_type) | matches PRODUCT_STORE_GROUP_TYPE_ID |

## PRODUCT_STORE_GROUP_TYPE

Product store group types

**Primary key:** `PRODUCT_STORE_GROUP_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_STORE_GROUP_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## PRODUCT_STORE_GROUP_ROLE

Parties of product store group records and their roles

**Primary key:** `PRODUCT_STORE_GROUP_ID + PARTY_ID + ROLE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_STORE_GROUP_ID` | varchar | 20 | Product store group |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_STORE_GROUP_ID` | [`PRODUCT_STORE_GROUP`](#product_store_group) | matches PRODUCT_STORE_GROUP_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |

## PRODUCT_STORE_GROUP_MEMBER

Stores in a group

**Primary key:** `PRODUCT_STORE_ID + PRODUCT_STORE_GROUP_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_STORE_ID` | varchar | 20 | Product store |
| `PRODUCT_STORE_GROUP_ID` | varchar | 20 | Product store group |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](#product_store) | matches PRODUCT_STORE_ID |
| `PRODUCT_STORE_GROUP_ID` | [`PRODUCT_STORE_GROUP`](#product_store_group) | matches PRODUCT_STORE_GROUP_ID |

## PRODUCT_STORE_GROUP_ROLLUP

Parent groups of store groups

**Primary key:** `PRODUCT_STORE_GROUP_ID + PARENT_GROUP_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_STORE_GROUP_ID` | varchar | 20 | Product store group |
| `PARENT_GROUP_ID` | varchar | 20 | Parent group |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_STORE_GROUP_ID` | [`PRODUCT_STORE_GROUP`](#product_store_group) | matches PRODUCT_STORE_GROUP_ID |
| `PARENT_GROUP_ID` | [`PRODUCT_STORE_GROUP`](#product_store_group) | matches PRODUCT_STORE_GROUP_ID |

## PRODUCT_STORE_KEYWORD_OVRD

Redirects for search keywords

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PRODUCT_STORE_ID + KEYWORD + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_STORE_ID` | varchar | 20 | Product store |
| `KEYWORD` | varchar | 60 | Keyword |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](#product_store) | matches PRODUCT_STORE_ID |

## PRODUCT_STORE_PAYMENT_SETTING

Payment settings of a store

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PRODUCT_STORE_ID + PAYMENT_METHOD_TYPE_ID + PAYMENT_SERVICE_TYPE_ENUM_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_STORE_ID` | varchar | 20 | Product store |
| `PAYMENT_METHOD_TYPE_ID` | varchar | 20 | Payment method type |
| `PAYMENT_GATEWAY_CONFIG_ID` | varchar | 20 | Payment gateway config |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](#product_store) | matches PRODUCT_STORE_ID |
| `PAYMENT_METHOD_TYPE_ID` | [`PAYMENT_METHOD_TYPE`](15-odeme.md#payment_method_type) | matches PAYMENT_METHOD_TYPE_ID |
| `PAYMENT_GATEWAY_CONFIG_ID` | [`PAYMENT_GATEWAY_CONFIG`](15-odeme.md#payment_gateway_config) | matches PAYMENT_GATEWAY_CONFIG_ID |

## PRODUCT_STORE_PROMO_APPL

Promotions valid in a store

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PRODUCT_STORE_ID + PRODUCT_PROMO_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_STORE_ID` | varchar | 20 | Product store |
| `PRODUCT_PROMO_ID` | varchar | 20 | Product promo |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](#product_store) | matches PRODUCT_STORE_ID |
| `PRODUCT_PROMO_ID` | [`PRODUCT_PROMO`](06-fiyat.md#product_promo) | matches PRODUCT_PROMO_ID |

## PRODUCT_STORE_SHIPMENT_METH

Shipment methods of a store

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PRODUCT_STORE_SHIP_METH_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_STORE_SHIP_METH_ID` | varchar | 20 | Record ID (primary key) |
| `PRODUCT_STORE_ID` | varchar | 20 | Product store |
| `SHIPMENT_METHOD_TYPE_ID` | varchar | 20 | Shipment method type |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `MIN_WEIGHT` | numeric | 18,6 | Min weight |
| `MAX_WEIGHT` | numeric | 18,6 | Max weight |
| `MIN_SIZE` | numeric | 18,6 | Min size |
| `MAX_SIZE` | numeric | 18,6 | Max size |
| `MIN_TOTAL` | numeric | 18,2 | Min total |
| `MAX_TOTAL` | numeric | 18,2 | Max total |
| `SERVICE_NAME` | varchar | 255 | Service name |
| `SHIPMENT_GATEWAY_CONFIG_ID` | varchar | 20 | Shipment gateway config |
| `SEQUENCE_NUMBER` | numeric | 20,0 | Sequence number |
| `ALLOWANCE_PERCENT` | numeric | 18,6 | Allowance percent |
| `MINIMUM_PRICE` | numeric | 18,2 | Minimum price |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SHIPMENT_METHOD_TYPE_ID` | [`SHIPMENT_METHOD_TYPE`](13-sevkiyat.md#shipment_method_type) | matches SHIPMENT_METHOD_TYPE_ID |
| `SHIPMENT_GATEWAY_CONFIG_ID` | [`SHIPMENT_GATEWAY_CONFIG`](13-sevkiyat.md#shipment_gateway_config) | matches SHIPMENT_GATEWAY_CONFIG_ID |

## PRODUCT_STORE_SURVEY_APPL

Surveys used in a store

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PRODUCT_STORE_SURVEY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_STORE_SURVEY_ID` | varchar | 20 | Record ID (primary key) |
| `PRODUCT_STORE_ID` | varchar | 20 | Product store |
| `SURVEY_APPL_TYPE_ID` | varchar | 20 | Survey appl type |
| `GROUP_NAME` | varchar | 100 | Group name |
| `SURVEY_ID` | varchar | 20 | Survey |
| `PRODUCT_ID` | varchar | 20 | Product |
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Product category |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](#product_store) | matches PRODUCT_STORE_ID |
| `SURVEY_ID` | [`SURVEY`](22-icerik.md#survey) | matches SURVEY_ID |
| `SURVEY_APPL_TYPE_ID` | [`SURVEY_APPL_TYPE`](22-icerik.md#survey_appl_type) | matches SURVEY_APPL_TYPE_ID |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](05-kategori.md#product_category) | matches PRODUCT_CATEGORY_ID |

## PRODUCT_STORE_VENDOR_PAYMENT

Payment methods of a marketplace vendor

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PRODUCT_STORE_ID + VENDOR_PARTY_ID + PAYMENT_METHOD_TYPE_ID + CREDIT_CARD_ENUM_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_STORE_ID` | varchar | 20 | Product store |
| `VENDOR_PARTY_ID` | varchar | 20 | Vendor |
| `PAYMENT_METHOD_TYPE_ID` | varchar | 20 | Payment method type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](#product_store) | matches PRODUCT_STORE_ID |
| `VENDOR_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `PAYMENT_METHOD_TYPE_ID` | [`PAYMENT_METHOD_TYPE`](15-odeme.md#payment_method_type) | matches PAYMENT_METHOD_TYPE_ID |

## PRODUCT_STORE_VENDOR_SHIPMENT

Shipment methods of a marketplace vendor

**Primary key:** `PRODUCT_STORE_ID + VENDOR_PARTY_ID + SHIPMENT_METHOD_TYPE_ID + CARRIER_PARTY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_STORE_ID` | varchar | 20 | Product store |
| `VENDOR_PARTY_ID` | varchar | 20 | Vendor |
| `SHIPMENT_METHOD_TYPE_ID` | varchar | 20 | Shipment method type |
| `CARRIER_PARTY_ID` | varchar | 20 | Carrier |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](#product_store) | matches PRODUCT_STORE_ID |
| `VENDOR_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `SHIPMENT_METHOD_TYPE_ID` | [`SHIPMENT_METHOD_TYPE`](13-sevkiyat.md#shipment_method_type) | matches SHIPMENT_METHOD_TYPE_ID |
| `CARRIER_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |

## PRODUCT_STORE_TELECOM_SETTING

SMS and messaging settings of a store

**Primary key:** `PRODUCT_STORE_ID + TELECOM_METHOD_TYPE_ID + TELECOM_MSG_TYPE_ENUM_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_STORE_ID` | varchar | 20 | Product store |
| `TELECOM_METHOD_TYPE_ID` | varchar | 20 | Messaging method |
| `TELECOM_MSG_TYPE_ENUM_ID` | varchar | 20 | Message type |
| `TELECOM_CUSTOM_METHOD_ID` | varchar | 20 | Sending method |
| `TELECOM_GATEWAY_CONFIG_ID` | varchar | 20 | Messaging gateway settings |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](#product_store) | matches PRODUCT_STORE_ID |
| `TELECOM_METHOD_TYPE_ID` | [`TELECOM_METHOD_TYPE`](23-ortak.md#telecom_method_type) | matches TELECOM_METHOD_TYPE_ID |
| `TELECOM_MSG_TYPE_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | matches ENUM_ID |
| `TELECOM_GATEWAY_CONFIG_ID` | [`TELECOM_GATEWAY_CONFIG`](23-ortak.md#telecom_gateway_config) | matches TELECOM_GATEWAY_CONFIG_ID |
| `TELECOM_CUSTOM_METHOD_ID` | [`CUSTOM_METHOD`](23-ortak.md#custom_method) | matches CUSTOM_METHOD_ID |

## SUBSCRIPTION

Subscriptions

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `SUBSCRIPTION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SUBSCRIPTION_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |
| `SUBSCRIPTION_RESOURCE_ID` | varchar | 20 | Subscription resource |
| `COMMUNICATION_EVENT_ID` | varchar | 20 | Communication event |
| `CONTACT_MECH_ID` | varchar | 20 | Contact detail |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `PARTY_NEED_ID` | varchar | 20 | Need number |
| `NEED_TYPE_ID` | varchar | 20 | Need type |
| `ORDER_ID` | varchar | 20 | Order |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Order line number |
| `PRODUCT_ID` | varchar | 20 | Product |
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Product category |
| `INVENTORY_ITEM_ID` | varchar | 20 | Inventory item |
| `SUBSCRIPTION_TYPE_ID` | varchar | 20 | Subscription type |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `PURCHASE_FROM_DATE` | timestamptz |  | First purchase date |
| `PURCHASE_THRU_DATE` | timestamptz |  | Last purchase date |
| `MAX_LIFE_TIME` | numeric | 20,0 | Max life time |
| `MAX_LIFE_TIME_UOM_ID` | varchar | 20 | Max life time unit |
| `AVAILABLE_TIME` | numeric | 20,0 | Available time |
| `AVAILABLE_TIME_UOM_ID` | varchar | 20 | Available time unit |
| `USE_COUNT_LIMIT` | numeric | 20,0 | Use count limit |
| `USE_TIME` | numeric | 20,0 | Use time |
| `USE_TIME_UOM_ID` | varchar | 20 | Unit of the use time |
| `AUTOMATIC_EXTEND` | char | 1 | Renewed automatically? (`Y`, `N`) |
| `GRACE_PERIOD_ON_EXPIRY` | numeric | 20,0 | Grace period on expiry |
| `GRACE_PERIOD_ON_EXPIRY_UOM_ID` | varchar | 20 | Grace period on expiry unit |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SUBSCRIPTION_RESOURCE_ID` | [`SUBSCRIPTION_RESOURCE`](#subscription_resource) | matches SUBSCRIPTION_RESOURCE_ID |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | matches CONTACT_MECH_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `USE_TIME_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `AVAILABLE_TIME_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `MAX_LIFE_TIME_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |
| `ROLE_TYPE_ID` | [`PARTY_NEED`](01-kisi.md#party_need) | PARTY_NEED_ID, PARTY_ID, ROLE_TYPE_ID match together |
| `NEED_TYPE_ID` | [`NEED_TYPE`](01-kisi.md#need_type) | matches NEED_TYPE_ID |
| `ORDER_ID` | [`ORDER_HEADER`](10-siparis.md#order_header) | matches ORDER_ID |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](10-siparis.md#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID match together |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](05-kategori.md#product_category) | matches PRODUCT_CATEGORY_ID |
| `INVENTORY_ITEM_ID` | [`INVENTORY_ITEM`](08-stok.md#inventory_item) | matches INVENTORY_ITEM_ID |
| `SUBSCRIPTION_TYPE_ID` | [`SUBSCRIPTION_TYPE`](#subscription_type) | matches SUBSCRIPTION_TYPE_ID |
| `GRACE_PERIOD_ON_EXPIRY_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |

## SUBSCRIPTION_TYPE_ATTR

Attributes of subscription types

**Primary key:** `SUBSCRIPTION_TYPE_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SUBSCRIPTION_TYPE_ID` | varchar | 20 | Subscription type |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SUBSCRIPTION_TYPE_ID` | [`SUBSCRIPTION_TYPE`](#subscription_type) | matches SUBSCRIPTION_TYPE_ID |

## SUBSCRIPTION_TYPE

Subscription types

**Primary key:** `SUBSCRIPTION_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SUBSCRIPTION_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## SUBSCRIPTION_ATTRIBUTE

Attributes of subscription records

**Primary key:** `SUBSCRIPTION_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SUBSCRIPTION_ID` | varchar | 20 | Subscription |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |
| `ATTR_DESCRIPTION` | varchar | 255 | Attribute description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SUBSCRIPTION_ID` | [`SUBSCRIPTION`](#subscription) | matches SUBSCRIPTION_ID |

## SUBSCRIPTION_ACTIVITY

Activities sent under a subscription

**Primary key:** `SUBSCRIPTION_ACTIVITY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SUBSCRIPTION_ACTIVITY_ID` | varchar | 20 | Record ID (primary key) |
| `COMMENTS` | varchar | 255 | Comments |
| `DATE_SENT` | timestamptz |  | Date sent |

## SUBSCRIPTION_FULFILLMENT_PIECE

Fulfilled pieces of a subscription

**Primary key:** `SUBSCRIPTION_ACTIVITY_ID + SUBSCRIPTION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SUBSCRIPTION_ACTIVITY_ID` | varchar | 20 | Subscription activity |
| `SUBSCRIPTION_ID` | varchar | 20 | Subscription |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SUBSCRIPTION_ID` | [`SUBSCRIPTION`](#subscription) | matches SUBSCRIPTION_ID |
| `SUBSCRIPTION_ACTIVITY_ID` | [`SUBSCRIPTION_ACTIVITY`](#subscription_activity) | matches SUBSCRIPTION_ACTIVITY_ID |

## SUBSCRIPTION_RESOURCE

Resources that can be subscribed to

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `SUBSCRIPTION_RESOURCE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SUBSCRIPTION_RESOURCE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |
| `CONTENT_ID` | varchar | 20 | Content |
| `WEB_SITE_ID` | varchar | 20 | Website |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONTENT_ID` | [`CONTENT`](22-icerik.md#content) | matches CONTENT_ID |
| `WEB_SITE_ID` | [`WEB_SITE`](24-sistem.md#web_site) | matches WEB_SITE_ID |

## SUBSCRIPTION_COMM_EVENT

Communications about a subscription

**Primary key:** `SUBSCRIPTION_ID + COMMUNICATION_EVENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SUBSCRIPTION_ID` | varchar | 20 | Subscription |
| `COMMUNICATION_EVENT_ID` | varchar | 20 | Communication event |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `COMMUNICATION_EVENT_ID` | [`COMMUNICATION_EVENT`](02-iletisim.md#communication_event) | matches COMMUNICATION_EVENT_ID |
| `SUBSCRIPTION_ID` | [`SUBSCRIPTION`](#subscription) | matches SUBSCRIPTION_ID |

## PRODUCT_SUBSCRIPTION_RESOURCE

Subscriptions granted with a product

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PRODUCT_ID + SUBSCRIPTION_RESOURCE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Product |
| `SUBSCRIPTION_RESOURCE_ID` | varchar | 20 | Subscription resource |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `PURCHASE_FROM_DATE` | timestamptz |  | First purchase date |
| `PURCHASE_THRU_DATE` | timestamptz |  | Last purchase date |
| `MAX_LIFE_TIME` | numeric | 20,0 | Max life time |
| `MAX_LIFE_TIME_UOM_ID` | varchar | 20 | Max life time unit |
| `AVAILABLE_TIME` | numeric | 20,0 | Available time |
| `AVAILABLE_TIME_UOM_ID` | varchar | 20 | Available time unit |
| `USE_COUNT_LIMIT` | numeric | 20,0 | Use count limit |
| `USE_TIME` | numeric | 20,0 | Use time |
| `USE_TIME_UOM_ID` | varchar | 20 | Unit of the use time |
| `USE_ROLE_TYPE_ID` | varchar | 20 | Role of the user |
| `AUTOMATIC_EXTEND` | char | 1 | Renewed automatically? (`Y`, `N`) |
| `GRACE_PERIOD_ON_EXPIRY` | numeric | 20,0 | Grace period on expiry |
| `GRACE_PERIOD_ON_EXPIRY_UOM_ID` | varchar | 20 | Grace period on expiry unit |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `SUBSCRIPTION_RESOURCE_ID` | [`SUBSCRIPTION_RESOURCE`](#subscription_resource) | matches SUBSCRIPTION_RESOURCE_ID |
| `USE_ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `USE_TIME_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `AVAILABLE_TIME_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `MAX_LIFE_TIME_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `GRACE_PERIOD_ON_EXPIRY_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
