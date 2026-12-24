# Payments and Financial Accounts

[← Home](../README.md) · [Türkçe](../../moduller/15-odeme.md) · 44 tables

| Table | Description |
|---|---|
| [`PAYMENT`](#payment) | Receipts and payments |
| [`PAYMENT_TYPE_ATTR`](#payment_type_attr) | Attributes of payment types |
| [`PAYMENT_TYPE`](#payment_type) | Payment types |
| [`PAYMENT_CONTENT_TYPE`](#payment_content_type) | Payment content types |
| [`PAYMENT_CONTENT`](#payment_content) | Content linked to payment records (documents, images, text) |
| [`PAYMENT_ATTRIBUTE`](#payment_attribute) | Attributes of payment records |
| [`PAYMENT_APPLICATION`](#payment_application) | Payments applied to invoices |
| [`PAYMENT_BUDGET_ALLOCATION`](#payment_budget_allocation) | Budget allocated to a payment |
| [`PAYMENT_METHOD`](#payment_method) | Payment methods of parties |
| [`PAYMENT_METHOD_TYPE`](#payment_method_type) | Payment method types |
| [`PAYMENT_METHOD_TYPE_GL_ACCOUNT`](#payment_method_type_gl_account) | Ledger account of a payment method type |
| [`PAYMENT_GL_ACCOUNT_TYPE_MAP`](#payment_gl_account_type_map) | Ledger account type by payment type |
| [`PAYMENT_GROUP`](#payment_group) | Payment groups |
| [`PAYMENT_GROUP_TYPE`](#payment_group_type) | Payment group types |
| [`PAYMENT_GROUP_MEMBER`](#payment_group_member) | Payments in a group |
| [`PAYMENT_GATEWAY_CONFIG`](#payment_gateway_config) | Payment gateway settings |
| [`PAYMENT_GATEWAY_CONFIG_TYPE`](#payment_gateway_config_type) | Payment gateway types |
| [`PAYMENT_GATEWAY_RESPONSE`](#payment_gateway_response) | Payment gateway responses |
| [`PAYMENT_GATEWAY_RESP_MSG`](#payment_gateway_resp_msg) | Payment gateway response messages |
| [`BILLING_ACCOUNT`](#billing_account) | Billing accounts of customers |
| [`BILLING_ACCOUNT_ROLE`](#billing_account_role) | Parties of billing account records and their roles |
| [`BILLING_ACCOUNT_TERM`](#billing_account_term) | Billing account terms |
| [`BILLING_ACCOUNT_TERM_ATTR`](#billing_account_term_attr) | Attributes of billing account terms |
| [`CREDIT_CARD`](#credit_card) | Credit cards |
| [`CREDIT_CARD_TYPE_GL_ACCOUNT`](#credit_card_type_gl_account) | Ledger account of a card type |
| [`EFT_ACCOUNT`](#eft_account) | Bank accounts |
| [`CHECK_ACCOUNT`](#check_account) | Checking accounts |
| [`GIFT_CARD`](#gift_card) | Gift cards |
| [`GIFT_CARD_FULFILLMENT`](#gift_card_fulfillment) | Gift card loads |
| [`PAY_PAL_PAYMENT_METHOD`](#pay_pal_payment_method) | PayPal payment methods |
| [`DEDUCTION`](#deduction) | Deductions from a pay cheque |
| [`DEDUCTION_TYPE`](#deduction_type) | Deduction types |
| [`FIN_ACCOUNT`](#fin_account) | Bank, gift certificate and store credit accounts |
| [`FIN_ACCOUNT_TYPE_ATTR`](#fin_account_type_attr) | Attributes of financial account types |
| [`FIN_ACCOUNT_TYPE`](#fin_account_type) | Financial account types |
| [`FIN_ACCOUNT_STATUS`](#fin_account_status) | Financial account status history |
| [`FIN_ACCOUNT_ROLE`](#fin_account_role) | Parties of financial account records and their roles |
| [`FIN_ACCOUNT_ATTRIBUTE`](#fin_account_attribute) | Attributes of financial account records |
| [`FIN_ACCOUNT_TRANS`](#fin_account_trans) | Financial account transactions |
| [`FIN_ACCOUNT_TRANS_TYPE`](#fin_account_trans_type) | Financial account transaction types |
| [`FIN_ACCOUNT_TRANS_ATTRIBUTE`](#fin_account_trans_attribute) | Attributes of financial account transactions |
| [`FIN_ACCOUNT_TRANS_TYPE_ATTR`](#fin_account_trans_type_attr) | Attributes of financial account transaction types |
| [`FIN_ACCOUNT_AUTH`](#fin_account_auth) | Amounts authorized on a financial account |
| [`FIN_ACCOUNT_TYPE_GL_ACCOUNT`](#fin_account_type_gl_account) | Ledger account of a financial account type |

## PAYMENT

Receipts and payments

**Primary key:** `PAYMENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PAYMENT_ID` | varchar | 20 | Record ID (primary key) |
| `PAYMENT_TYPE_ID` | varchar | 20 | Payment type |
| `PAYMENT_METHOD_TYPE_ID` | varchar | 20 | Payment method type |
| `PAYMENT_METHOD_ID` | varchar | 20 | Payment method |
| `PAYMENT_GATEWAY_RESPONSE_ID` | varchar | 20 | Payment gateway response |
| `PAYMENT_PREFERENCE_ID` | varchar | 20 | Order payment preference |
| `PARTY_ID_FROM` | varchar | 20 | Party making the payment |
| `PARTY_ID_TO` | varchar | 20 | Party receiving the payment |
| `ROLE_TYPE_ID_TO` | varchar | 20 | Role of the second party |
| `STATUS_ID` | varchar | 20 | Status code |
| `EFFECTIVE_DATE` | timestamptz |  | Effective date |
| `PAYMENT_REF_NUM` | varchar | 60 | Payment reference number |
| `AMOUNT` | numeric | 18,2 | Amount |
| `CURRENCY_UOM_ID` | varchar | 20 | Currency |
| `COMMENTS` | varchar | 255 | Comments |
| `FIN_ACCOUNT_TRANS_ID` | varchar | 20 | Financial account transaction |
| `OVERRIDE_GL_ACCOUNT_ID` | varchar | 20 | Overriding ledger account |
| `ACTUAL_CURRENCY_AMOUNT` | numeric | 18,2 | Actual currency amount |
| `ACTUAL_CURRENCY_UOM_ID` | varchar | 20 | Currency of the actual amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PAYMENT_TYPE_ID` | [`PAYMENT_TYPE`](#payment_type) | matches PAYMENT_TYPE_ID |
| `PAYMENT_METHOD_TYPE_ID` | [`PAYMENT_METHOD_TYPE`](#payment_method_type) | matches PAYMENT_METHOD_TYPE_ID |
| `PAYMENT_METHOD_ID` | [`PAYMENT_METHOD`](#payment_method) | matches PAYMENT_METHOD_ID |
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `ACTUAL_CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `PAYMENT_METHOD_ID` | [`CREDIT_CARD`](#credit_card) | matches PAYMENT_METHOD_ID |
| `PAYMENT_METHOD_ID` | [`EFT_ACCOUNT`](#eft_account) | matches PAYMENT_METHOD_ID |
| `PAYMENT_METHOD_ID` | [`GIFT_CARD`](#gift_card) | matches PAYMENT_METHOD_ID |
| `PAYMENT_PREFERENCE_ID` | [`ORDER_PAYMENT_PREFERENCE`](10-siparis.md#order_payment_preference) | matches ORDER_PAYMENT_PREFERENCE_ID |
| `PAYMENT_GATEWAY_RESPONSE_ID` | [`PAYMENT_GATEWAY_RESPONSE`](#payment_gateway_response) | matches PAYMENT_GATEWAY_RESPONSE_ID |
| `PARTY_ID_FROM` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `PARTY_ID_TO` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID_TO` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `ROLE_TYPE_ID_TO` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID_TO, ROLE_TYPE_ID_TO match together |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `FIN_ACCOUNT_TRANS_ID` | [`FIN_ACCOUNT_TRANS`](#fin_account_trans) | matches FIN_ACCOUNT_TRANS_ID |
| `OVERRIDE_GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | matches GL_ACCOUNT_ID |

## PAYMENT_TYPE_ATTR

Attributes of payment types

**Primary key:** `PAYMENT_TYPE_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PAYMENT_TYPE_ID` | varchar | 20 | Payment type |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PAYMENT_TYPE_ID` | [`PAYMENT_TYPE`](#payment_type) | matches PAYMENT_TYPE_ID |

## PAYMENT_TYPE

Payment types

**Primary key:** `PAYMENT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PAYMENT_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## PAYMENT_CONTENT_TYPE

Payment content types

**Primary key:** `PAYMENT_CONTENT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PAYMENT_CONTENT_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## PAYMENT_CONTENT

Content linked to payment records (documents, images, text)

**Primary key:** `CONTENT_ID + PAYMENT_ID + PAYMENT_CONTENT_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTENT_ID` | varchar | 20 | Content |
| `PAYMENT_ID` | varchar | 20 | Payment |
| `PAYMENT_CONTENT_TYPE_ID` | varchar | 20 | Payment content type |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PAYMENT_ID` | [`PAYMENT`](#payment) | matches PAYMENT_ID |
| `CONTENT_ID` | [`CONTENT`](22-icerik.md#content) | matches CONTENT_ID |
| `PAYMENT_CONTENT_TYPE_ID` | [`PAYMENT_CONTENT_TYPE`](#payment_content_type) | matches PAYMENT_CONTENT_TYPE_ID |

## PAYMENT_ATTRIBUTE

Attributes of payment records

**Primary key:** `PAYMENT_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PAYMENT_ID` | varchar | 20 | Payment |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |
| `ATTR_DESCRIPTION` | varchar | 255 | Attribute description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PAYMENT_ID` | [`PAYMENT`](#payment) | matches PAYMENT_ID |

## PAYMENT_APPLICATION

Payments applied to invoices

**Primary key:** `PAYMENT_APPLICATION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PAYMENT_APPLICATION_ID` | varchar | 20 | Record ID (primary key) |
| `PAYMENT_ID` | varchar | 20 | Payment |
| `INVOICE_ID` | varchar | 20 | Invoice |
| `INVOICE_ITEM_SEQ_ID` | varchar | 20 | Invoice line number |
| `BILLING_ACCOUNT_ID` | varchar | 20 | Billing account |
| `OVERRIDE_GL_ACCOUNT_ID` | varchar | 20 | Overriding ledger account |
| `TO_PAYMENT_ID` | varchar | 20 | Offsetting payment |
| `TAX_AUTH_GEO_ID` | varchar | 20 | Tax authority region |
| `AMOUNT_APPLIED` | numeric | 18,2 | Amount applied |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PAYMENT_ID` | [`PAYMENT`](#payment) | matches PAYMENT_ID |
| `INVOICE_ID` | [`INVOICE`](14-fatura.md#invoice) | matches INVOICE_ID |
| `INVOICE_ITEM_SEQ_ID` | [`INVOICE_ITEM`](14-fatura.md#invoice_item) | INVOICE_ID, INVOICE_ITEM_SEQ_ID match together |
| `BILLING_ACCOUNT_ID` | [`BILLING_ACCOUNT`](#billing_account) | matches BILLING_ACCOUNT_ID |
| `TO_PAYMENT_ID` | [`PAYMENT`](#payment) | matches PAYMENT_ID |
| `TAX_AUTH_GEO_ID` | [`GEO`](23-ortak.md#geo) | matches GEO_ID |
| `OVERRIDE_GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | matches GL_ACCOUNT_ID |

## PAYMENT_BUDGET_ALLOCATION

Budget allocated to a payment

**Primary key:** `BUDGET_ID + BUDGET_ITEM_SEQ_ID + PAYMENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BUDGET_ID` | varchar | 20 | Budget |
| `BUDGET_ITEM_SEQ_ID` | varchar | 20 | Budget item number |
| `PAYMENT_ID` | varchar | 20 | Payment |
| `AMOUNT` | numeric | 18,2 | Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BUDGET_ID` | [`BUDGET`](16-muhasebe.md#budget) | matches BUDGET_ID |
| `BUDGET_ITEM_SEQ_ID` | [`BUDGET_ITEM`](16-muhasebe.md#budget_item) | BUDGET_ID, BUDGET_ITEM_SEQ_ID match together |
| `PAYMENT_ID` | [`PAYMENT`](#payment) | matches PAYMENT_ID |

## PAYMENT_METHOD

Payment methods of parties

**Primary key:** `PAYMENT_METHOD_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PAYMENT_METHOD_ID` | varchar | 20 | Record ID (primary key) |
| `PAYMENT_METHOD_TYPE_ID` | varchar | 20 | Payment method type |
| `PARTY_ID` | varchar | 20 | Party |
| `GL_ACCOUNT_ID` | varchar | 20 | Ledger account |
| `FIN_ACCOUNT_ID` | varchar | 20 | Financial account |
| `DESCRIPTION` | varchar | 255 | Description |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PAYMENT_METHOD_TYPE_ID` | [`PAYMENT_METHOD_TYPE`](#payment_method_type) | matches PAYMENT_METHOD_TYPE_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | matches GL_ACCOUNT_ID |
| `FIN_ACCOUNT_ID` | [`FIN_ACCOUNT`](#fin_account) | matches FIN_ACCOUNT_ID |

## PAYMENT_METHOD_TYPE

Payment method types

**Primary key:** `PAYMENT_METHOD_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PAYMENT_METHOD_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |
| `DEFAULT_GL_ACCOUNT_ID` | varchar | 20 | Default ledger account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DEFAULT_GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | matches GL_ACCOUNT_ID |

## PAYMENT_METHOD_TYPE_GL_ACCOUNT

Ledger account of a payment method type

**Primary key:** `PAYMENT_METHOD_TYPE_ID + ORGANIZATION_PARTY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PAYMENT_METHOD_TYPE_ID` | varchar | 20 | Payment method type |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Organization (company whose books are kept) |
| `GL_ACCOUNT_ID` | varchar | 20 | Ledger account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PAYMENT_METHOD_TYPE_ID` | [`PAYMENT_METHOD_TYPE`](#payment_method_type) | matches PAYMENT_METHOD_TYPE_ID |
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | matches GL_ACCOUNT_ID |

## PAYMENT_GL_ACCOUNT_TYPE_MAP

Ledger account type by payment type

**Primary key:** `PAYMENT_TYPE_ID + ORGANIZATION_PARTY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PAYMENT_TYPE_ID` | varchar | 20 | Payment type |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Organization (company whose books are kept) |
| `GL_ACCOUNT_TYPE_ID` | varchar | 20 | Ledger account type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PAYMENT_TYPE_ID` | [`PAYMENT_TYPE`](#payment_type) | matches PAYMENT_TYPE_ID |
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `GL_ACCOUNT_TYPE_ID` | [`GL_ACCOUNT_TYPE`](16-muhasebe.md#gl_account_type) | matches GL_ACCOUNT_TYPE_ID |

## PAYMENT_GROUP

Payment groups

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PAYMENT_GROUP_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PAYMENT_GROUP_ID` | varchar | 20 | Record ID (primary key) |
| `PAYMENT_GROUP_TYPE_ID` | varchar | 20 | Payment group type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PAYMENT_GROUP_TYPE_ID` | [`PAYMENT_GROUP_TYPE`](#payment_group_type) | matches PAYMENT_GROUP_TYPE_ID |

## PAYMENT_GROUP_TYPE

Payment group types

**Primary key:** `PAYMENT_GROUP_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PAYMENT_GROUP_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## PAYMENT_GROUP_MEMBER

Payments in a group

**Primary key:** `PAYMENT_GROUP_ID + PAYMENT_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PAYMENT_GROUP_ID` | varchar | 20 | Payment group |
| `PAYMENT_ID` | varchar | 20 | Payment |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PAYMENT_GROUP_ID` | [`PAYMENT_GROUP`](#payment_group) | matches PAYMENT_GROUP_ID |
| `PAYMENT_ID` | [`PAYMENT`](#payment) | matches PAYMENT_ID |

## PAYMENT_GATEWAY_CONFIG

Payment gateway settings

**Primary key:** `PAYMENT_GATEWAY_CONFIG_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PAYMENT_GATEWAY_CONFIG_ID` | varchar | 20 | Record ID (primary key) |
| `PAYMENT_GATEWAY_CONFIG_TYPE_ID` | varchar | 20 | Type code |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PAYMENT_GATEWAY_CONFIG_TYPE_ID` | [`PAYMENT_GATEWAY_CONFIG_TYPE`](#payment_gateway_config_type) | matches PAYMENT_GATEWAY_CONFIG_TYPE_ID |

## PAYMENT_GATEWAY_CONFIG_TYPE

Payment gateway types

**Primary key:** `PAYMENT_GATEWAY_CONFIG_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PAYMENT_GATEWAY_CONFIG_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## PAYMENT_GATEWAY_RESPONSE

Payment gateway responses

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PAYMENT_GATEWAY_RESPONSE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PAYMENT_GATEWAY_RESPONSE_ID` | varchar | 20 | Record ID (primary key) |
| `ORDER_PAYMENT_PREFERENCE_ID` | varchar | 20 | Order payment preference |
| `PAYMENT_METHOD_TYPE_ID` | varchar | 20 | Payment method type |
| `PAYMENT_METHOD_ID` | varchar | 20 | Payment method |
| `AMOUNT` | numeric | 18,2 | Amount |
| `CURRENCY_UOM_ID` | varchar | 20 | Currency |
| `REFERENCE_NUM` | varchar | 60 | Reference number (check, receipt) |
| `TRANSACTION_DATE` | timestamptz |  | Transaction date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `ORDER_PAYMENT_PREFERENCE_ID` | [`ORDER_PAYMENT_PREFERENCE`](10-siparis.md#order_payment_preference) | matches ORDER_PAYMENT_PREFERENCE_ID |
| `PAYMENT_METHOD_TYPE_ID` | [`PAYMENT_METHOD_TYPE`](#payment_method_type) | matches PAYMENT_METHOD_TYPE_ID |
| `PAYMENT_METHOD_ID` | [`PAYMENT_METHOD`](#payment_method) | matches PAYMENT_METHOD_ID |

## PAYMENT_GATEWAY_RESP_MSG

Payment gateway response messages

**Primary key:** `PAYMENT_GATEWAY_RESP_MSG_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PAYMENT_GATEWAY_RESP_MSG_ID` | varchar | 20 | Record ID (primary key) |
| `PAYMENT_GATEWAY_RESPONSE_ID` | varchar | 20 | Payment gateway response |
| `PGR_MESSAGE` | text |  | Response message |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PAYMENT_GATEWAY_RESPONSE_ID` | [`PAYMENT_GATEWAY_RESPONSE`](#payment_gateway_response) | matches PAYMENT_GATEWAY_RESPONSE_ID |

## BILLING_ACCOUNT

Billing accounts of customers

**Primary key:** `BILLING_ACCOUNT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BILLING_ACCOUNT_ID` | varchar | 20 | Record ID (primary key) |
| `ACCOUNT_LIMIT` | numeric | 18,2 | Account limit |
| `ACCOUNT_CURRENCY_UOM_ID` | varchar | 20 | Account currency |
| `CONTACT_MECH_ID` | varchar | 20 | Contact detail |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `DESCRIPTION` | varchar | 255 | Description |
| `EXTERNAL_ACCOUNT_ID` | varchar | 20 | External account ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | matches CONTACT_MECH_ID |
| `ACCOUNT_CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `CONTACT_MECH_ID` | [`POSTAL_ADDRESS`](02-iletisim.md#postal_address) | matches CONTACT_MECH_ID |

## BILLING_ACCOUNT_ROLE

Parties of billing account records and their roles

**Primary key:** `BILLING_ACCOUNT_ID + PARTY_ID + ROLE_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BILLING_ACCOUNT_ID` | varchar | 20 | Billing account |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BILLING_ACCOUNT_ID` | [`BILLING_ACCOUNT`](#billing_account) | matches BILLING_ACCOUNT_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |

## BILLING_ACCOUNT_TERM

Billing account terms

**Primary key:** `BILLING_ACCOUNT_TERM_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BILLING_ACCOUNT_TERM_ID` | varchar | 20 | Record ID (primary key) |
| `BILLING_ACCOUNT_ID` | varchar | 20 | Billing account |
| `TERM_TYPE_ID` | varchar | 20 | Term type |
| `TERM_VALUE` | numeric | 18,2 | Value of the term |
| `TERM_DAYS` | numeric | 20,0 | Number of days of the term |
| `UOM_ID` | varchar | 20 | Unit of measure |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `TERM_TYPE_ID` | [`TERM_TYPE`](03-sozlesme.md#term_type) | matches TERM_TYPE_ID |
| `BILLING_ACCOUNT_ID` | [`BILLING_ACCOUNT`](#billing_account) | matches BILLING_ACCOUNT_ID |

## BILLING_ACCOUNT_TERM_ATTR

Attributes of billing account terms

**Primary key:** `BILLING_ACCOUNT_TERM_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BILLING_ACCOUNT_TERM_ID` | varchar | 20 | Billing account term |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BILLING_ACCOUNT_TERM_ID` | [`BILLING_ACCOUNT_TERM`](#billing_account_term) | matches BILLING_ACCOUNT_TERM_ID |

## CREDIT_CARD

Credit cards

**Primary key:** `PAYMENT_METHOD_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PAYMENT_METHOD_ID` | varchar | 20 | Payment method |
| `CARD_TYPE` | varchar | 60 | Card type |
| `CARD_NUMBER` | varchar | 255 | Card number (may be stored encrypted) |
| `VALID_FROM_DATE` | varchar | 7 | Valid from date |
| `EXPIRE_DATE` | varchar | 7 | Expiry date (month/year) |
| `ISSUE_NUMBER` | varchar | 7 | Issue number |
| `COMPANY_NAME_ON_CARD` | varchar | 100 | Company name on the card |
| `TITLE_ON_CARD` | varchar | 100 | Title on the card |
| `FIRST_NAME_ON_CARD` | varchar | 100 | First name on the card |
| `MIDDLE_NAME_ON_CARD` | varchar | 100 | Middle name on the card |
| `LAST_NAME_ON_CARD` | varchar | 100 | Last name on the card |
| `SUFFIX_ON_CARD` | varchar | 100 | Suffix on the card |
| `CONTACT_MECH_ID` | varchar | 20 | Contact detail |
| `CONSECUTIVE_FAILED_AUTHS` | numeric | 20,0 | Consecutive failed auths |
| `LAST_FAILED_AUTH_DATE` | timestamptz |  | Last failed auth date |
| `CONSECUTIVE_FAILED_NSF` | numeric | 20,0 | Consecutive insufficient funds results |
| `LAST_FAILED_NSF_DATE` | timestamptz |  | Date of the last insufficient funds result |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PAYMENT_METHOD_ID` | [`PAYMENT_METHOD`](#payment_method) | matches PAYMENT_METHOD_ID |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | matches CONTACT_MECH_ID |
| `CONTACT_MECH_ID` | [`POSTAL_ADDRESS`](02-iletisim.md#postal_address) | matches CONTACT_MECH_ID |

## CREDIT_CARD_TYPE_GL_ACCOUNT

Ledger account of a card type

**Primary key:** `CARD_TYPE + ORGANIZATION_PARTY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CARD_TYPE` | varchar | 60 | Card type |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Organization (company whose books are kept) |
| `GL_ACCOUNT_ID` | varchar | 20 | Ledger account |

## EFT_ACCOUNT

Bank accounts

**Primary key:** `PAYMENT_METHOD_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PAYMENT_METHOD_ID` | varchar | 20 | Payment method |
| `BANK_NAME` | varchar | 100 | Bank name |
| `ROUTING_NUMBER` | varchar | 60 | Routing number |
| `ACCOUNT_TYPE` | varchar | 60 | Account type |
| `ACCOUNT_NUMBER` | varchar | 255 | Account number |
| `NAME_ON_ACCOUNT` | varchar | 100 | Name on the account |
| `COMPANY_NAME_ON_ACCOUNT` | varchar | 100 | Company name on the account |
| `CONTACT_MECH_ID` | varchar | 20 | Contact detail |
| `YEARS_AT_BANK` | numeric | 20,0 | Years at the bank |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PAYMENT_METHOD_ID` | [`PAYMENT_METHOD`](#payment_method) | matches PAYMENT_METHOD_ID |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | matches CONTACT_MECH_ID |
| `CONTACT_MECH_ID` | [`POSTAL_ADDRESS`](02-iletisim.md#postal_address) | matches CONTACT_MECH_ID |

## CHECK_ACCOUNT

Checking accounts

**Primary key:** `PAYMENT_METHOD_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PAYMENT_METHOD_ID` | varchar | 20 | Payment method |
| `BANK_NAME` | varchar | 100 | Bank name |
| `ROUTING_NUMBER` | varchar | 60 | Routing number |
| `ACCOUNT_TYPE` | varchar | 60 | Account type |
| `ACCOUNT_NUMBER` | varchar | 255 | Account number |
| `NAME_ON_ACCOUNT` | varchar | 100 | Name on the account |
| `COMPANY_NAME_ON_ACCOUNT` | varchar | 100 | Company name on the account |
| `CONTACT_MECH_ID` | varchar | 20 | Contact detail |
| `BRANCH_CODE` | varchar | 60 | Branch code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PAYMENT_METHOD_ID` | [`PAYMENT_METHOD`](#payment_method) | matches PAYMENT_METHOD_ID |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | matches CONTACT_MECH_ID |
| `CONTACT_MECH_ID` | [`POSTAL_ADDRESS`](02-iletisim.md#postal_address) | matches CONTACT_MECH_ID |

## GIFT_CARD

Gift cards

**Primary key:** `PAYMENT_METHOD_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PAYMENT_METHOD_ID` | varchar | 20 | Payment method |
| `CARD_NUMBER` | varchar | 255 | Card number (may be stored encrypted) |
| `PIN_NUMBER` | varchar | 255 | PIN (stored encrypted) |
| `EXPIRE_DATE` | varchar | 7 | Expiry date |
| `CONTACT_MECH_ID` | varchar | 20 | Contact detail |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PAYMENT_METHOD_ID` | [`PAYMENT_METHOD`](#payment_method) | matches PAYMENT_METHOD_ID |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | matches CONTACT_MECH_ID |
| `CONTACT_MECH_ID` | [`POSTAL_ADDRESS`](02-iletisim.md#postal_address) | matches CONTACT_MECH_ID |

## GIFT_CARD_FULFILLMENT

Gift card loads

**Primary key:** `FULFILLMENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FULFILLMENT_ID` | varchar | 20 | Record ID (primary key) |
| `TYPE_ENUM_ID` | varchar | 20 | Type |
| `MERCHANT_ID` | varchar | 255 | Merchant ID |
| `PARTY_ID` | varchar | 20 | Party |
| `ORDER_ID` | varchar | 20 | Order |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Order line number |
| `SURVEY_RESPONSE_ID` | varchar | 20 | Survey response |
| `CARD_NUMBER` | varchar | 255 | Card number (may be stored encrypted) |
| `PIN_NUMBER` | varchar | 255 | PIN (stored encrypted) |
| `AMOUNT` | numeric | 18,2 | Amount |
| `RESPONSE_CODE` | varchar | 60 | Response code |
| `REFERENCE_NUM` | varchar | 60 | Reference number (check, receipt) |
| `AUTH_CODE` | varchar | 60 | Authorization code |
| `FULFILLMENT_DATE` | timestamptz |  | Fulfillment date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TYPE_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | matches ENUM_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ORDER_ID` | [`ORDER_HEADER`](10-siparis.md#order_header) | matches ORDER_ID |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](10-siparis.md#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID match together |
| `SURVEY_RESPONSE_ID` | [`SURVEY_RESPONSE`](22-icerik.md#survey_response) | matches SURVEY_RESPONSE_ID |

## PAY_PAL_PAYMENT_METHOD

PayPal payment methods

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PAYMENT_METHOD_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PAYMENT_METHOD_ID` | varchar | 20 | Payment method |
| `CONTACT_MECH_ID` | varchar | 20 | Contact detail |
| `TRANSACTION_ID` | varchar | 60 | Transaction ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PAYMENT_METHOD_ID` | [`PAYMENT_METHOD`](#payment_method) | matches PAYMENT_METHOD_ID |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | matches CONTACT_MECH_ID |
| `CONTACT_MECH_ID` | [`POSTAL_ADDRESS`](02-iletisim.md#postal_address) | matches CONTACT_MECH_ID |

## DEDUCTION

Deductions from a pay cheque

**Primary key:** `DEDUCTION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DEDUCTION_ID` | varchar | 20 | Record ID (primary key) |
| `DEDUCTION_TYPE_ID` | varchar | 20 | Deduction type |
| `PAYMENT_ID` | varchar | 20 | Payment |
| `AMOUNT` | numeric | 18,2 | Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DEDUCTION_TYPE_ID` | [`DEDUCTION_TYPE`](#deduction_type) | matches DEDUCTION_TYPE_ID |
| `PAYMENT_ID` | [`PAYMENT`](#payment) | matches PAYMENT_ID |

## DEDUCTION_TYPE

Deduction types

**Primary key:** `DEDUCTION_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DEDUCTION_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## FIN_ACCOUNT

Bank, gift certificate and store credit accounts

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `FIN_ACCOUNT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIN_ACCOUNT_ID` | varchar | 20 | Record ID (primary key) |
| `FIN_ACCOUNT_TYPE_ID` | varchar | 20 | Financial account type |
| `STATUS_ID` | varchar | 20 | Status code |
| `FIN_ACCOUNT_NAME` | varchar | 100 | Account name |
| `FIN_ACCOUNT_CODE` | varchar | 255 | Account code (gift card number) |
| `CURRENCY_UOM_ID` | varchar | 20 | Currency |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Organization (company whose books are kept) |
| `OWNER_PARTY_ID` | varchar | 20 | Owner |
| `POST_TO_GL_ACCOUNT_ID` | varchar | 20 | Ledger account posted to |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `IS_REFUNDABLE` | char | 1 | Returnable? (`Y`, `N`) |
| `REPLENISH_PAYMENT_ID` | varchar | 20 | Payment method for replenishment |
| `REPLENISH_LEVEL` | numeric | 18,2 | Replenishment level |
| `ACTUAL_BALANCE` | numeric | 18,2 | Actual balance |
| `AVAILABLE_BALANCE` | numeric | 18,2 | Available balance |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FIN_ACCOUNT_TYPE_ID` | [`FIN_ACCOUNT_TYPE`](#fin_account_type) | matches FIN_ACCOUNT_TYPE_ID |
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `OWNER_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `POST_TO_GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | matches GL_ACCOUNT_ID |
| `REPLENISH_PAYMENT_ID` | [`PAYMENT_METHOD`](#payment_method) | matches PAYMENT_METHOD_ID |

## FIN_ACCOUNT_TYPE_ATTR

Attributes of financial account types

**Primary key:** `FIN_ACCOUNT_TYPE_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIN_ACCOUNT_TYPE_ID` | varchar | 20 | Financial account type |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FIN_ACCOUNT_TYPE_ID` | [`FIN_ACCOUNT_TYPE`](#fin_account_type) | matches FIN_ACCOUNT_TYPE_ID |

## FIN_ACCOUNT_TYPE

Financial account types

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `FIN_ACCOUNT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIN_ACCOUNT_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `IS_REFUNDABLE` | char | 1 | Returnable? (`Y`, `N`) |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## FIN_ACCOUNT_STATUS

Financial account status history

**Primary key:** `FIN_ACCOUNT_ID + STATUS_ID + STATUS_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIN_ACCOUNT_ID` | varchar | 20 | Financial account |
| `STATUS_ID` | varchar | 20 | Status code |
| `STATUS_DATE` | timestamptz |  | Status date |
| `STATUS_END_DATE` | timestamptz |  | Status end date |
| `CHANGE_BY_USER_LOGIN_ID` | varchar | 255 | Changed by user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FIN_ACCOUNT_ID` | [`FIN_ACCOUNT`](#fin_account) | matches FIN_ACCOUNT_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `CHANGE_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |

## FIN_ACCOUNT_ROLE

Parties of financial account records and their roles

**Primary key:** `FIN_ACCOUNT_ID + PARTY_ID + ROLE_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIN_ACCOUNT_ID` | varchar | 20 | Financial account |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FIN_ACCOUNT_ID` | [`FIN_ACCOUNT`](#fin_account) | matches FIN_ACCOUNT_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |

## FIN_ACCOUNT_ATTRIBUTE

Attributes of financial account records

**Primary key:** `FIN_ACCOUNT_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIN_ACCOUNT_ID` | varchar | 20 | Financial account |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |
| `ATTR_DESCRIPTION` | varchar | 255 | Attribute description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FIN_ACCOUNT_ID` | [`FIN_ACCOUNT`](#fin_account) | matches FIN_ACCOUNT_ID |

## FIN_ACCOUNT_TRANS

Financial account transactions

**Primary key:** `FIN_ACCOUNT_TRANS_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIN_ACCOUNT_TRANS_ID` | varchar | 20 | Record ID (primary key) |
| `FIN_ACCOUNT_TRANS_TYPE_ID` | varchar | 20 | Financial account transaction type |
| `FIN_ACCOUNT_ID` | varchar | 20 | Financial account |
| `PARTY_ID` | varchar | 20 | Party |
| `GL_RECONCILIATION_ID` | varchar | 20 | Ledger reconciliation |
| `TRANSACTION_DATE` | timestamptz |  | Transaction date |
| `ENTRY_DATE` | timestamptz |  | Entry date |
| `AMOUNT` | numeric | 18,2 | Amount |
| `PAYMENT_ID` | varchar | 20 | Payment |
| `ORDER_ID` | varchar | 20 | Order |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Order line number |
| `PERFORMED_BY_PARTY_ID` | varchar | 20 | Performed by |
| `REASON_ENUM_ID` | varchar | 20 | Reason |
| `COMMENTS` | varchar | 255 | Comments |
| `STATUS_ID` | varchar | 20 | Status code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FIN_ACCOUNT_TRANS_TYPE_ID` | [`FIN_ACCOUNT_TRANS_TYPE`](#fin_account_trans_type) | matches FIN_ACCOUNT_TRANS_TYPE_ID |
| `FIN_ACCOUNT_ID` | [`FIN_ACCOUNT`](#fin_account) | matches FIN_ACCOUNT_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `PAYMENT_ID` | [`PAYMENT`](#payment) | matches PAYMENT_ID |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](10-siparis.md#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID match together |
| `PERFORMED_BY_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `REASON_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | matches ENUM_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `GL_RECONCILIATION_ID` | [`GL_RECONCILIATION`](16-muhasebe.md#gl_reconciliation) | matches GL_RECONCILIATION_ID |

## FIN_ACCOUNT_TRANS_TYPE

Financial account transaction types

**Primary key:** `FIN_ACCOUNT_TRANS_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIN_ACCOUNT_TRANS_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## FIN_ACCOUNT_TRANS_ATTRIBUTE

Attributes of financial account transactions

**Primary key:** `FIN_ACCOUNT_TRANS_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIN_ACCOUNT_TRANS_ID` | varchar | 20 | Financial account transaction |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |
| `ATTR_DESCRIPTION` | varchar | 255 | Attribute description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FIN_ACCOUNT_TRANS_ID` | [`FIN_ACCOUNT_TRANS`](#fin_account_trans) | matches FIN_ACCOUNT_TRANS_ID |

## FIN_ACCOUNT_TRANS_TYPE_ATTR

Attributes of financial account transaction types

**Primary key:** `FIN_ACCOUNT_TRANS_TYPE_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIN_ACCOUNT_TRANS_TYPE_ID` | varchar | 20 | Financial account transaction type |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FIN_ACCOUNT_TRANS_TYPE_ID` | [`FIN_ACCOUNT_TRANS_TYPE`](#fin_account_trans_type) | matches FIN_ACCOUNT_TRANS_TYPE_ID |

## FIN_ACCOUNT_AUTH

Amounts authorized on a financial account

**Primary key:** `FIN_ACCOUNT_AUTH_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIN_ACCOUNT_AUTH_ID` | varchar | 20 | Record ID (primary key) |
| `FIN_ACCOUNT_ID` | varchar | 20 | Financial account |
| `AMOUNT` | numeric | 18,2 | Amount |
| `CURRENCY_UOM_ID` | varchar | 20 | Currency |
| `AUTHORIZATION_DATE` | timestamptz |  | Authorization date |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FIN_ACCOUNT_ID` | [`FIN_ACCOUNT`](#fin_account) | matches FIN_ACCOUNT_ID |

## FIN_ACCOUNT_TYPE_GL_ACCOUNT

Ledger account of a financial account type

**Primary key:** `FIN_ACCOUNT_TYPE_ID + ORGANIZATION_PARTY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FIN_ACCOUNT_TYPE_ID` | varchar | 20 | Financial account type |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Organization (company whose books are kept) |
| `GL_ACCOUNT_ID` | varchar | 20 | Ledger account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FIN_ACCOUNT_TYPE_ID` | [`FIN_ACCOUNT_TYPE`](#fin_account_type) | matches FIN_ACCOUNT_TYPE_ID |
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | matches GL_ACCOUNT_ID |
