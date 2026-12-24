# Orders

[← Home](../README.md) · [Türkçe](../../moduller/10-siparis.md) · 55 tables

| Table | Description |
|---|---|
| [`ORDER_HEADER`](#order_header) | Order headers (sales and purchase) |
| [`ORDER_ITEM`](#order_item) | Order lines |
| [`ORDER_ADJUSTMENT`](#order_adjustment) | Taxes, shipping and discounts added to an order |
| [`ORDER_ADJUSTMENT_TYPE_ATTR`](#order_adjustment_type_attr) | Attributes of order adjustment types |
| [`ORDER_ADJUSTMENT_TYPE`](#order_adjustment_type) | Order adjustment types |
| [`ORDER_ADJUSTMENT_ATTRIBUTE`](#order_adjustment_attribute) | Attributes of order adjustment records |
| [`ORDER_ADJUSTMENT_BILLING`](#order_adjustment_billing) | Invoiced order adjustments |
| [`ORDER_ROLE`](#order_role) | Customers, suppliers and other parties of an order |
| [`ORDER_STATUS`](#order_status) | Status history of orders |
| [`ORDER_PAYMENT_PREFERENCE`](#order_payment_preference) | Payment preferences of an order |
| [`ORDER_ITEM_SHIP_GROUP`](#order_item_ship_group) | Ship groups of an order (address, carrier) |
| [`ORDER_ITEM_SHIP_GROUP_ASSOC`](#order_item_ship_group_assoc) | Lines and quantities of a ship group |
| [`ORDER_ITEM_SHIP_GRP_INV_RES`](#order_item_ship_grp_inv_res) | Stock reserved for an order |
| [`ORDER_ITEM_BILLING`](#order_item_billing) | Links between order lines and invoice lines |
| [`ORDER_SHIPMENT`](#order_shipment) | Links between order lines and shipment lines |
| [`ORDER_ITEM_ASSOC`](#order_item_assoc) | Linked order lines |
| [`ORDER_ITEM_CHANGE`](#order_item_change) | Changes of order lines |
| [`ORDER_ITEM_CONTACT_MECH`](#order_item_contact_mech) | Contact details of an order line |
| [`ORDER_ITEM_GROUP`](#order_item_group) | Order line groups |
| [`ORDER_ITEM_GROUP_ORDER`](#order_item_group_order) | Order lines in a group order |
| [`ORDER_ITEM_PRICE_INFO`](#order_item_price_info) | How the line price was calculated |
| [`ORDER_CONTACT_MECH`](#order_contact_mech) | Addresses and contact details of an order |
| [`ORDER_DELIVERY_SCHEDULE`](#order_delivery_schedule) | Delivery schedule given by the supplier |
| [`ORDER_HEADER_NOTE`](#order_header_note) | Order notes |
| [`ORDER_HEADER_WORK_EFFORT`](#order_header_work_effort) | Work efforts linked to an order |
| [`ORDER_NOTIFICATION`](#order_notification) | Notifications sent for an order |
| [`ORDER_PRODUCT_PROMO_CODE`](#order_product_promo_code) | Promotion codes entered in an order |
| [`ORDER_SUMMARY_ENTRY`](#order_summary_entry) | Daily sales summary |
| [`ORDER_DENYLIST`](#order_denylist) | Addresses and phones blocked from ordering |
| [`ORDER_DENYLIST_TYPE`](#order_denylist_type) | Denylist types |
| [`COMMUNICATION_EVENT_ORDER`](#communication_event_order) | Communications about an order |
| [`PRODUCT_ORDER_ITEM`](#product_order_item) | Links between engagement and order lines |
| [`WORK_ORDER_ITEM_FULFILLMENT`](#work_order_item_fulfillment) | Production and work fulfilling an order line |
| [`CART_ABANDONED_LINE`](#cart_abandoned_line) | Products in abandoned carts |
| [`SHOPPING_LIST`](#shopping_list) | Shopping lists |
| [`SHOPPING_LIST_TYPE`](#shopping_list_type) | Shopping list types |
| [`SHOPPING_LIST_ITEM`](#shopping_list_item) | Shopping list lines |
| [`SHOPPING_LIST_ITEM_SURVEY`](#shopping_list_item_survey) | Survey responses linked to list lines |
| [`SHOPPING_LIST_WORK_EFFORT`](#shopping_list_work_effort) | Work efforts linked to a shopping list |
| [`ALLOCATION_PLAN_HEADER`](#allocation_plan_header) | Stock allocation plans |
| [`ALLOCATION_PLAN_ITEM`](#allocation_plan_item) | Stock allocation plan lines |
| [`ALLOCATION_PLAN_TYPE`](#allocation_plan_type) | Allocation plan types |
| [`ORDER_ATTRIBUTE`](#order_attribute) | Attributes of orders |
| [`ORDER_CONTENT`](#order_content) | Files and content of an order |
| [`ORDER_CONTENT_TYPE`](#order_content_type) | Order content types |
| [`ORDER_ITEM_ASSOC_TYPE`](#order_item_assoc_type) | Order line association types |
| [`ORDER_ITEM_ATTRIBUTE`](#order_item_attribute) | Attributes of order lines |
| [`ORDER_ITEM_ROLE`](#order_item_role) | Parties of an order line and their roles |
| [`ORDER_ITEM_TYPE`](#order_item_type) | Order line types |
| [`ORDER_ITEM_TYPE_ATTR`](#order_item_type_attr) | Attributes of order line types |
| [`ORDER_TERM`](#order_term) | Order terms |
| [`ORDER_TERM_ATTRIBUTE`](#order_term_attribute) | Attributes of order terms |
| [`ORDER_TYPE`](#order_type) | Order types (sales, purchase) |
| [`ORDER_TYPE_ATTR`](#order_type_attr) | Attributes of order types |
| [`SHOPPING_LIST_ITEM_ATTRIBUTE`](#shopping_list_item_attribute) | Attributes of shopping list lines |

## ORDER_HEADER

Order headers (sales and purchase)

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `ORDER_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Record ID (primary key) |
| `ORDER_TYPE_ID` | varchar | 20 | Order type |
| `ORDER_NAME` | varchar | 100 | Order name |
| `EXTERNAL_ID` | varchar | 20 | ID in an external system |
| `SALES_CHANNEL_ENUM_ID` | varchar | 20 | Sales channel |
| `ORDER_DATE` | timestamptz |  | Order date |
| `PRIORITY` | char | 1 | Priority |
| `ENTRY_DATE` | timestamptz |  | Entry date |
| `PICK_SHEET_PRINTED_DATE` | timestamptz |  | Date the pick sheet was printed |
| `VISIT_ID` | varchar | 20 | Visit |
| `STATUS_ID` | varchar | 20 | Status code |
| `CREATED_BY` | varchar | 255 | Created by |
| `CURRENCY_UOM` | varchar | 20 | Currency |
| `SYNC_STATUS_ID` | varchar | 20 | Synchronization status |
| `BILLING_ACCOUNT_ID` | varchar | 20 | Billing account |
| `ORIGIN_FACILITY_ID` | varchar | 20 | Origin facility |
| `WEB_SITE_ID` | varchar | 20 | Website |
| `PRODUCT_STORE_ID` | varchar | 20 | Product store |
| `AGREEMENT_ID` | varchar | 20 | Agreement |
| `TERMINAL_ID` | varchar | 60 | POS terminal |
| `TRANSACTION_ID` | varchar | 60 | Transaction ID |
| `NEEDS_INVENTORY_ISSUANCE` | char | 1 | Stock issue needed? (`Y`, `N`) |
| `IS_RUSH_ORDER` | char | 1 | Rush order? (`Y`, `N`) |
| `INTERNAL_CODE` | varchar | 60 | Internal code |
| `REMAINING_SUB_TOTAL` | numeric | 18,2 | Remaining sub total |
| `GRAND_TOTAL` | numeric | 18,2 | Grand total |
| `IS_VIEWED` | char | 1 | Viewed? (`Y`, `N`) |
| `INVOICE_PER_SHIPMENT` | char | 1 | One invoice per shipment? (`Y`, `N`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_TYPE_ID` | [`ORDER_TYPE`](#order_type) | matches ORDER_TYPE_ID |
| `SALES_CHANNEL_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | matches ENUM_ID |
| `ORIGIN_FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | matches FACILITY_ID |
| `BILLING_ACCOUNT_ID` | [`BILLING_ACCOUNT`](15-odeme.md#billing_account) | matches BILLING_ACCOUNT_ID |
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](07-magaza.md#product_store) | matches PRODUCT_STORE_ID |
| `CREATED_BY` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `SYNC_STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `CURRENCY_UOM` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `WEB_SITE_ID` | [`WEB_SITE`](24-sistem.md#web_site) | matches WEB_SITE_ID |

## ORDER_ITEM

Order lines

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `ORDER_ID + ORDER_ITEM_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Order |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Order line number |
| `EXTERNAL_ID` | varchar | 20 | ID in an external system |
| `ORDER_ITEM_TYPE_ID` | varchar | 20 | Order item type |
| `ORDER_ITEM_GROUP_SEQ_ID` | varchar | 20 | Line group number |
| `FROM_INVENTORY_ITEM_ID` | varchar | 20 | Source stock record |
| `BUDGET_ID` | varchar | 20 | Budget |
| `BUDGET_ITEM_SEQ_ID` | varchar | 20 | Budget item number |
| `PRODUCT_ID` | varchar | 20 | Product |
| `SUPPLIER_PRODUCT_ID` | varchar | 60 | Product ID of the supplier |
| `PRODUCT_FEATURE_ID` | varchar | 20 | Product feature |
| `PROD_CATALOG_ID` | varchar | 20 | Product catalog |
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Product category |
| `IS_PROMO` | char | 1 | Promotion line? (`Y`, `N`) |
| `QUOTE_ID` | varchar | 20 | Quote |
| `QUOTE_ITEM_SEQ_ID` | varchar | 20 | Quotation line number |
| `SHOPPING_LIST_ID` | varchar | 20 | Shopping list |
| `SHOPPING_LIST_ITEM_SEQ_ID` | varchar | 20 | List line number |
| `SUBSCRIPTION_ID` | varchar | 20 | Subscription |
| `QUANTITY` | numeric | 18,6 | Quantity |
| `CANCEL_QUANTITY` | numeric | 18,6 | Cancelled quantity |
| `SELECTED_AMOUNT` | numeric | 18,6 | Selected amount (kg, metres) |
| `UNIT_PRICE` | numeric | 18,3 | Unit price |
| `UNIT_LIST_PRICE` | numeric | 18,3 | List price per unit |
| `UNIT_AVERAGE_COST` | numeric | 18,2 | Unit average cost |
| `UNIT_RECURRING_PRICE` | numeric | 18,2 | Unit recurring price |
| `DISCOUNT_RATE` | numeric | 18,6 | Discount rate |
| `IS_MODIFIED_PRICE` | char | 1 | Price changed manually? (`Y`, `N`) |
| `ITEM_DESCRIPTION` | varchar | 255 | Line description |
| `COMMENTS` | varchar | 255 | Comments |
| `CORRESPONDING_PO_ID` | varchar | 20 | Corresponding purchase order |
| `STATUS_ID` | varchar | 20 | Status code |
| `SYNC_STATUS_ID` | varchar | 20 | Synchronization status |
| `ESTIMATED_SHIP_DATE` | timestamptz |  | Estimated ship date |
| `ESTIMATED_DELIVERY_DATE` | timestamptz |  | Estimated delivery date |
| `AUTO_CANCEL_DATE` | timestamptz |  | Automatic cancellation date |
| `DONT_CANCEL_SET_DATE` | timestamptz |  | Date cancellation was blocked |
| `SHIP_BEFORE_DATE` | timestamptz |  | Ship before |
| `SHIP_AFTER_DATE` | timestamptz |  | Ship after |
| `RESERVE_AFTER_DATE` | timestamptz |  | Reserve after |
| `OVERRIDE_GL_ACCOUNT_ID` | varchar | 20 | Overriding ledger account |
| `SALES_OPPORTUNITY_ID` | varchar | 20 | Sales opportunity |
| `CHANGE_BY_USER_LOGIN_ID` | varchar | 255 | Changed by user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | matches ORDER_ID |
| `ORDER_ITEM_TYPE_ID` | [`ORDER_ITEM_TYPE`](#order_item_type) | matches ORDER_ITEM_TYPE_ID |
| `ORDER_ITEM_GROUP_SEQ_ID` | [`ORDER_ITEM_GROUP`](#order_item_group) | ORDER_ID, ORDER_ITEM_GROUP_SEQ_ID match together |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `FROM_INVENTORY_ITEM_ID` | [`INVENTORY_ITEM`](08-stok.md#inventory_item) | matches INVENTORY_ITEM_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `SYNC_STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `QUOTE_ITEM_SEQ_ID` | [`QUOTE_ITEM`](11-teklif.md#quote_item) | QUOTE_ID, QUOTE_ITEM_SEQ_ID match together |
| `SHOPPING_LIST_ITEM_SEQ_ID` | [`SHOPPING_LIST_ITEM`](#shopping_list_item) | SHOPPING_LIST_ID, SHOPPING_LIST_ITEM_SEQ_ID match together |
| `OVERRIDE_GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | matches GL_ACCOUNT_ID |
| `SALES_OPPORTUNITY_ID` | [`SALES_OPPORTUNITY`](21-pazarlama.md#sales_opportunity) | matches SALES_OPPORTUNITY_ID |
| `CHANGE_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |

## ORDER_ADJUSTMENT

Taxes, shipping and discounts added to an order

**Primary key:** `ORDER_ADJUSTMENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_ADJUSTMENT_ID` | varchar | 20 | Record ID (primary key) |
| `ORDER_ADJUSTMENT_TYPE_ID` | varchar | 20 | Order adjustment type |
| `ORDER_ID` | varchar | 20 | Order |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Order line number |
| `SHIP_GROUP_SEQ_ID` | varchar | 20 | Ship group number |
| `COMMENTS` | varchar | 255 | Comments |
| `DESCRIPTION` | varchar | 255 | Description |
| `AMOUNT` | numeric | 18,3 | Amount |
| `RECURRING_AMOUNT` | numeric | 18,3 | Recurring amount |
| `AMOUNT_ALREADY_INCLUDED` | numeric | 18,3 | Amount already included |
| `PRODUCT_PROMO_ID` | varchar | 20 | Product promo |
| `PRODUCT_PROMO_RULE_ID` | varchar | 20 | Promotion rule |
| `PRODUCT_PROMO_ACTION_SEQ_ID` | varchar | 20 | Promotion action number |
| `PRODUCT_FEATURE_ID` | varchar | 20 | Product feature |
| `CORRESPONDING_PRODUCT_ID` | varchar | 20 | Corresponding product |
| `TAX_AUTHORITY_RATE_SEQ_ID` | varchar | 20 | Tax rate number |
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
| `IS_MANUAL` | char | 1 | Added manually? (`Y`, `N`) |
| `CREATED_DATE` | timestamptz |  | Creation date |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Created by user |
| `LAST_MODIFIED_DATE` | timestamptz |  | Last modified date |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Last modified by user |
| `ORIGINAL_ADJUSTMENT_ID` | varchar | 20 | Original adjustment |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_ADJUSTMENT_TYPE_ID` | [`ORDER_ADJUSTMENT_TYPE`](#order_adjustment_type) | matches ORDER_ADJUSTMENT_TYPE_ID |
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | matches ORDER_ID |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID match together |
| `SHIP_GROUP_SEQ_ID` | [`ORDER_ITEM_SHIP_GROUP`](#order_item_ship_group) | ORDER_ID, SHIP_GROUP_SEQ_ID match together |
| `SHIP_GROUP_SEQ_ID` | [`ORDER_ITEM_SHIP_GROUP_ASSOC`](#order_item_ship_group_assoc) | ORDER_ID, ORDER_ITEM_SEQ_ID, SHIP_GROUP_SEQ_ID match together |
| `PRODUCT_PROMO_ID` | [`PRODUCT_PROMO`](06-fiyat.md#product_promo) | matches PRODUCT_PROMO_ID |
| `PRODUCT_PROMO_RULE_ID` | [`PRODUCT_PROMO_RULE`](06-fiyat.md#product_promo_rule) | PRODUCT_PROMO_ID, PRODUCT_PROMO_RULE_ID match together |
| `PRODUCT_PROMO_ACTION_SEQ_ID` | [`PRODUCT_PROMO_ACTION`](06-fiyat.md#product_promo_action) | PRODUCT_PROMO_ID, PRODUCT_PROMO_RULE_ID, PRODUCT_PROMO_ACTION_SEQ_ID match together |
| `PRIMARY_GEO_ID` | [`GEO`](23-ortak.md#geo) | matches GEO_ID |
| `SECONDARY_GEO_ID` | [`GEO`](23-ortak.md#geo) | matches GEO_ID |
| `TAX_AUTH_PARTY_ID` | [`TAX_AUTHORITY`](14-fatura.md#tax_authority) | TAX_AUTH_GEO_ID, TAX_AUTH_PARTY_ID match together |
| `OVERRIDE_GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | matches GL_ACCOUNT_ID |
| `TAX_AUTHORITY_RATE_SEQ_ID` | [`TAX_AUTHORITY_RATE_PRODUCT`](14-fatura.md#tax_authority_rate_product) | matches TAX_AUTHORITY_RATE_SEQ_ID |

## ORDER_ADJUSTMENT_TYPE_ATTR

Attributes of order adjustment types

**Primary key:** `ORDER_ADJUSTMENT_TYPE_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_ADJUSTMENT_TYPE_ID` | varchar | 20 | Order adjustment type |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_ADJUSTMENT_TYPE_ID` | [`ORDER_ADJUSTMENT_TYPE`](#order_adjustment_type) | matches ORDER_ADJUSTMENT_TYPE_ID |

## ORDER_ADJUSTMENT_TYPE

Order adjustment types

**Primary key:** `ORDER_ADJUSTMENT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_ADJUSTMENT_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## ORDER_ADJUSTMENT_ATTRIBUTE

Attributes of order adjustment records

**Primary key:** `ORDER_ADJUSTMENT_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_ADJUSTMENT_ID` | varchar | 20 | Order adjustment |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |
| `ATTR_DESCRIPTION` | varchar | 255 | Attribute description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_ADJUSTMENT_ID` | [`ORDER_ADJUSTMENT`](#order_adjustment) | matches ORDER_ADJUSTMENT_ID |

## ORDER_ADJUSTMENT_BILLING

Invoiced order adjustments

**Primary key:** `ORDER_ADJUSTMENT_ID + INVOICE_ID + INVOICE_ITEM_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_ADJUSTMENT_ID` | varchar | 20 | Order adjustment |
| `INVOICE_ID` | varchar | 20 | Invoice |
| `INVOICE_ITEM_SEQ_ID` | varchar | 20 | Invoice line number |
| `AMOUNT` | numeric | 18,2 | Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_ADJUSTMENT_ID` | [`ORDER_ADJUSTMENT`](#order_adjustment) | matches ORDER_ADJUSTMENT_ID |
| `INVOICE_ID` | [`INVOICE`](14-fatura.md#invoice) | matches INVOICE_ID |
| `INVOICE_ITEM_SEQ_ID` | [`INVOICE_ITEM`](14-fatura.md#invoice_item) | INVOICE_ID, INVOICE_ITEM_SEQ_ID match together |

## ORDER_ROLE

Customers, suppliers and other parties of an order

**Primary key:** `ORDER_ID + PARTY_ID + ROLE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Order |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | matches ORDER_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |

## ORDER_STATUS

Status history of orders

**Primary key:** `ORDER_STATUS_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_STATUS_ID` | varchar | 20 | Record ID (primary key) |
| `STATUS_ID` | varchar | 20 | Status code |
| `ORDER_ID` | varchar | 20 | Order |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Order line number |
| `ORDER_PAYMENT_PREFERENCE_ID` | varchar | 20 | Order payment preference |
| `STATUS_DATETIME` | timestamptz |  | Status date and time |
| `STATUS_USER_LOGIN` | varchar | 255 | User who changed the status |
| `CHANGE_REASON` | varchar | 255 | Change reason |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | matches ORDER_ID |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID match together |
| `ORDER_PAYMENT_PREFERENCE_ID` | [`ORDER_PAYMENT_PREFERENCE`](#order_payment_preference) | matches ORDER_PAYMENT_PREFERENCE_ID |
| `STATUS_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |

## ORDER_PAYMENT_PREFERENCE

Payment preferences of an order

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `ORDER_PAYMENT_PREFERENCE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_PAYMENT_PREFERENCE_ID` | varchar | 20 | Record ID (primary key) |
| `ORDER_ID` | varchar | 20 | Order |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Order line number |
| `SHIP_GROUP_SEQ_ID` | varchar | 20 | Ship group number |
| `PRODUCT_PRICE_PURPOSE_ID` | varchar | 20 | Product price purpose |
| `PAYMENT_METHOD_TYPE_ID` | varchar | 20 | Payment method type |
| `PAYMENT_METHOD_ID` | varchar | 20 | Payment method |
| `FIN_ACCOUNT_ID` | varchar | 20 | Financial account |
| `SECURITY_CODE` | varchar | 255 | Security code |
| `MAX_AMOUNT` | numeric | 18,2 | Maximum amount |
| `PROCESS_ATTEMPT` | numeric | 20,0 | Processing attempt |
| `BILLING_POSTAL_CODE` | varchar | 60 | Billing postal code |
| `MANUAL_AUTH_CODE` | varchar | 60 | Manual authorization code |
| `MANUAL_REF_NUM` | varchar | 60 | Manual reference number |
| `STATUS_ID` | varchar | 20 | Status code |
| `CREATED_DATE` | timestamptz |  | Creation date |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Created by user |
| `LAST_MODIFIED_DATE` | timestamptz |  | Last modified date |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Last modified by user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | matches ORDER_ID |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID match together |
| `SHIP_GROUP_SEQ_ID` | [`ORDER_ITEM_SHIP_GROUP`](#order_item_ship_group) | ORDER_ID, SHIP_GROUP_SEQ_ID match together |
| `PRODUCT_PRICE_PURPOSE_ID` | [`PRODUCT_PRICE_PURPOSE`](06-fiyat.md#product_price_purpose) | matches PRODUCT_PRICE_PURPOSE_ID |
| `PAYMENT_METHOD_TYPE_ID` | [`PAYMENT_METHOD_TYPE`](15-odeme.md#payment_method_type) | matches PAYMENT_METHOD_TYPE_ID |
| `PAYMENT_METHOD_ID` | [`PAYMENT_METHOD`](15-odeme.md#payment_method) | matches PAYMENT_METHOD_ID |
| `FIN_ACCOUNT_ID` | [`FIN_ACCOUNT`](15-odeme.md#fin_account) | matches FIN_ACCOUNT_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |
| `PAYMENT_METHOD_ID` | [`CREDIT_CARD`](15-odeme.md#credit_card) | matches PAYMENT_METHOD_ID |
| `PAYMENT_METHOD_ID` | [`EFT_ACCOUNT`](15-odeme.md#eft_account) | matches PAYMENT_METHOD_ID |
| `PAYMENT_METHOD_ID` | [`GIFT_CARD`](15-odeme.md#gift_card) | matches PAYMENT_METHOD_ID |

## ORDER_ITEM_SHIP_GROUP

Ship groups of an order (address, carrier)

**Primary key:** `ORDER_ID + SHIP_GROUP_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Order |
| `SHIP_GROUP_SEQ_ID` | varchar | 20 | Ship group number |
| `SHIPMENT_METHOD_TYPE_ID` | varchar | 20 | Shipment method type |
| `SUPPLIER_PARTY_ID` | varchar | 20 | Supplier |
| `SUPPLIER_AGREEMENT_ID` | varchar | 20 | Supplier agreement |
| `VENDOR_PARTY_ID` | varchar | 20 | Vendor |
| `CARRIER_PARTY_ID` | varchar | 20 | Carrier |
| `CARRIER_ROLE_TYPE_ID` | varchar | 20 | Role of the carrier |
| `FACILITY_ID` | varchar | 20 | Facility |
| `CONTACT_MECH_ID` | varchar | 20 | Contact detail |
| `TELECOM_CONTACT_MECH_ID` | varchar | 20 | Phone |
| `TRACKING_NUMBER` | varchar | 60 | Tracking number |
| `SHIPPING_INSTRUCTIONS` | varchar | 255 | Shipping instructions |
| `MAY_SPLIT` | char | 1 | May be split? (`Y`, `N`) |
| `GIFT_MESSAGE` | varchar | 255 | Gift message |
| `IS_GIFT` | char | 1 | Gift? (`Y`, `N`) |
| `SHIP_AFTER_DATE` | timestamptz |  | Ship after |
| `SHIP_BY_DATE` | timestamptz |  | Ship by date |
| `ESTIMATED_SHIP_DATE` | timestamptz |  | Estimated ship date |
| `ESTIMATED_DELIVERY_DATE` | timestamptz |  | Estimated delivery date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | matches ORDER_ID |
| `SUPPLIER_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `SUPPLIER_AGREEMENT_ID` | [`AGREEMENT`](03-sozlesme.md#agreement) | matches AGREEMENT_ID |
| `VENDOR_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `CARRIER_ROLE_TYPE_ID` | [`CARRIER_SHIPMENT_METHOD`](13-sevkiyat.md#carrier_shipment_method) | SHIPMENT_METHOD_TYPE_ID, CARRIER_PARTY_ID, CARRIER_ROLE_TYPE_ID match together |
| `CARRIER_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `CARRIER_ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | CARRIER_PARTY_ID, CARRIER_ROLE_TYPE_ID match together |
| `FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | matches FACILITY_ID |
| `SHIPMENT_METHOD_TYPE_ID` | [`SHIPMENT_METHOD_TYPE`](13-sevkiyat.md#shipment_method_type) | matches SHIPMENT_METHOD_TYPE_ID |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | matches CONTACT_MECH_ID |
| `CONTACT_MECH_ID` | [`POSTAL_ADDRESS`](02-iletisim.md#postal_address) | matches CONTACT_MECH_ID |
| `TELECOM_CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | matches CONTACT_MECH_ID |
| `TELECOM_CONTACT_MECH_ID` | [`TELECOM_NUMBER`](02-iletisim.md#telecom_number) | matches CONTACT_MECH_ID |

## ORDER_ITEM_SHIP_GROUP_ASSOC

Lines and quantities of a ship group

**Primary key:** `ORDER_ID + ORDER_ITEM_SEQ_ID + SHIP_GROUP_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Order |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Order line number |
| `SHIP_GROUP_SEQ_ID` | varchar | 20 | Ship group number |
| `QUANTITY` | numeric | 18,6 | Quantity |
| `CANCEL_QUANTITY` | numeric | 18,6 | Cancelled quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | matches ORDER_ID |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID match together |
| `SHIP_GROUP_SEQ_ID` | [`ORDER_ITEM_SHIP_GROUP`](#order_item_ship_group) | ORDER_ID, SHIP_GROUP_SEQ_ID match together |

## ORDER_ITEM_SHIP_GRP_INV_RES

Stock reserved for an order

**Primary key:** `ORDER_ID + SHIP_GROUP_SEQ_ID + ORDER_ITEM_SEQ_ID + INVENTORY_ITEM_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Order |
| `SHIP_GROUP_SEQ_ID` | varchar | 20 | Ship group number |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Order line number |
| `INVENTORY_ITEM_ID` | varchar | 20 | Inventory item |
| `RESERVE_ORDER_ENUM_ID` | varchar | 20 | Stock reservation order |
| `QUANTITY` | numeric | 18,6 | Quantity |
| `QUANTITY_NOT_AVAILABLE` | numeric | 18,6 | Quantity not available |
| `RESERVED_DATETIME` | timestamptz |  | Date and time reserved |
| `CREATED_DATETIME` | timestamptz |  | Date and time created |
| `PROMISED_DATETIME` | timestamptz |  | Promised date |
| `CURRENT_PROMISED_DATE` | timestamptz |  | Current promised date |
| `PRIORITY` | char | 1 | Priority |
| `SEQUENCE_ID` | numeric | 20,0 | Sequence number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | matches ORDER_ID |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID match together |
| `SHIP_GROUP_SEQ_ID` | [`ORDER_ITEM_SHIP_GROUP`](#order_item_ship_group) | ORDER_ID, SHIP_GROUP_SEQ_ID match together |
| `SHIP_GROUP_SEQ_ID` | [`ORDER_ITEM_SHIP_GROUP_ASSOC`](#order_item_ship_group_assoc) | ORDER_ID, ORDER_ITEM_SEQ_ID, SHIP_GROUP_SEQ_ID match together |
| `INVENTORY_ITEM_ID` | [`INVENTORY_ITEM`](08-stok.md#inventory_item) | matches INVENTORY_ITEM_ID |

## ORDER_ITEM_BILLING

Links between order lines and invoice lines

**Primary key:** `ORDER_ID + ORDER_ITEM_SEQ_ID + INVOICE_ID + INVOICE_ITEM_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Order |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Order line number |
| `INVOICE_ID` | varchar | 20 | Invoice |
| `INVOICE_ITEM_SEQ_ID` | varchar | 20 | Invoice line number |
| `ITEM_ISSUANCE_ID` | varchar | 20 | Item issuance |
| `SHIPMENT_RECEIPT_ID` | varchar | 20 | Receipt number |
| `QUANTITY` | numeric | 18,6 | Quantity |
| `AMOUNT` | numeric | 18,2 | Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | matches ORDER_ID |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID match together |
| `INVOICE_ID` | [`INVOICE`](14-fatura.md#invoice) | matches INVOICE_ID |
| `INVOICE_ITEM_SEQ_ID` | [`INVOICE_ITEM`](14-fatura.md#invoice_item) | INVOICE_ID, INVOICE_ITEM_SEQ_ID match together |
| `SHIPMENT_RECEIPT_ID` | [`SHIPMENT_RECEIPT`](13-sevkiyat.md#shipment_receipt) | matches RECEIPT_ID |
| `ITEM_ISSUANCE_ID` | [`ITEM_ISSUANCE`](13-sevkiyat.md#item_issuance) | matches ITEM_ISSUANCE_ID |

## ORDER_SHIPMENT

Links between order lines and shipment lines

**Primary key:** `ORDER_ID + ORDER_ITEM_SEQ_ID + SHIP_GROUP_SEQ_ID + SHIPMENT_ID + SHIPMENT_ITEM_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Order |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Order line number |
| `SHIP_GROUP_SEQ_ID` | varchar | 20 | Ship group number |
| `SHIPMENT_ID` | varchar | 20 | Shipment |
| `SHIPMENT_ITEM_SEQ_ID` | varchar | 20 | Shipment line number |
| `QUANTITY` | numeric | 18,6 | Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | matches ORDER_ID |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID match together |
| `SHIPMENT_ID` | [`SHIPMENT`](13-sevkiyat.md#shipment) | matches SHIPMENT_ID |
| `SHIPMENT_ITEM_SEQ_ID` | [`SHIPMENT_ITEM`](13-sevkiyat.md#shipment_item) | SHIPMENT_ID, SHIPMENT_ITEM_SEQ_ID match together |
| `SHIP_GROUP_SEQ_ID` | [`ORDER_ITEM_SHIP_GROUP_ASSOC`](#order_item_ship_group_assoc) | ORDER_ID, ORDER_ITEM_SEQ_ID, SHIP_GROUP_SEQ_ID match together |

## ORDER_ITEM_ASSOC

Linked order lines

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `ORDER_ID + ORDER_ITEM_SEQ_ID + SHIP_GROUP_SEQ_ID + TO_ORDER_ID + TO_ORDER_ITEM_SEQ_ID + TO_SHIP_GROUP_SEQ_ID + ORDER_ITEM_ASSOC_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Order |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Order line number |
| `SHIP_GROUP_SEQ_ID` | varchar | 20 | Ship group number |
| `TO_ORDER_ID` | varchar | 20 | Linked order |
| `TO_ORDER_ITEM_SEQ_ID` | varchar | 20 | Linked order line |
| `ORDER_ITEM_ASSOC_TYPE_ID` | varchar | 20 | Order item assoc type |
| `QUANTITY` | numeric | 18,6 | Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_ITEM_ASSOC_TYPE_ID` | [`ORDER_ITEM_ASSOC_TYPE`](#order_item_assoc_type) | matches ORDER_ITEM_ASSOC_TYPE_ID |
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | matches ORDER_ID |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID match together |
| `SHIP_GROUP_SEQ_ID` | [`ORDER_ITEM_SHIP_GROUP_ASSOC`](#order_item_ship_group_assoc) | ORDER_ID, ORDER_ITEM_SEQ_ID, SHIP_GROUP_SEQ_ID match together |
| `SHIP_GROUP_SEQ_ID` | [`ORDER_ITEM_SHIP_GROUP`](#order_item_ship_group) | ORDER_ID, SHIP_GROUP_SEQ_ID match together |
| `TO_ORDER_ID` | [`ORDER_HEADER`](#order_header) | matches ORDER_ID |
| `TO_ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | TO_ORDER_ID, TO_ORDER_ITEM_SEQ_ID match together |

## ORDER_ITEM_CHANGE

Changes of order lines

**Primary key:** `ORDER_ITEM_CHANGE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_ITEM_CHANGE_ID` | varchar | 20 | Record ID (primary key) |
| `ORDER_ID` | varchar | 20 | Order |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Order line number |
| `CHANGE_TYPE_ENUM_ID` | varchar | 20 | Type of change |
| `CHANGE_DATETIME` | timestamptz |  | Date and time of the change |
| `CHANGE_USER_LOGIN` | varchar | 255 | Changed by user |
| `QUANTITY` | numeric | 18,6 | Quantity |
| `CANCEL_QUANTITY` | numeric | 18,6 | Cancelled quantity |
| `UNIT_PRICE` | numeric | 18,2 | Unit price |
| `ITEM_DESCRIPTION` | varchar | 255 | Line description |
| `REASON_ENUM_ID` | varchar | 20 | Reason |
| `CHANGE_COMMENTS` | varchar | 255 | Change comments |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | matches ORDER_ID |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID match together |
| `CHANGE_TYPE_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | matches ENUM_ID |
| `REASON_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | matches ENUM_ID |
| `CHANGE_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |

## ORDER_ITEM_CONTACT_MECH

Contact details of an order line

**Primary key:** `ORDER_ID + ORDER_ITEM_SEQ_ID + CONTACT_MECH_PURPOSE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Order |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Order line number |
| `CONTACT_MECH_PURPOSE_TYPE_ID` | varchar | 20 | Contact detail purpose type |
| `CONTACT_MECH_ID` | varchar | 20 | Contact detail |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | matches ORDER_ID |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID match together |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | matches CONTACT_MECH_ID |
| `CONTACT_MECH_PURPOSE_TYPE_ID` | [`CONTACT_MECH_PURPOSE_TYPE`](02-iletisim.md#contact_mech_purpose_type) | matches CONTACT_MECH_PURPOSE_TYPE_ID |

## ORDER_ITEM_GROUP

Order line groups

**Primary key:** `ORDER_ID + ORDER_ITEM_GROUP_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Order |
| `ORDER_ITEM_GROUP_SEQ_ID` | varchar | 20 | Line group number |
| `PARENT_GROUP_SEQ_ID` | varchar | 20 | Parent group number |
| `GROUP_NAME` | varchar | 100 | Group name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | matches ORDER_ID |

## ORDER_ITEM_GROUP_ORDER

Order lines in a group order

**Primary key:** `ORDER_ID + ORDER_ITEM_SEQ_ID + GROUP_ORDER_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Order |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Order line number |
| `GROUP_ORDER_ID` | varchar | 20 | Group order ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID match together |
| `GROUP_ORDER_ID` | [`PRODUCT_GROUP_ORDER`](04-urun.md#product_group_order) | matches GROUP_ORDER_ID |

## ORDER_ITEM_PRICE_INFO

How the line price was calculated

**Primary key:** `ORDER_ITEM_PRICE_INFO_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_ITEM_PRICE_INFO_ID` | varchar | 20 | Record ID (primary key) |
| `ORDER_ID` | varchar | 20 | Order |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Order line number |
| `PRODUCT_PRICE_RULE_ID` | varchar | 20 | Product price rule |
| `PRODUCT_PRICE_ACTION_SEQ_ID` | varchar | 20 | Price action number |
| `MODIFY_AMOUNT` | numeric | 18,3 | Modify amount |
| `DESCRIPTION` | varchar | 255 | Description |
| `RATE_CODE` | varchar | 60 | Rate code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | matches ORDER_ID |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID match together |
| `PRODUCT_PRICE_RULE_ID` | [`PRODUCT_PRICE_RULE`](06-fiyat.md#product_price_rule) | matches PRODUCT_PRICE_RULE_ID |
| `PRODUCT_PRICE_ACTION_SEQ_ID` | [`PRODUCT_PRICE_ACTION`](06-fiyat.md#product_price_action) | PRODUCT_PRICE_RULE_ID, PRODUCT_PRICE_ACTION_SEQ_ID match together |

## ORDER_CONTACT_MECH

Addresses and contact details of an order

**Primary key:** `ORDER_ID + CONTACT_MECH_PURPOSE_TYPE_ID + CONTACT_MECH_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Order |
| `CONTACT_MECH_PURPOSE_TYPE_ID` | varchar | 20 | Contact detail purpose type |
| `CONTACT_MECH_ID` | varchar | 20 | Contact detail |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | matches ORDER_ID |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | matches CONTACT_MECH_ID |
| `CONTACT_MECH_PURPOSE_TYPE_ID` | [`CONTACT_MECH_PURPOSE_TYPE`](02-iletisim.md#contact_mech_purpose_type) | matches CONTACT_MECH_PURPOSE_TYPE_ID |

## ORDER_DELIVERY_SCHEDULE

Delivery schedule given by the supplier

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `ORDER_ID + ORDER_ITEM_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Order |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Order line number |
| `ESTIMATED_READY_DATE` | timestamptz |  | Estimated ready date |
| `TOTAL_WEIGHT` | numeric | 18,6 | Total weight |
| `TOTAL_WEIGHT_UOM_ID` | varchar | 20 | Unit of the total weight |
| `STATUS_ID` | varchar | 20 | Status code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | matches ORDER_ID |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID match together |
| `TOTAL_WEIGHT_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |

## ORDER_HEADER_NOTE

Order notes

**Primary key:** `ORDER_ID + NOTE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Order |
| `NOTE_ID` | varchar | 20 | Note data |
| `INTERNAL_NOTE` | char | 1 | Internal note |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | matches ORDER_ID |
| `NOTE_ID` | [`NOTE_DATA`](23-ortak.md#note_data) | matches NOTE_ID |

## ORDER_HEADER_WORK_EFFORT

Work efforts linked to an order

**Primary key:** `ORDER_ID + WORK_EFFORT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Order |
| `WORK_EFFORT_ID` | varchar | 20 | Work effort |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | matches ORDER_ID |
| `WORK_EFFORT_ID` | [`WORK_EFFORT`](19-is.md#work_effort) | matches WORK_EFFORT_ID |

## ORDER_NOTIFICATION

Notifications sent for an order

**Primary key:** `ORDER_NOTIFICATION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_NOTIFICATION_ID` | varchar | 20 | Record ID (primary key) |
| `ORDER_ID` | varchar | 20 | Order |
| `EMAIL_TYPE` | varchar | 20 | E-mail type |
| `COMMENTS` | varchar | 255 | Comments |
| `NOTIFICATION_DATE` | timestamptz |  | Notification date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | matches ORDER_ID |
| `EMAIL_TYPE` | [`ENUMERATION`](23-ortak.md#enumeration) | matches ENUM_ID |

## ORDER_PRODUCT_PROMO_CODE

Promotion codes entered in an order

**Primary key:** `ORDER_ID + PRODUCT_PROMO_CODE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Order |
| `PRODUCT_PROMO_CODE_ID` | varchar | 20 | Product promo code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | matches ORDER_ID |
| `PRODUCT_PROMO_CODE_ID` | [`PRODUCT_PROMO_CODE`](06-fiyat.md#product_promo_code) | matches PRODUCT_PROMO_CODE_ID |

## ORDER_SUMMARY_ENTRY

Daily sales summary

**Primary key:** `ENTRY_DATE + PRODUCT_ID + FACILITY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ENTRY_DATE` | date |  | Entry date |
| `PRODUCT_ID` | varchar | 20 | Product |
| `FACILITY_ID` | varchar | 20 | Facility |
| `TOTAL_QUANTITY` | numeric | 18,6 | Total quantity |
| `GROSS_SALES` | numeric | 18,2 | Gross sales |
| `PRODUCT_COST` | numeric | 18,2 | Product cost |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | matches FACILITY_ID |

## ORDER_DENYLIST

Addresses and phones blocked from ordering

**Primary key:** `DENYLIST_STRING + ORDER_DENYLIST_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DENYLIST_STRING` | varchar | 255 | Blocked value (address, phone, e-mail) |
| `ORDER_DENYLIST_TYPE_ID` | varchar | 20 | Order denylist type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_DENYLIST_TYPE_ID` | [`ORDER_DENYLIST_TYPE`](#order_denylist_type) | matches ORDER_DENYLIST_TYPE_ID |

## ORDER_DENYLIST_TYPE

Denylist types

**Primary key:** `ORDER_DENYLIST_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_DENYLIST_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## COMMUNICATION_EVENT_ORDER

Communications about an order

**Primary key:** `ORDER_ID + COMMUNICATION_EVENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Order |
| `COMMUNICATION_EVENT_ID` | varchar | 20 | Communication event |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | matches ORDER_ID |
| `COMMUNICATION_EVENT_ID` | [`COMMUNICATION_EVENT`](02-iletisim.md#communication_event) | matches COMMUNICATION_EVENT_ID |

## PRODUCT_ORDER_ITEM

Links between engagement and order lines

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `ORDER_ID + ORDER_ITEM_SEQ_ID + ENGAGEMENT_ID + ENGAGEMENT_ITEM_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Order |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Order line number |
| `PRODUCT_ID` | varchar | 20 | Product |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | matches ORDER_ID |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID match together |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |

## WORK_ORDER_ITEM_FULFILLMENT

Production and work fulfilling an order line

**Primary key:** `WORK_EFFORT_ID + ORDER_ID + ORDER_ITEM_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WORK_EFFORT_ID` | varchar | 20 | Work effort |
| `ORDER_ID` | varchar | 20 | Order |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Order line number |
| `SHIP_GROUP_SEQ_ID` | varchar | 20 | Ship group number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | matches ORDER_ID |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID match together |
| `WORK_EFFORT_ID` | [`WORK_EFFORT`](19-is.md#work_effort) | matches WORK_EFFORT_ID |
| `SHIP_GROUP_SEQ_ID` | [`ORDER_ITEM_SHIP_GROUP_ASSOC`](#order_item_ship_group_assoc) | ORDER_ID, ORDER_ITEM_SEQ_ID, SHIP_GROUP_SEQ_ID match together |

## CART_ABANDONED_LINE

Products in abandoned carts

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `VISIT_ID + CART_ABANDONED_LINE_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `VISIT_ID` | varchar | 20 | Visit |
| `CART_ABANDONED_LINE_SEQ_ID` | varchar | 20 | Cart line number |
| `PRODUCT_ID` | varchar | 20 | Product |
| `PROD_CATALOG_ID` | varchar | 20 | Product catalog |
| `QUANTITY` | numeric | 18,6 | Quantity |
| `RESERV_START` | timestamptz |  | Reservation start |
| `RESERV_LENGTH` | numeric | 18,6 | Reservation length |
| `RESERV_PERSONS` | numeric | 18,6 | Number of persons in the reservation |
| `UNIT_PRICE` | numeric | 18,2 | Unit price |
| `RESERV2ND_P_P_PERC` | numeric | 18,6 | Price percentage for the second person |
| `RESERV_NTH_P_P_PERC` | numeric | 18,6 | Price percentage for further persons |
| `CONFIG_ID` | varchar | 20 | Configuration ID |
| `TOTAL_WITH_ADJUSTMENTS` | numeric | 18,2 | Total with adjustments |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `PROD_CATALOG_ID` | [`PROD_CATALOG`](05-kategori.md#prod_catalog) | matches PROD_CATALOG_ID |

## SHOPPING_LIST

Shopping lists

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `SHOPPING_LIST_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SHOPPING_LIST_ID` | varchar | 20 | Record ID (primary key) |
| `SHOPPING_LIST_TYPE_ID` | varchar | 20 | Shopping list type |
| `PARENT_SHOPPING_LIST_ID` | varchar | 20 | Parent list |
| `PRODUCT_STORE_ID` | varchar | 20 | Product store |
| `VISITOR_ID` | varchar | 20 | Visitor |
| `PARTY_ID` | varchar | 20 | Party |
| `LIST_NAME` | varchar | 100 | List name |
| `DESCRIPTION` | varchar | 255 | Description |
| `IS_PUBLIC` | char | 1 | Public? (`Y`, `N`) |
| `IS_ACTIVE` | char | 1 | Active? (`Y`, `N`) |
| `CURRENCY_UOM` | varchar | 20 | Currency |
| `SHIPMENT_METHOD_TYPE_ID` | varchar | 20 | Shipment method type |
| `CARRIER_PARTY_ID` | varchar | 20 | Carrier |
| `CARRIER_ROLE_TYPE_ID` | varchar | 20 | Role of the carrier |
| `CONTACT_MECH_ID` | varchar | 20 | Contact detail |
| `PAYMENT_METHOD_ID` | varchar | 20 | Payment method |
| `RECURRENCE_INFO_ID` | varchar | 20 | Recurrence info |
| `LAST_ORDERED_DATE` | timestamptz |  | Last order date |
| `PRODUCT_PROMO_CODE_ID` | varchar | 20 | Product promo code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SHOPPING_LIST_TYPE_ID` | [`SHOPPING_LIST_TYPE`](#shopping_list_type) | matches SHOPPING_LIST_TYPE_ID |
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](07-magaza.md#product_store) | matches PRODUCT_STORE_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `CARRIER_ROLE_TYPE_ID` | [`CARRIER_SHIPMENT_METHOD`](13-sevkiyat.md#carrier_shipment_method) | SHIPMENT_METHOD_TYPE_ID, CARRIER_PARTY_ID, CARRIER_ROLE_TYPE_ID match together |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | matches CONTACT_MECH_ID |
| `CONTACT_MECH_ID` | [`POSTAL_ADDRESS`](02-iletisim.md#postal_address) | matches CONTACT_MECH_ID |
| `PAYMENT_METHOD_ID` | [`PAYMENT_METHOD`](15-odeme.md#payment_method) | matches PAYMENT_METHOD_ID |
| `RECURRENCE_INFO_ID` | [`RECURRENCE_INFO`](24-sistem.md#recurrence_info) | matches RECURRENCE_INFO_ID |
| `PRODUCT_PROMO_CODE_ID` | [`PRODUCT_PROMO_CODE`](06-fiyat.md#product_promo_code) | matches PRODUCT_PROMO_CODE_ID |

## SHOPPING_LIST_TYPE

Shopping list types

**Primary key:** `SHOPPING_LIST_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SHOPPING_LIST_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## SHOPPING_LIST_ITEM

Shopping list lines

**Primary key:** `SHOPPING_LIST_ID + SHOPPING_LIST_ITEM_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SHOPPING_LIST_ID` | varchar | 20 | Shopping list |
| `SHOPPING_LIST_ITEM_SEQ_ID` | varchar | 20 | List line number |
| `PRODUCT_ID` | varchar | 20 | Product |
| `QUANTITY` | numeric | 18,6 | Quantity |
| `MODIFIED_PRICE` | numeric | 18,3 | Modified price |
| `RESERV_START` | timestamptz |  | Reservation start |
| `RESERV_LENGTH` | numeric | 18,6 | Reservation length |
| `RESERV_PERSONS` | numeric | 18,6 | Number of persons in the reservation |
| `QUANTITY_PURCHASED` | numeric | 18,6 | Quantity purchased |
| `CONFIG_ID` | varchar | 20 | Configuration ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SHOPPING_LIST_ID` | [`SHOPPING_LIST`](#shopping_list) | matches SHOPPING_LIST_ID |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |

## SHOPPING_LIST_ITEM_SURVEY

Survey responses linked to list lines

**Primary key:** `SHOPPING_LIST_ID + SHOPPING_LIST_ITEM_SEQ_ID + SURVEY_RESPONSE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SHOPPING_LIST_ID` | varchar | 20 | Shopping list |
| `SHOPPING_LIST_ITEM_SEQ_ID` | varchar | 20 | List line number |
| `SURVEY_RESPONSE_ID` | varchar | 20 | Survey response |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SHOPPING_LIST_ID` | [`SHOPPING_LIST`](#shopping_list) | matches SHOPPING_LIST_ID |
| `SHOPPING_LIST_ITEM_SEQ_ID` | [`SHOPPING_LIST_ITEM`](#shopping_list_item) | SHOPPING_LIST_ID, SHOPPING_LIST_ITEM_SEQ_ID match together |
| `SURVEY_RESPONSE_ID` | [`SURVEY_RESPONSE`](22-icerik.md#survey_response) | matches SURVEY_RESPONSE_ID |

## SHOPPING_LIST_WORK_EFFORT

Work efforts linked to a shopping list

**Primary key:** `SHOPPING_LIST_ID + WORK_EFFORT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SHOPPING_LIST_ID` | varchar | 20 | Shopping list |
| `WORK_EFFORT_ID` | varchar | 20 | Work effort |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SHOPPING_LIST_ID` | [`SHOPPING_LIST`](#shopping_list) | matches SHOPPING_LIST_ID |
| `WORK_EFFORT_ID` | [`WORK_EFFORT`](19-is.md#work_effort) | matches WORK_EFFORT_ID |

## ALLOCATION_PLAN_HEADER

Stock allocation plans

**Primary key:** `PLAN_ID + PRODUCT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PLAN_ID` | varchar | 20 | Plan number |
| `PRODUCT_ID` | varchar | 20 | Product |
| `PLAN_TYPE_ID` | varchar | 20 | Type code |
| `PLAN_NAME` | varchar | 100 | Plan name |
| `STATUS_ID` | varchar | 20 | Status code |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Created by user |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Last modified by user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PLAN_TYPE_ID` | [`ALLOCATION_PLAN_TYPE`](#allocation_plan_type) | matches PLAN_TYPE_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |
| `LAST_MODIFIED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |

## ALLOCATION_PLAN_ITEM

Stock allocation plan lines

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PLAN_ID + PLAN_ITEM_SEQ_ID + PRODUCT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PLAN_ID` | varchar | 20 | Plan number |
| `PLAN_ITEM_SEQ_ID` | varchar | 20 | Plan line number |
| `PRODUCT_ID` | varchar | 20 | Product |
| `STATUS_ID` | varchar | 20 | Status code |
| `ORDER_ID` | varchar | 20 | Order |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Order line number |
| `ALLOCATED_QUANTITY` | numeric | 18,6 | Allocated quantity |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Created by user |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Last modified by user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_ID` | [`ALLOCATION_PLAN_HEADER`](#allocation_plan_header) | PLAN_ID, PRODUCT_ID match together |
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | matches ORDER_ID |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID match together |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |
| `LAST_MODIFIED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |

## ALLOCATION_PLAN_TYPE

Allocation plan types

**Primary key:** `PLAN_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PLAN_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |

## ORDER_ATTRIBUTE

Attributes of orders

**Primary key:** `ORDER_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Order |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |
| `ATTR_DESCRIPTION` | varchar | 255 | Attribute description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | matches ORDER_ID |

## ORDER_CONTENT

Files and content of an order

**Primary key:** `CONTENT_ID + ORDER_ID + ORDER_ITEM_SEQ_ID + ORDER_CONTENT_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTENT_ID` | varchar | 20 | Content |
| `ORDER_ID` | varchar | 20 | Order |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Order line number |
| `ORDER_CONTENT_TYPE_ID` | varchar | 20 | Type code |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | matches ORDER_ID |
| `CONTENT_ID` | [`CONTENT`](22-icerik.md#content) | matches CONTENT_ID |
| `ORDER_CONTENT_TYPE_ID` | [`ORDER_CONTENT_TYPE`](#order_content_type) | matches ORDER_CONTENT_TYPE_ID |

## ORDER_CONTENT_TYPE

Order content types

**Primary key:** `ORDER_CONTENT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_CONTENT_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## ORDER_ITEM_ASSOC_TYPE

Order line association types

**Primary key:** `ORDER_ITEM_ASSOC_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_ITEM_ASSOC_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## ORDER_ITEM_ATTRIBUTE

Attributes of order lines

**Primary key:** `ORDER_ID + ORDER_ITEM_SEQ_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Order |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Order line number |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |
| `ATTR_DESCRIPTION` | varchar | 255 | Attribute description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID match together |

## ORDER_ITEM_ROLE

Parties of an order line and their roles

**Primary key:** `ORDER_ID + ORDER_ITEM_SEQ_ID + PARTY_ID + ROLE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Order |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Order line number |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | matches ORDER_ID |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID match together |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |

## ORDER_ITEM_TYPE

Order line types

**Primary key:** `ORDER_ITEM_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_ITEM_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## ORDER_ITEM_TYPE_ATTR

Attributes of order line types

**Primary key:** `ORDER_ITEM_TYPE_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_ITEM_TYPE_ID` | varchar | 20 | Order item type |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_ITEM_TYPE_ID` | [`ORDER_ITEM_TYPE`](#order_item_type) | matches ORDER_ITEM_TYPE_ID |

## ORDER_TERM

Order terms

**Primary key:** `TERM_TYPE_ID + ORDER_ID + ORDER_ITEM_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TERM_TYPE_ID` | varchar | 20 | Term type |
| `ORDER_ID` | varchar | 20 | Order |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Order line number |
| `TERM_VALUE` | numeric | 18,2 | Value of the term |
| `TERM_DAYS` | numeric | 20,0 | Number of days of the term |
| `TEXT_VALUE` | varchar | 255 | Text value |
| `DESCRIPTION` | varchar | 255 | Description |
| `UOM_ID` | varchar | 20 | Unit of measure |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `ORDER_ID` | [`ORDER_HEADER`](#order_header) | matches ORDER_ID |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID match together |
| `TERM_TYPE_ID` | [`TERM_TYPE`](03-sozlesme.md#term_type) | matches TERM_TYPE_ID |

## ORDER_TERM_ATTRIBUTE

Attributes of order terms

**Primary key:** `TERM_TYPE_ID + ORDER_ID + ORDER_ITEM_SEQ_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TERM_TYPE_ID` | varchar | 20 | Term type |
| `ORDER_ID` | varchar | 20 | Order |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Order line number |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |
| `ATTR_DESCRIPTION` | varchar | 255 | Attribute description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_ITEM_SEQ_ID` | [`ORDER_TERM`](#order_term) | TERM_TYPE_ID, ORDER_ID, ORDER_ITEM_SEQ_ID match together |

## ORDER_TYPE

Order types (sales, purchase)

**Primary key:** `ORDER_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## ORDER_TYPE_ATTR

Attributes of order types

**Primary key:** `ORDER_TYPE_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_TYPE_ID` | varchar | 20 | Order type |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_TYPE_ID` | [`ORDER_TYPE`](#order_type) | matches ORDER_TYPE_ID |

## SHOPPING_LIST_ITEM_ATTRIBUTE

Attributes of shopping list lines

**Primary key:** `SHOPPING_LIST_ID + SHOPPING_LIST_ITEM_SEQ_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SHOPPING_LIST_ID` | varchar | 20 | Shopping list |
| `SHOPPING_LIST_ITEM_SEQ_ID` | varchar | 20 | List line number |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SHOPPING_LIST_ITEM_SEQ_ID` | [`SHOPPING_LIST_ITEM`](#shopping_list_item) | SHOPPING_LIST_ID, SHOPPING_LIST_ITEM_SEQ_ID match together |
