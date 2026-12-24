# Accounting and Budgets

[← Home](../README.md) · [Türkçe](../../moduller/16-muhasebe.md) · 50 tables

| Table | Description |
|---|---|
| [`ACCTG_TRANS`](#acctg_trans) | Accounting transactions |
| [`ACCTG_TRANS_TYPE`](#acctg_trans_type) | Accounting transaction types |
| [`ACCTG_TRANS_ENTRY`](#acctg_trans_entry) | Accounting entries (debit, credit) |
| [`ACCTG_TRANS_ENTRY_TYPE`](#acctg_trans_entry_type) | Accounting entry types |
| [`ACCTG_TRANS_ATTRIBUTE`](#acctg_trans_attribute) | Attributes of accounting transactions |
| [`ACCTG_TRANS_TYPE_ATTR`](#acctg_trans_type_attr) | Attributes of accounting transaction types |
| [`GL_ACCOUNT`](#gl_account) | Chart of accounts |
| [`GL_ACCOUNT_TYPE`](#gl_account_type) | Ledger account types |
| [`GL_ACCOUNT_ROLE`](#gl_account_role) | Parties of ledger account records and their roles |
| [`GL_ACCOUNT_CLASS`](#gl_account_class) | Account classes (asset, liability, revenue, expense) |
| [`GL_ACCOUNT_ORGANIZATION`](#gl_account_organization) | Accounts used by an organization |
| [`GL_ACCOUNT_HISTORY`](#gl_account_history) | Period totals of accounts |
| [`GL_ACCOUNT_GROUP`](#gl_account_group) | Account groups |
| [`GL_ACCOUNT_GROUP_TYPE`](#gl_account_group_type) | Ledger account group types |
| [`GL_ACCOUNT_GROUP_MEMBER`](#gl_account_group_member) | Accounts in a group |
| [`GL_ACCOUNT_TYPE_DEFAULT`](#gl_account_type_default) | Default account of an account type |
| [`GL_ACCOUNT_CATEGORY`](#gl_account_category) | Account categories (cost centers) |
| [`GL_ACCOUNT_CATEGORY_TYPE`](#gl_account_category_type) | Ledger account category types |
| [`GL_ACCOUNT_CATEGORY_MEMBER`](#gl_account_category_member) | Accounts in a category and their shares |
| [`GL_BUDGET_XREF`](#gl_budget_xref) | Mapping of ledger accounts to budget items |
| [`GL_FISCAL_TYPE`](#gl_fiscal_type) | Fiscal types (actual, budget) |
| [`GL_JOURNAL`](#gl_journal) | Journals |
| [`GL_RECONCILIATION`](#gl_reconciliation) | Account reconciliations |
| [`GL_RECONCILIATION_ENTRY`](#gl_reconciliation_entry) | Accounting entries in a reconciliation |
| [`GL_RESOURCE_TYPE`](#gl_resource_type) | Account resource types |
| [`GL_XBRL_CLASS`](#gl_xbrl_class) | XBRL classes |
| [`PARTY_ACCTG_PREFERENCE`](#party_acctg_preference) | Accounting preferences of an organization |
| [`PARTY_PREF_DOC_TYPE_TPL`](#party_pref_doc_type_tpl) | Document templates of an organization |
| [`PARTY_GL_ACCOUNT`](#party_gl_account) | Ledger accounts of parties |
| [`PRODUCT_AVERAGE_COST`](#product_average_cost) | Average cost of a product |
| [`SETTLEMENT_TERM`](#settlement_term) | Settlement terms |
| [`VARIANCE_REASON_GL_ACCOUNT`](#variance_reason_gl_account) | Ledger account of a variance reason |
| [`BUDGET`](#budget) | Budgets |
| [`BUDGET_TYPE_ATTR`](#budget_type_attr) | Attributes of budget types |
| [`BUDGET_TYPE`](#budget_type) | Budget types |
| [`BUDGET_STATUS`](#budget_status) | Budget status history |
| [`BUDGET_ROLE`](#budget_role) | Parties of budget records and their roles |
| [`BUDGET_ATTRIBUTE`](#budget_attribute) | Attributes of budget records |
| [`BUDGET_ITEM`](#budget_item) | Budget items |
| [`BUDGET_ITEM_TYPE_ATTR`](#budget_item_type_attr) | Attributes of budget item types |
| [`BUDGET_ITEM_TYPE`](#budget_item_type) | Budget item types |
| [`BUDGET_ITEM_ATTRIBUTE`](#budget_item_attribute) | Attributes of budget item records |
| [`BUDGET_REVIEW`](#budget_review) | Budget reviews |
| [`BUDGET_REVISION`](#budget_revision) | Budget revisions |
| [`BUDGET_REVISION_IMPACT`](#budget_revision_impact) | Impact of a revision on budget items |
| [`BUDGET_SCENARIO`](#budget_scenario) | Budget scenarios |
| [`BUDGET_SCENARIO_APPLICATION`](#budget_scenario_application) | Scenarios applied to a budget |
| [`BUDGET_SCENARIO_RULE`](#budget_scenario_rule) | Scenario rules |
| [`BUDGET_REVIEW_RESULT_TYPE`](#budget_review_result_type) | Budget review result types |
| [`PRODUCT_AVERAGE_COST_TYPE`](#product_average_cost_type) | Average cost types |

## ACCTG_TRANS

Accounting transactions

**Primary key:** `ACCTG_TRANS_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ACCTG_TRANS_ID` | varchar | 20 | Record ID (primary key) |
| `ACCTG_TRANS_TYPE_ID` | varchar | 20 | Accounting transaction type |
| `DESCRIPTION` | varchar | 255 | Description |
| `TRANSACTION_DATE` | timestamptz |  | Transaction date |
| `IS_POSTED` | char | 1 | Posted? (`Y`, `N`) |
| `POSTED_DATE` | timestamptz |  | Posted date |
| `SCHEDULED_POSTING_DATE` | timestamptz |  | Scheduled posting date |
| `GL_JOURNAL_ID` | varchar | 20 | Ledger journal |
| `GL_FISCAL_TYPE_ID` | varchar | 20 | Ledger fiscal type |
| `VOUCHER_REF` | varchar | 60 | Voucher reference |
| `VOUCHER_DATE` | timestamptz |  | Voucher date |
| `GROUP_STATUS_ID` | varchar | 20 | Status of the transaction |
| `FIXED_ASSET_ID` | varchar | 20 | Fixed asset |
| `INVENTORY_ITEM_ID` | varchar | 20 | Inventory item |
| `PHYSICAL_INVENTORY_ID` | varchar | 20 | Physical inventory |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `INVOICE_ID` | varchar | 20 | Invoice |
| `PAYMENT_ID` | varchar | 20 | Payment |
| `FIN_ACCOUNT_TRANS_ID` | varchar | 20 | Financial account transaction |
| `SHIPMENT_ID` | varchar | 20 | Shipment |
| `RECEIPT_ID` | varchar | 20 | Receipt number |
| `WORK_EFFORT_ID` | varchar | 20 | Work effort |
| `THEIR_ACCTG_TRANS_ID` | varchar | 60 | Transaction number of the other party |
| `CREATED_DATE` | timestamptz |  | Creation date |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Created by user |
| `LAST_MODIFIED_DATE` | timestamptz |  | Last modified date |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Last modified by user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ACCTG_TRANS_TYPE_ID` | [`ACCTG_TRANS_TYPE`](#acctg_trans_type) | matches ACCTG_TRANS_TYPE_ID |
| `GL_JOURNAL_ID` | [`GL_JOURNAL`](#gl_journal) | matches GL_JOURNAL_ID |
| `GL_FISCAL_TYPE_ID` | [`GL_FISCAL_TYPE`](#gl_fiscal_type) | matches GL_FISCAL_TYPE_ID |
| `GROUP_STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](17-varlik.md#fixed_asset) | matches FIXED_ASSET_ID |
| `PHYSICAL_INVENTORY_ID` | [`PHYSICAL_INVENTORY`](08-stok.md#physical_inventory) | matches PHYSICAL_INVENTORY_ID |
| `INVENTORY_ITEM_ID` | [`INVENTORY_ITEM`](08-stok.md#inventory_item) | matches INVENTORY_ITEM_ID |
| `PHYSICAL_INVENTORY_ID` | [`INVENTORY_ITEM_VARIANCE`](08-stok.md#inventory_item_variance) | INVENTORY_ITEM_ID, PHYSICAL_INVENTORY_ID match together |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |
| `INVOICE_ID` | [`INVOICE`](14-fatura.md#invoice) | matches INVOICE_ID |
| `PAYMENT_ID` | [`PAYMENT`](15-odeme.md#payment) | matches PAYMENT_ID |
| `FIN_ACCOUNT_TRANS_ID` | [`FIN_ACCOUNT_TRANS`](15-odeme.md#fin_account_trans) | matches FIN_ACCOUNT_TRANS_ID |
| `SHIPMENT_ID` | [`SHIPMENT`](13-sevkiyat.md#shipment) | matches SHIPMENT_ID |
| `RECEIPT_ID` | [`SHIPMENT_RECEIPT`](13-sevkiyat.md#shipment_receipt) | matches RECEIPT_ID |
| `WORK_EFFORT_ID` | [`WORK_EFFORT`](19-is.md#work_effort) | matches WORK_EFFORT_ID |

## ACCTG_TRANS_TYPE

Accounting transaction types

**Primary key:** `ACCTG_TRANS_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ACCTG_TRANS_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## ACCTG_TRANS_ENTRY

Accounting entries (debit, credit)

**Primary key:** `ACCTG_TRANS_ID + ACCTG_TRANS_ENTRY_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ACCTG_TRANS_ID` | varchar | 20 | Accounting transaction |
| `ACCTG_TRANS_ENTRY_SEQ_ID` | varchar | 20 | Entry line number |
| `ACCTG_TRANS_ENTRY_TYPE_ID` | varchar | 20 | Accounting transaction entry type |
| `DESCRIPTION` | varchar | 255 | Description |
| `VOUCHER_REF` | varchar | 60 | Voucher reference |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `THEIR_PARTY_ID` | varchar | 20 | ID used by the other party |
| `PRODUCT_ID` | varchar | 20 | Product |
| `THEIR_PRODUCT_ID` | varchar | 20 | Product ID of the other party |
| `INVENTORY_ITEM_ID` | varchar | 20 | Inventory item |
| `GL_ACCOUNT_TYPE_ID` | varchar | 20 | Ledger account type |
| `GL_ACCOUNT_ID` | varchar | 20 | Ledger account |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Organization (company whose books are kept) |
| `AMOUNT` | numeric | 18,2 | Amount (accounting currency) |
| `CURRENCY_UOM_ID` | varchar | 20 | Currency |
| `ORIG_AMOUNT` | numeric | 18,2 | Amount in the original currency |
| `ORIG_CURRENCY_UOM_ID` | varchar | 20 | Original currency |
| `DEBIT_CREDIT_FLAG` | char | 1 | Debit or credit (`D` debit, `C` credit) |
| `DUE_DATE` | date |  | Due date |
| `GROUP_ID` | varchar | 20 | Group ID |
| `TAX_ID` | varchar | 20 | Tax ID |
| `RECONCILE_STATUS_ID` | varchar | 20 | Reconciliation status |
| `SETTLEMENT_TERM_ID` | varchar | 20 | Settlement term |
| `IS_SUMMARY` | char | 1 | Summary entry? (`Y`, `N`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ACCTG_TRANS_ENTRY_TYPE_ID` | [`ACCTG_TRANS_ENTRY_TYPE`](#acctg_trans_entry_type) | matches ACCTG_TRANS_ENTRY_TYPE_ID |
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `ORIG_CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `ACCTG_TRANS_ID` | [`ACCTG_TRANS`](#acctg_trans) | matches ACCTG_TRANS_ID |
| `INVENTORY_ITEM_ID` | [`INVENTORY_ITEM`](08-stok.md#inventory_item) | matches INVENTORY_ITEM_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |
| `GL_ACCOUNT_TYPE_ID` | [`GL_ACCOUNT_TYPE`](#gl_account_type) | matches GL_ACCOUNT_TYPE_ID |
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](#gl_account) | matches GL_ACCOUNT_ID |
| `ORGANIZATION_PARTY_ID` | [`GL_ACCOUNT_ORGANIZATION`](#gl_account_organization) | GL_ACCOUNT_ID, ORGANIZATION_PARTY_ID match together |
| `RECONCILE_STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `SETTLEMENT_TERM_ID` | [`SETTLEMENT_TERM`](#settlement_term) | matches SETTLEMENT_TERM_ID |

## ACCTG_TRANS_ENTRY_TYPE

Accounting entry types

**Primary key:** `ACCTG_TRANS_ENTRY_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ACCTG_TRANS_ENTRY_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## ACCTG_TRANS_ATTRIBUTE

Attributes of accounting transactions

**Primary key:** `ACCTG_TRANS_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ACCTG_TRANS_ID` | varchar | 20 | Accounting transaction |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |
| `ATTR_DESCRIPTION` | varchar | 255 | Attribute description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ACCTG_TRANS_ID` | [`ACCTG_TRANS`](#acctg_trans) | matches ACCTG_TRANS_ID |

## ACCTG_TRANS_TYPE_ATTR

Attributes of accounting transaction types

**Primary key:** `ACCTG_TRANS_TYPE_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ACCTG_TRANS_TYPE_ID` | varchar | 20 | Accounting transaction type |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ACCTG_TRANS_TYPE_ID` | [`ACCTG_TRANS_TYPE`](#acctg_trans_type) | matches ACCTG_TRANS_TYPE_ID |

## GL_ACCOUNT

Chart of accounts

**Primary key:** `GL_ACCOUNT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GL_ACCOUNT_ID` | varchar | 20 | Record ID (primary key) |
| `GL_ACCOUNT_TYPE_ID` | varchar | 20 | Ledger account type |
| `GL_ACCOUNT_CLASS_ID` | varchar | 20 | Ledger account class |
| `GL_RESOURCE_TYPE_ID` | varchar | 20 | Ledger resource type |
| `GL_XBRL_CLASS_ID` | varchar | 20 | Ledger xbrl class |
| `PARENT_GL_ACCOUNT_ID` | varchar | 20 | Parent account |
| `ACCOUNT_CODE` | varchar | 100 | Account code |
| `ACCOUNT_NAME` | varchar | 100 | Account name |
| `DESCRIPTION` | varchar | 255 | Description |
| `PRODUCT_ID` | varchar | 20 | Product |
| `EXTERNAL_ID` | varchar | 20 | ID in an external system |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `GL_ACCOUNT_TYPE_ID` | [`GL_ACCOUNT_TYPE`](#gl_account_type) | matches GL_ACCOUNT_TYPE_ID |
| `GL_ACCOUNT_CLASS_ID` | [`GL_ACCOUNT_CLASS`](#gl_account_class) | matches GL_ACCOUNT_CLASS_ID |
| `GL_RESOURCE_TYPE_ID` | [`GL_RESOURCE_TYPE`](#gl_resource_type) | matches GL_RESOURCE_TYPE_ID |
| `GL_XBRL_CLASS_ID` | [`GL_XBRL_CLASS`](#gl_xbrl_class) | matches GL_XBRL_CLASS_ID |

## GL_ACCOUNT_TYPE

Ledger account types

**Primary key:** `GL_ACCOUNT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GL_ACCOUNT_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## GL_ACCOUNT_ROLE

Parties of ledger account records and their roles

**Primary key:** `GL_ACCOUNT_ID + PARTY_ID + ROLE_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GL_ACCOUNT_ID` | varchar | 20 | Ledger account |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](#gl_account) | matches GL_ACCOUNT_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |

## GL_ACCOUNT_CLASS

Account classes (asset, liability, revenue, expense)

**Primary key:** `GL_ACCOUNT_CLASS_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GL_ACCOUNT_CLASS_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_CLASS_ID` | varchar | 20 | Parent class |
| `DESCRIPTION` | varchar | 255 | Description |
| `IS_ASSET_CLASS` | char | 1 | Asset class? (`Y`, `N`) |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |

## GL_ACCOUNT_ORGANIZATION

Accounts used by an organization

**Primary key:** `GL_ACCOUNT_ID + ORGANIZATION_PARTY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GL_ACCOUNT_ID` | varchar | 20 | Ledger account |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Organization (company whose books are kept) |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](#gl_account) | matches GL_ACCOUNT_ID |
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | ORGANIZATION_PARTY_ID, ROLE_TYPE_ID match together |

## GL_ACCOUNT_HISTORY

Period totals of accounts

**Primary key:** `GL_ACCOUNT_ID + ORGANIZATION_PARTY_ID + CUSTOM_TIME_PERIOD_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GL_ACCOUNT_ID` | varchar | 20 | Ledger account |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Organization (company whose books are kept) |
| `CUSTOM_TIME_PERIOD_ID` | varchar | 20 | Custom time period |
| `OPENING_BALANCE` | numeric | 18,2 | Opening balance |
| `POSTED_DEBITS` | numeric | 18,2 | Posted debits |
| `POSTED_CREDITS` | numeric | 18,2 | Posted credits |
| `ENDING_BALANCE` | numeric | 18,2 | Ending balance |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](#gl_account) | matches GL_ACCOUNT_ID |
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `CUSTOM_TIME_PERIOD_ID` | [`CUSTOM_TIME_PERIOD`](23-ortak.md#custom_time_period) | matches CUSTOM_TIME_PERIOD_ID |

## GL_ACCOUNT_GROUP

Account groups

**Primary key:** `GL_ACCOUNT_GROUP_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GL_ACCOUNT_GROUP_ID` | varchar | 20 | Record ID (primary key) |
| `GL_ACCOUNT_GROUP_TYPE_ID` | varchar | 20 | Ledger account group type |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `GL_ACCOUNT_GROUP_TYPE_ID` | [`GL_ACCOUNT_GROUP_TYPE`](#gl_account_group_type) | matches GL_ACCOUNT_GROUP_TYPE_ID |

## GL_ACCOUNT_GROUP_TYPE

Ledger account group types

**Primary key:** `GL_ACCOUNT_GROUP_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GL_ACCOUNT_GROUP_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## GL_ACCOUNT_GROUP_MEMBER

Accounts in a group

**Primary key:** `GL_ACCOUNT_ID + GL_ACCOUNT_GROUP_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GL_ACCOUNT_ID` | varchar | 20 | Ledger account |
| `GL_ACCOUNT_GROUP_TYPE_ID` | varchar | 20 | Ledger account group type |
| `GL_ACCOUNT_GROUP_ID` | varchar | 20 | Ledger account group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](#gl_account) | matches GL_ACCOUNT_ID |
| `GL_ACCOUNT_GROUP_ID` | [`GL_ACCOUNT_GROUP`](#gl_account_group) | matches GL_ACCOUNT_GROUP_ID |
| `GL_ACCOUNT_GROUP_TYPE_ID` | [`GL_ACCOUNT_GROUP_TYPE`](#gl_account_group_type) | matches GL_ACCOUNT_GROUP_TYPE_ID |

## GL_ACCOUNT_TYPE_DEFAULT

Default account of an account type

**Primary key:** `GL_ACCOUNT_TYPE_ID + ORGANIZATION_PARTY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GL_ACCOUNT_TYPE_ID` | varchar | 20 | Ledger account type |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Organization (company whose books are kept) |
| `GL_ACCOUNT_ID` | varchar | 20 | Ledger account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `GL_ACCOUNT_TYPE_ID` | [`GL_ACCOUNT_TYPE`](#gl_account_type) | matches GL_ACCOUNT_TYPE_ID |
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](#gl_account) | matches GL_ACCOUNT_ID |

## GL_ACCOUNT_CATEGORY

Account categories (cost centers)

**Primary key:** `GL_ACCOUNT_CATEGORY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GL_ACCOUNT_CATEGORY_ID` | varchar | 20 | Record ID (primary key) |
| `GL_ACCOUNT_CATEGORY_TYPE_ID` | varchar | 20 | Ledger account category type |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `GL_ACCOUNT_CATEGORY_TYPE_ID` | [`GL_ACCOUNT_CATEGORY_TYPE`](#gl_account_category_type) | matches GL_ACCOUNT_CATEGORY_TYPE_ID |

## GL_ACCOUNT_CATEGORY_TYPE

Ledger account category types

**Primary key:** `GL_ACCOUNT_CATEGORY_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GL_ACCOUNT_CATEGORY_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## GL_ACCOUNT_CATEGORY_MEMBER

Accounts in a category and their shares

**Primary key:** `GL_ACCOUNT_ID + GL_ACCOUNT_CATEGORY_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GL_ACCOUNT_ID` | varchar | 20 | Ledger account |
| `GL_ACCOUNT_CATEGORY_ID` | varchar | 20 | Ledger account category |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `AMOUNT_PERCENTAGE` | numeric | 18,6 | Amount percentage |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](#gl_account) | matches GL_ACCOUNT_ID |
| `GL_ACCOUNT_CATEGORY_ID` | [`GL_ACCOUNT_CATEGORY`](#gl_account_category) | matches GL_ACCOUNT_CATEGORY_ID |

## GL_BUDGET_XREF

Mapping of ledger accounts to budget items

**Primary key:** `GL_ACCOUNT_ID + BUDGET_ITEM_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GL_ACCOUNT_ID` | varchar | 20 | Ledger account |
| `BUDGET_ITEM_TYPE_ID` | varchar | 20 | Budget item type |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `ALLOCATION_PERCENTAGE` | numeric | 18,6 | Allocation percentage |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](#gl_account) | matches GL_ACCOUNT_ID |
| `BUDGET_ITEM_TYPE_ID` | [`BUDGET_ITEM_TYPE`](#budget_item_type) | matches BUDGET_ITEM_TYPE_ID |

## GL_FISCAL_TYPE

Fiscal types (actual, budget)

**Primary key:** `GL_FISCAL_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GL_FISCAL_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## GL_JOURNAL

Journals

**Primary key:** `GL_JOURNAL_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GL_JOURNAL_ID` | varchar | 20 | Record ID (primary key) |
| `GL_JOURNAL_NAME` | varchar | 100 | Journal name |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Organization (company whose books are kept) |
| `IS_POSTED` | char | 1 | Posted? (`Y`, `N`) |
| `POSTED_DATE` | timestamptz |  | Posted date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |

## GL_RECONCILIATION

Account reconciliations

**Primary key:** `GL_RECONCILIATION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GL_RECONCILIATION_ID` | varchar | 20 | Record ID (primary key) |
| `GL_RECONCILIATION_NAME` | varchar | 100 | Reconciliation name |
| `DESCRIPTION` | varchar | 255 | Description |
| `CREATED_DATE` | timestamptz |  | Creation date |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Created by user |
| `LAST_MODIFIED_DATE` | timestamptz |  | Last modified date |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Last modified by user |
| `GL_ACCOUNT_ID` | varchar | 20 | Ledger account |
| `STATUS_ID` | varchar | 20 | Status code |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Organization (company whose books are kept) |
| `RECONCILED_BALANCE` | numeric | 18,2 | Reconciled balance |
| `OPENING_BALANCE` | numeric | 18,2 | Opening balance |
| `RECONCILED_DATE` | timestamptz |  | Reconciled date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](#gl_account) | matches GL_ACCOUNT_ID |
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |

## GL_RECONCILIATION_ENTRY

Accounting entries in a reconciliation

**Primary key:** `GL_RECONCILIATION_ID + ACCTG_TRANS_ID + ACCTG_TRANS_ENTRY_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GL_RECONCILIATION_ID` | varchar | 20 | Ledger reconciliation |
| `ACCTG_TRANS_ID` | varchar | 20 | Accounting transaction |
| `ACCTG_TRANS_ENTRY_SEQ_ID` | varchar | 20 | Entry line number |
| `RECONCILED_AMOUNT` | numeric | 18,2 | Reconciled amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `GL_RECONCILIATION_ID` | [`GL_RECONCILIATION`](#gl_reconciliation) | matches GL_RECONCILIATION_ID |
| `ACCTG_TRANS_ENTRY_SEQ_ID` | [`ACCTG_TRANS_ENTRY`](#acctg_trans_entry) | ACCTG_TRANS_ID, ACCTG_TRANS_ENTRY_SEQ_ID match together |
| `ACCTG_TRANS_ID` | [`ACCTG_TRANS`](#acctg_trans) | matches ACCTG_TRANS_ID |

## GL_RESOURCE_TYPE

Account resource types

**Primary key:** `GL_RESOURCE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GL_RESOURCE_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## GL_XBRL_CLASS

XBRL classes

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `GL_XBRL_CLASS_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GL_XBRL_CLASS_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## PARTY_ACCTG_PREFERENCE

Accounting preferences of an organization

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PARTY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Party |
| `FISCAL_YEAR_START_MONTH` | numeric | 20,0 | Month the fiscal year starts |
| `FISCAL_YEAR_START_DAY` | numeric | 20,0 | Day the fiscal year starts |
| `COGS_METHOD_ID` | varchar | 20 | Cost of goods sold method |
| `BASE_CURRENCY_UOM_ID` | varchar | 20 | Base currency |
| `INVOICE_ID_PREFIX` | varchar | 10 | Invoice number prefix |
| `LAST_INVOICE_NUMBER` | numeric | 20,0 | Last invoice number |
| `QUOTE_ID_PREFIX` | varchar | 10 | Quotation number prefix |
| `LAST_QUOTE_NUMBER` | numeric | 20,0 | Last quotation number |
| `ORDER_ID_PREFIX` | varchar | 10 | Order number prefix |
| `LAST_ORDER_NUMBER` | numeric | 20,0 | Last order number |
| `REFUND_PAYMENT_METHOD_ID` | varchar | 20 | Refund payment method |
| `ERROR_GL_JOURNAL_ID` | varchar | 20 | Journal for erroneous transactions |
| `ENABLE_ACCOUNTING` | char | 1 | Accounting enabled? (`Y`, `N`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `COGS_METHOD_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | matches ENUM_ID |
| `BASE_CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `REFUND_PAYMENT_METHOD_ID` | [`PAYMENT_METHOD`](15-odeme.md#payment_method) | matches PAYMENT_METHOD_ID |
| `ERROR_GL_JOURNAL_ID` | [`GL_JOURNAL`](#gl_journal) | matches GL_JOURNAL_ID |

## PARTY_PREF_DOC_TYPE_TPL

Document templates of an organization

**Primary key:** `PARTY_PREF_DOC_TYPE_TPL_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_PREF_DOC_TYPE_TPL_ID` | varchar | 20 | Record ID (primary key) |
| `PARTY_ID` | varchar | 20 | Party |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `INVOICE_TYPE_ID` | varchar | 20 | Invoice type |
| `ORDER_TYPE_ID` | varchar | 20 | Order type |
| `QUOTE_TYPE_ID` | varchar | 20 | Quote type |
| `CUSTOM_SCREEN_ID` | varchar | 20 | Custom screen |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `PARTY_ID` | [`PARTY_ACCTG_PREFERENCE`](#party_acctg_preference) | matches PARTY_ID |
| `INVOICE_TYPE_ID` | [`INVOICE_TYPE`](14-fatura.md#invoice_type) | matches INVOICE_TYPE_ID |
| `QUOTE_TYPE_ID` | [`QUOTE_TYPE`](11-teklif.md#quote_type) | matches QUOTE_TYPE_ID |
| `ORDER_TYPE_ID` | [`ORDER_TYPE`](10-siparis.md#order_type) | matches ORDER_TYPE_ID |

## PARTY_GL_ACCOUNT

Ledger accounts of parties

**Primary key:** `ORGANIZATION_PARTY_ID + PARTY_ID + ROLE_TYPE_ID + GL_ACCOUNT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Organization (company whose books are kept) |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `GL_ACCOUNT_TYPE_ID` | varchar | 20 | Ledger account type |
| `GL_ACCOUNT_ID` | varchar | 20 | Ledger account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |
| `GL_ACCOUNT_TYPE_ID` | [`GL_ACCOUNT_TYPE`](#gl_account_type) | matches GL_ACCOUNT_TYPE_ID |
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](#gl_account) | matches GL_ACCOUNT_ID |

## PRODUCT_AVERAGE_COST

Average cost of a product

**Primary key:** `PRODUCT_AVERAGE_COST_TYPE_ID + ORGANIZATION_PARTY_ID + PRODUCT_ID + FACILITY_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_AVERAGE_COST_TYPE_ID` | varchar | 20 | Type code |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Organization (company whose books are kept) |
| `PRODUCT_ID` | varchar | 20 | Product |
| `FACILITY_ID` | varchar | 20 | Facility |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `AVERAGE_COST` | numeric | 18,6 | Average cost |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_AVERAGE_COST_TYPE_ID` | [`PRODUCT_AVERAGE_COST_TYPE`](#product_average_cost_type) | matches PRODUCT_AVERAGE_COST_TYPE_ID |
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | matches FACILITY_ID |

## SETTLEMENT_TERM

Settlement terms

**Primary key:** `SETTLEMENT_TERM_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SETTLEMENT_TERM_ID` | varchar | 20 | Record ID (primary key) |
| `TERM_NAME` | varchar | 100 | Term name |
| `TERM_VALUE` | numeric | 20,0 | Value of the term |
| `UOM_ID` | varchar | 20 | Unit of measure |

## VARIANCE_REASON_GL_ACCOUNT

Ledger account of a variance reason

**Primary key:** `VARIANCE_REASON_ID + ORGANIZATION_PARTY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `VARIANCE_REASON_ID` | varchar | 20 | Variance reason |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Organization (company whose books are kept) |
| `GL_ACCOUNT_ID` | varchar | 20 | Ledger account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VARIANCE_REASON_ID` | [`VARIANCE_REASON`](08-stok.md#variance_reason) | matches VARIANCE_REASON_ID |
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](#gl_account) | matches GL_ACCOUNT_ID |

## BUDGET

Budgets

**Primary key:** `BUDGET_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BUDGET_ID` | varchar | 20 | Record ID (primary key) |
| `BUDGET_TYPE_ID` | varchar | 20 | Budget type |
| `CUSTOM_TIME_PERIOD_ID` | varchar | 20 | Custom time period |
| `COMMENTS` | varchar | 255 | Comments |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BUDGET_TYPE_ID` | [`BUDGET_TYPE`](#budget_type) | matches BUDGET_TYPE_ID |
| `CUSTOM_TIME_PERIOD_ID` | [`CUSTOM_TIME_PERIOD`](23-ortak.md#custom_time_period) | matches CUSTOM_TIME_PERIOD_ID |

## BUDGET_TYPE_ATTR

Attributes of budget types

**Primary key:** `BUDGET_TYPE_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BUDGET_TYPE_ID` | varchar | 20 | Budget type |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BUDGET_TYPE_ID` | [`BUDGET_TYPE`](#budget_type) | matches BUDGET_TYPE_ID |

## BUDGET_TYPE

Budget types

**Primary key:** `BUDGET_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BUDGET_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## BUDGET_STATUS

Budget status history

**Primary key:** `BUDGET_ID + STATUS_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BUDGET_ID` | varchar | 20 | Budget |
| `STATUS_ID` | varchar | 20 | Status code |
| `STATUS_DATE` | timestamptz |  | Status date |
| `COMMENTS` | varchar | 255 | Comments |
| `CHANGE_BY_USER_LOGIN_ID` | varchar | 255 | Changed by user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BUDGET_ID` | [`BUDGET`](#budget) | matches BUDGET_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `CHANGE_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |

## BUDGET_ROLE

Parties of budget records and their roles

**Primary key:** `BUDGET_ID + PARTY_ID + ROLE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BUDGET_ID` | varchar | 20 | Budget |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BUDGET_ID` | [`BUDGET`](#budget) | matches BUDGET_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |

## BUDGET_ATTRIBUTE

Attributes of budget records

**Primary key:** `BUDGET_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BUDGET_ID` | varchar | 20 | Budget |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |
| `ATTR_DESCRIPTION` | varchar | 255 | Attribute description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BUDGET_ID` | [`BUDGET`](#budget) | matches BUDGET_ID |

## BUDGET_ITEM

Budget items

**Primary key:** `BUDGET_ID + BUDGET_ITEM_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BUDGET_ID` | varchar | 20 | Budget |
| `BUDGET_ITEM_SEQ_ID` | varchar | 20 | Budget item number |
| `BUDGET_ITEM_TYPE_ID` | varchar | 20 | Budget item type |
| `AMOUNT` | numeric | 18,2 | Amount |
| `PURPOSE` | varchar | 255 | Purpose |
| `JUSTIFICATION` | varchar | 255 | Justification |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BUDGET_ID` | [`BUDGET`](#budget) | matches BUDGET_ID |
| `BUDGET_ITEM_TYPE_ID` | [`BUDGET_ITEM_TYPE`](#budget_item_type) | matches BUDGET_ITEM_TYPE_ID |

## BUDGET_ITEM_TYPE_ATTR

Attributes of budget item types

**Primary key:** `BUDGET_ITEM_TYPE_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BUDGET_ITEM_TYPE_ID` | varchar | 20 | Budget item type |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BUDGET_ITEM_TYPE_ID` | [`BUDGET_ITEM_TYPE`](#budget_item_type) | matches BUDGET_ITEM_TYPE_ID |

## BUDGET_ITEM_TYPE

Budget item types

**Primary key:** `BUDGET_ITEM_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BUDGET_ITEM_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## BUDGET_ITEM_ATTRIBUTE

Attributes of budget item records

**Primary key:** `BUDGET_ID + BUDGET_ITEM_SEQ_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BUDGET_ID` | varchar | 20 | Budget |
| `BUDGET_ITEM_SEQ_ID` | varchar | 20 | Budget item number |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |
| `ATTR_DESCRIPTION` | varchar | 255 | Attribute description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BUDGET_ITEM_SEQ_ID` | [`BUDGET_ITEM`](#budget_item) | BUDGET_ID, BUDGET_ITEM_SEQ_ID match together |

## BUDGET_REVIEW

Budget reviews

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BUDGET_ID + BUDGET_REVIEW_ID + PARTY_ID + BUDGET_REVIEW_RESULT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BUDGET_ID` | varchar | 20 | Budget |
| `PARTY_ID` | varchar | 20 | Party |
| `BUDGET_REVIEW_RESULT_TYPE_ID` | varchar | 20 | Type code |
| `REVIEW_DATE` | timestamptz |  | Review date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BUDGET_ID` | [`BUDGET`](#budget) | matches BUDGET_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `BUDGET_REVIEW_RESULT_TYPE_ID` | [`BUDGET_REVIEW_RESULT_TYPE`](#budget_review_result_type) | matches BUDGET_REVIEW_RESULT_TYPE_ID |

## BUDGET_REVISION

Budget revisions

**Primary key:** `BUDGET_ID + REVISION_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BUDGET_ID` | varchar | 20 | Budget |
| `REVISION_SEQ_ID` | varchar | 20 | Revision number |
| `DATE_REVISED` | timestamptz |  | Revision date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BUDGET_ID` | [`BUDGET`](#budget) | matches BUDGET_ID |

## BUDGET_REVISION_IMPACT

Impact of a revision on budget items

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BUDGET_ID + BUDGET_ITEM_SEQ_ID + REVISION_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BUDGET_ID` | varchar | 20 | Budget |
| `BUDGET_ITEM_SEQ_ID` | varchar | 20 | Budget item number |
| `REVISION_SEQ_ID` | varchar | 20 | Revision number |
| `REVISED_AMOUNT` | numeric | 18,2 | Revised amount |
| `REVISION_REASON` | varchar | 255 | Revision reason |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BUDGET_ID` | [`BUDGET`](#budget) | matches BUDGET_ID |
| `BUDGET_ITEM_SEQ_ID` | [`BUDGET_ITEM`](#budget_item) | BUDGET_ID, BUDGET_ITEM_SEQ_ID match together |
| `REVISION_SEQ_ID` | [`BUDGET_REVISION`](#budget_revision) | BUDGET_ID, REVISION_SEQ_ID match together |

## BUDGET_SCENARIO

Budget scenarios

**Primary key:** `BUDGET_SCENARIO_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BUDGET_SCENARIO_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## BUDGET_SCENARIO_APPLICATION

Scenarios applied to a budget

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BUDGET_SCENARIO_APPLIC_ID + BUDGET_SCENARIO_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BUDGET_SCENARIO_ID` | varchar | 20 | Budget scenario |
| `BUDGET_ID` | varchar | 20 | Budget |
| `BUDGET_ITEM_SEQ_ID` | varchar | 20 | Budget item number |
| `AMOUNT_CHANGE` | numeric | 18,2 | Amount change |
| `PERCENTAGE_CHANGE` | numeric | 18,6 | Percentage change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BUDGET_SCENARIO_ID` | [`BUDGET_SCENARIO`](#budget_scenario) | matches BUDGET_SCENARIO_ID |
| `BUDGET_ID` | [`BUDGET`](#budget) | matches BUDGET_ID |
| `BUDGET_ITEM_SEQ_ID` | [`BUDGET_ITEM`](#budget_item) | BUDGET_ID, BUDGET_ITEM_SEQ_ID match together |

## BUDGET_SCENARIO_RULE

Scenario rules

**Primary key:** `BUDGET_SCENARIO_ID + BUDGET_ITEM_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BUDGET_SCENARIO_ID` | varchar | 20 | Budget scenario |
| `BUDGET_ITEM_TYPE_ID` | varchar | 20 | Budget item type |
| `AMOUNT_CHANGE` | numeric | 18,2 | Amount change |
| `PERCENTAGE_CHANGE` | numeric | 18,6 | Percentage change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BUDGET_SCENARIO_ID` | [`BUDGET_SCENARIO`](#budget_scenario) | matches BUDGET_SCENARIO_ID |
| `BUDGET_ITEM_TYPE_ID` | [`BUDGET_ITEM_TYPE`](#budget_item_type) | matches BUDGET_ITEM_TYPE_ID |

## BUDGET_REVIEW_RESULT_TYPE

Budget review result types

**Primary key:** `BUDGET_REVIEW_RESULT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BUDGET_REVIEW_RESULT_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |
| `COMMENTS` | varchar | 255 | Comments |

## PRODUCT_AVERAGE_COST_TYPE

Average cost types

**Primary key:** `PRODUCT_AVERAGE_COST_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_AVERAGE_COST_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |
