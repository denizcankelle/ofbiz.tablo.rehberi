# Returns

[← Home](../README.md) · [Türkçe](../../moduller/12-iade.md) · 15 tables

| Table | Description |
|---|---|
| [`RETURN_HEADER`](#return_header) | Return headers |
| [`RETURN_HEADER_TYPE`](#return_header_type) | Return types |
| [`RETURN_ITEM`](#return_item) | Return lines |
| [`RETURN_ADJUSTMENT`](#return_adjustment) | Taxes, shipping and discounts of a return |
| [`RETURN_ADJUSTMENT_TYPE`](#return_adjustment_type) | Return adjustment types |
| [`RETURN_ITEM_RESPONSE`](#return_item_response) | Refunds and replacements for returns |
| [`RETURN_ITEM_TYPE_MAP`](#return_item_type_map) | Mapping of item types to return types |
| [`RETURN_REASON`](#return_reason) | Return reasons |
| [`RETURN_ITEM_BILLING`](#return_item_billing) | Links between return lines and invoice lines |
| [`RETURN_ITEM_SHIPMENT`](#return_item_shipment) | Links between return lines and shipment lines |
| [`RETURN_CONTACT_MECH`](#return_contact_mech) | Contact details of a return |
| [`COMMUNICATION_EVENT_RETURN`](#communication_event_return) | Communications about a return |
| [`RETURN_ITEM_TYPE`](#return_item_type) | Return line types |
| [`RETURN_STATUS`](#return_status) | Status history of returns |
| [`RETURN_TYPE`](#return_type) | Return types (refund, replacement, credit) |

## RETURN_HEADER

Return headers

**Primary key:** `RETURN_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RETURN_ID` | varchar | 20 | Record ID (primary key) |
| `RETURN_HEADER_TYPE_ID` | varchar | 20 | Return type |
| `STATUS_ID` | varchar | 20 | Status code |
| `CREATED_BY` | varchar | 255 | Created by |
| `FROM_PARTY_ID` | varchar | 20 | From party |
| `TO_PARTY_ID` | varchar | 20 | To party |
| `PAYMENT_METHOD_ID` | varchar | 20 | Payment method |
| `FIN_ACCOUNT_ID` | varchar | 20 | Financial account |
| `BILLING_ACCOUNT_ID` | varchar | 20 | Billing account |
| `ENTRY_DATE` | timestamptz |  | Entry date |
| `ORIGIN_CONTACT_MECH_ID` | varchar | 20 | Origin address |
| `DESTINATION_FACILITY_ID` | varchar | 20 | Destination facility |
| `NEEDS_INVENTORY_RECEIVE` | char | 1 | Stock receipt needed? (`Y`, `N`) |
| `CURRENCY_UOM_ID` | varchar | 20 | Currency |
| `SUPPLIER_RMA_ID` | varchar | 20 | RMA number of the supplier |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `RETURN_HEADER_TYPE_ID` | [`RETURN_HEADER_TYPE`](#return_header_type) | matches RETURN_HEADER_TYPE_ID |
| `FROM_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `TO_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `BILLING_ACCOUNT_ID` | [`BILLING_ACCOUNT`](15-odeme.md#billing_account) | matches BILLING_ACCOUNT_ID |
| `FIN_ACCOUNT_ID` | [`FIN_ACCOUNT`](15-odeme.md#fin_account) | matches FIN_ACCOUNT_ID |
| `PAYMENT_METHOD_ID` | [`PAYMENT_METHOD`](15-odeme.md#payment_method) | matches PAYMENT_METHOD_ID |
| `DESTINATION_FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | matches FACILITY_ID |
| `ORIGIN_CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | matches CONTACT_MECH_ID |
| `ORIGIN_CONTACT_MECH_ID` | [`POSTAL_ADDRESS`](02-iletisim.md#postal_address) | matches CONTACT_MECH_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `CREATED_BY` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |

## RETURN_HEADER_TYPE

Return types

**Primary key:** `RETURN_HEADER_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RETURN_HEADER_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `DESCRIPTION` | varchar | 255 | Description |

## RETURN_ITEM

Return lines

**Primary key:** `RETURN_ID + RETURN_ITEM_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RETURN_ID` | varchar | 20 | Return |
| `RETURN_ITEM_SEQ_ID` | varchar | 20 | Return line number |
| `RETURN_REASON_ID` | varchar | 20 | Return reason |
| `RETURN_TYPE_ID` | varchar | 20 | Return type |
| `RETURN_ITEM_TYPE_ID` | varchar | 20 | Return item type |
| `PRODUCT_ID` | varchar | 20 | Product |
| `DESCRIPTION` | varchar | 255 | Description |
| `ORDER_ID` | varchar | 20 | Order |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Order line number |
| `STATUS_ID` | varchar | 20 | Status code |
| `EXPECTED_ITEM_STATUS` | varchar | 20 | Expected stock status |
| `RETURN_QUANTITY` | numeric | 18,6 | Return quantity |
| `RECEIVED_QUANTITY` | numeric | 18,6 | Received quantity |
| `RETURN_PRICE` | numeric | 18,2 | Return price |
| `RETURN_ITEM_RESPONSE_ID` | varchar | 20 | Return item response |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `RETURN_ID` | [`RETURN_HEADER`](#return_header) | matches RETURN_ID |
| `RETURN_REASON_ID` | [`RETURN_REASON`](#return_reason) | matches RETURN_REASON_ID |
| `RETURN_TYPE_ID` | [`RETURN_TYPE`](#return_type) | matches RETURN_TYPE_ID |
| `RETURN_ITEM_TYPE_ID` | [`RETURN_ITEM_TYPE`](#return_item_type) | matches RETURN_ITEM_TYPE_ID |
| `RETURN_ITEM_RESPONSE_ID` | [`RETURN_ITEM_RESPONSE`](#return_item_response) | matches RETURN_ITEM_RESPONSE_ID |
| `ORDER_ID` | [`ORDER_HEADER`](10-siparis.md#order_header) | matches ORDER_ID |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](10-siparis.md#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID match together |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `EXPECTED_ITEM_STATUS` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |

## RETURN_ADJUSTMENT

Taxes, shipping and discounts of a return

**Primary key:** `RETURN_ADJUSTMENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RETURN_ADJUSTMENT_ID` | varchar | 20 | Record ID (primary key) |
| `RETURN_ADJUSTMENT_TYPE_ID` | varchar | 20 | Return adjustment type |
| `RETURN_ID` | varchar | 20 | Return |
| `RETURN_ITEM_SEQ_ID` | varchar | 20 | Return line number |
| `SHIP_GROUP_SEQ_ID` | varchar | 20 | Ship group number |
| `COMMENTS` | varchar | 255 | Comments |
| `DESCRIPTION` | varchar | 255 | Description |
| `RETURN_TYPE_ID` | varchar | 20 | Return type |
| `ORDER_ADJUSTMENT_ID` | varchar | 20 | Order adjustment |
| `AMOUNT` | numeric | 18,3 | Amount |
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
| `CREATED_DATE` | timestamptz |  | Creation date |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Created by user |
| `LAST_MODIFIED_DATE` | timestamptz |  | Last modified date |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Last modified by user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `RETURN_ADJUSTMENT_TYPE_ID` | [`RETURN_ADJUSTMENT_TYPE`](#return_adjustment_type) | matches RETURN_ADJUSTMENT_TYPE_ID |
| `RETURN_ID` | [`RETURN_HEADER`](#return_header) | matches RETURN_ID |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |
| `RETURN_ITEM_SEQ_ID` | [`RETURN_ITEM`](#return_item) | RETURN_ID, RETURN_ITEM_SEQ_ID match together |
| `PRODUCT_PROMO_ID` | [`PRODUCT_PROMO`](06-fiyat.md#product_promo) | matches PRODUCT_PROMO_ID |
| `PRODUCT_PROMO_RULE_ID` | [`PRODUCT_PROMO_RULE`](06-fiyat.md#product_promo_rule) | PRODUCT_PROMO_ID, PRODUCT_PROMO_RULE_ID match together |
| `PRODUCT_PROMO_ACTION_SEQ_ID` | [`PRODUCT_PROMO_ACTION`](06-fiyat.md#product_promo_action) | PRODUCT_PROMO_ID, PRODUCT_PROMO_RULE_ID, PRODUCT_PROMO_ACTION_SEQ_ID match together |
| `PRIMARY_GEO_ID` | [`GEO`](23-ortak.md#geo) | matches GEO_ID |
| `SECONDARY_GEO_ID` | [`GEO`](23-ortak.md#geo) | matches GEO_ID |
| `TAX_AUTH_PARTY_ID` | [`TAX_AUTHORITY`](14-fatura.md#tax_authority) | TAX_AUTH_GEO_ID, TAX_AUTH_PARTY_ID match together |
| `OVERRIDE_GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | matches GL_ACCOUNT_ID |
| `RETURN_TYPE_ID` | [`RETURN_TYPE`](#return_type) | matches RETURN_TYPE_ID |
| `ORDER_ADJUSTMENT_ID` | [`ORDER_ADJUSTMENT`](10-siparis.md#order_adjustment) | matches ORDER_ADJUSTMENT_ID |
| `TAX_AUTHORITY_RATE_SEQ_ID` | [`TAX_AUTHORITY_RATE_PRODUCT`](14-fatura.md#tax_authority_rate_product) | matches TAX_AUTHORITY_RATE_SEQ_ID |

## RETURN_ADJUSTMENT_TYPE

Return adjustment types

**Primary key:** `RETURN_ADJUSTMENT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RETURN_ADJUSTMENT_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## RETURN_ITEM_RESPONSE

Refunds and replacements for returns

**Primary key:** `RETURN_ITEM_RESPONSE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RETURN_ITEM_RESPONSE_ID` | varchar | 20 | Record ID (primary key) |
| `ORDER_PAYMENT_PREFERENCE_ID` | varchar | 20 | Order payment preference |
| `REPLACEMENT_ORDER_ID` | varchar | 20 | Replacement order |
| `PAYMENT_ID` | varchar | 20 | Payment |
| `BILLING_ACCOUNT_ID` | varchar | 20 | Billing account |
| `FIN_ACCOUNT_TRANS_ID` | varchar | 20 | Financial account transaction |
| `RESPONSE_AMOUNT` | numeric | 18,2 | Refunded amount |
| `RESPONSE_DATE` | timestamptz |  | Response date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORDER_PAYMENT_PREFERENCE_ID` | [`ORDER_PAYMENT_PREFERENCE`](10-siparis.md#order_payment_preference) | matches ORDER_PAYMENT_PREFERENCE_ID |
| `REPLACEMENT_ORDER_ID` | [`ORDER_HEADER`](10-siparis.md#order_header) | matches ORDER_ID |
| `PAYMENT_ID` | [`PAYMENT`](15-odeme.md#payment) | matches PAYMENT_ID |
| `BILLING_ACCOUNT_ID` | [`BILLING_ACCOUNT`](15-odeme.md#billing_account) | matches BILLING_ACCOUNT_ID |
| `FIN_ACCOUNT_TRANS_ID` | [`FIN_ACCOUNT_TRANS`](15-odeme.md#fin_account_trans) | matches FIN_ACCOUNT_TRANS_ID |

## RETURN_ITEM_TYPE_MAP

Mapping of item types to return types

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `RETURN_ITEM_MAP_KEY + RETURN_HEADER_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RETURN_HEADER_TYPE_ID` | varchar | 20 | Return type |
| `RETURN_ITEM_TYPE_ID` | varchar | 20 | Return item type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `RETURN_ITEM_TYPE_ID` | [`RETURN_ITEM_TYPE`](#return_item_type) | matches RETURN_ITEM_TYPE_ID |
| `RETURN_HEADER_TYPE_ID` | [`RETURN_HEADER_TYPE`](#return_header_type) | matches RETURN_HEADER_TYPE_ID |
| `RETURN_ITEM_TYPE_ID` | [`RETURN_ADJUSTMENT_TYPE`](#return_adjustment_type) | matches RETURN_ADJUSTMENT_TYPE_ID |

## RETURN_REASON

Return reasons

**Primary key:** `RETURN_REASON_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RETURN_REASON_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |
| `SEQUENCE_ID` | varchar | 20 | Sequence number |

## RETURN_ITEM_BILLING

Links between return lines and invoice lines

**Primary key:** `RETURN_ID + RETURN_ITEM_SEQ_ID + INVOICE_ID + INVOICE_ITEM_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RETURN_ID` | varchar | 20 | Return |
| `RETURN_ITEM_SEQ_ID` | varchar | 20 | Return line number |
| `INVOICE_ID` | varchar | 20 | Invoice |
| `INVOICE_ITEM_SEQ_ID` | varchar | 20 | Invoice line number |
| `SHIPMENT_RECEIPT_ID` | varchar | 20 | Receipt number |
| `QUANTITY` | numeric | 18,6 | Quantity |
| `AMOUNT` | numeric | 18,2 | Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `RETURN_ID` | [`RETURN_HEADER`](#return_header) | matches RETURN_ID |
| `RETURN_ITEM_SEQ_ID` | [`RETURN_ITEM`](#return_item) | RETURN_ID, RETURN_ITEM_SEQ_ID match together |
| `INVOICE_ID` | [`INVOICE`](14-fatura.md#invoice) | matches INVOICE_ID |
| `INVOICE_ITEM_SEQ_ID` | [`INVOICE_ITEM`](14-fatura.md#invoice_item) | INVOICE_ID, INVOICE_ITEM_SEQ_ID match together |
| `SHIPMENT_RECEIPT_ID` | [`SHIPMENT_RECEIPT`](13-sevkiyat.md#shipment_receipt) | matches RECEIPT_ID |

## RETURN_ITEM_SHIPMENT

Links between return lines and shipment lines

**Primary key:** `RETURN_ID + RETURN_ITEM_SEQ_ID + SHIPMENT_ID + SHIPMENT_ITEM_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RETURN_ID` | varchar | 20 | Return |
| `RETURN_ITEM_SEQ_ID` | varchar | 20 | Return line number |
| `SHIPMENT_ID` | varchar | 20 | Shipment |
| `SHIPMENT_ITEM_SEQ_ID` | varchar | 20 | Shipment line number |
| `QUANTITY` | numeric | 18,6 | Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `RETURN_ID` | [`RETURN_HEADER`](#return_header) | matches RETURN_ID |
| `RETURN_ITEM_SEQ_ID` | [`RETURN_ITEM`](#return_item) | RETURN_ID, RETURN_ITEM_SEQ_ID match together |
| `SHIPMENT_ID` | [`SHIPMENT`](13-sevkiyat.md#shipment) | matches SHIPMENT_ID |
| `SHIPMENT_ITEM_SEQ_ID` | [`SHIPMENT_ITEM`](13-sevkiyat.md#shipment_item) | SHIPMENT_ID, SHIPMENT_ITEM_SEQ_ID match together |

## RETURN_CONTACT_MECH

Contact details of a return

**Primary key:** `RETURN_ID + CONTACT_MECH_PURPOSE_TYPE_ID + CONTACT_MECH_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RETURN_ID` | varchar | 20 | Return |
| `CONTACT_MECH_PURPOSE_TYPE_ID` | varchar | 20 | Contact detail purpose type |
| `CONTACT_MECH_ID` | varchar | 20 | Contact detail |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `RETURN_ID` | [`RETURN_HEADER`](#return_header) | matches RETURN_ID |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | matches CONTACT_MECH_ID |
| `CONTACT_MECH_PURPOSE_TYPE_ID` | [`CONTACT_MECH_PURPOSE_TYPE`](02-iletisim.md#contact_mech_purpose_type) | matches CONTACT_MECH_PURPOSE_TYPE_ID |

## COMMUNICATION_EVENT_RETURN

Communications about a return

**Primary key:** `RETURN_ID + COMMUNICATION_EVENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RETURN_ID` | varchar | 20 | Return |
| `COMMUNICATION_EVENT_ID` | varchar | 20 | Communication event |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `RETURN_ID` | [`RETURN_HEADER`](#return_header) | matches RETURN_ID |
| `COMMUNICATION_EVENT_ID` | [`COMMUNICATION_EVENT`](02-iletisim.md#communication_event) | matches COMMUNICATION_EVENT_ID |

## RETURN_ITEM_TYPE

Return line types

**Primary key:** `RETURN_ITEM_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RETURN_ITEM_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `DESCRIPTION` | varchar | 255 | Description |

## RETURN_STATUS

Status history of returns

**Primary key:** `RETURN_STATUS_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RETURN_STATUS_ID` | varchar | 20 | Record ID (primary key) |
| `STATUS_ID` | varchar | 20 | Status code |
| `RETURN_ID` | varchar | 20 | Return |
| `RETURN_ITEM_SEQ_ID` | varchar | 20 | Return line number |
| `CHANGE_BY_USER_LOGIN_ID` | varchar | 255 | Changed by user |
| `STATUS_DATETIME` | timestamptz |  | Status date and time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `RETURN_ID` | [`RETURN_HEADER`](#return_header) | matches RETURN_ID |
| `RETURN_ITEM_SEQ_ID` | [`RETURN_ITEM`](#return_item) | RETURN_ID, RETURN_ITEM_SEQ_ID match together |
| `CHANGE_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |

## RETURN_TYPE

Return types (refund, replacement, credit)

**Primary key:** `RETURN_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RETURN_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |
| `SEQUENCE_ID` | varchar | 20 | Sequence number |
