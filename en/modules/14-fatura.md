# Invoices and Taxes

[← Home](../README.md) · [Türkçe](../../moduller/14-fatura.md) · 31 tables

| Table | Description |
|---|---|
| [`INVOICE`](#invoice) | Invoices (sales and purchase) |
| [`INVOICE_NOTE`](#invoice_note) | Invoice notes |
| [`INVOICE_TYPE_ATTR`](#invoice_type_attr) | Attributes of invoice types |
| [`INVOICE_TYPE`](#invoice_type) | Invoice types |
| [`INVOICE_STATUS`](#invoice_status) | Invoice status history |
| [`INVOICE_ROLE`](#invoice_role) | Parties of invoice records and their roles |
| [`INVOICE_CONTENT_TYPE`](#invoice_content_type) | Invoice content types |
| [`INVOICE_CONTENT`](#invoice_content) | Content linked to invoice records (documents, images, text) |
| [`INVOICE_ATTRIBUTE`](#invoice_attribute) | Attributes of invoice records |
| [`INVOICE_ITEM`](#invoice_item) | Invoice lines |
| [`INVOICE_ITEM_ASSOC`](#invoice_item_assoc) | Linked invoice lines |
| [`INVOICE_ITEM_TYPE_GL_ACCOUNT`](#invoice_item_type_gl_account) | Ledger account of an invoice line type |
| [`INVOICE_ITEM_TYPE_MAP`](#invoice_item_type_map) | Mapping of line types by invoice type |
| [`INVOICE_CONTACT_MECH`](#invoice_contact_mech) | Addresses and contact details of an invoice |
| [`INVOICE_TERM`](#invoice_term) | Invoice terms (payment due date) |
| [`INVOICE_TERM_ATTRIBUTE`](#invoice_term_attribute) | Attributes of invoice term records |
| [`TAX_AUTHORITY`](#tax_authority) | Tax authorities and tax regions |
| [`TAX_AUTHORITY_ASSOC`](#tax_authority_assoc) | Relations between tax authorities |
| [`TAX_AUTHORITY_CATEGORY`](#tax_authority_category) | Taxable categories of a tax authority |
| [`TAX_AUTHORITY_GL_ACCOUNT`](#tax_authority_gl_account) | Ledger account of a tax authority |
| [`TAX_AUTHORITY_RATE_PRODUCT`](#tax_authority_rate_product) | Tax rates |
| [`TAX_AUTHORITY_RATE_TYPE`](#tax_authority_rate_type) | Tax rate types |
| [`PARTY_TAX_AUTH_INFO`](#party_tax_auth_info) | Tax numbers and exemptions of parties |
| [`RATE_TYPE`](#rate_type) | Rate types (hourly, daily) |
| [`RATE_AMOUNT`](#rate_amount) | Rate amounts |
| [`PARTY_RATE_NEW`](#party_rate_new) | Rate types of a party |
| [`INVOICE_ITEM_ASSOC_TYPE`](#invoice_item_assoc_type) | Invoice line association types |
| [`INVOICE_ITEM_ATTRIBUTE`](#invoice_item_attribute) | Attributes of invoice lines |
| [`INVOICE_ITEM_TYPE`](#invoice_item_type) | Invoice line types |
| [`INVOICE_ITEM_TYPE_ATTR`](#invoice_item_type_attr) | Attributes of invoice line types |
| [`TAX_AUTHORITY_ASSOC_TYPE`](#tax_authority_assoc_type) | Tax authority association types |

## INVOICE

Invoices (sales and purchase)

**Primary key:** `INVOICE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVOICE_ID` | varchar | 20 | Record ID (primary key) |
| `INVOICE_TYPE_ID` | varchar | 20 | Invoice type |
| `PARTY_ID_FROM` | varchar | 20 | Party issuing the invoice |
| `PARTY_ID` | varchar | 20 | Party receiving the invoice |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `STATUS_ID` | varchar | 20 | Status code |
| `BILLING_ACCOUNT_ID` | varchar | 20 | Billing account |
| `CONTACT_MECH_ID` | varchar | 20 | Contact detail |
| `INVOICE_DATE` | timestamptz |  | Invoice date |
| `DUE_DATE` | timestamptz |  | Due date |
| `PAID_DATE` | timestamptz |  | Paid date |
| `INVOICE_MESSAGE` | varchar | 255 | Invoice message |
| `REFERENCE_NUMBER` | varchar | 60 | Reference number |
| `DESCRIPTION` | varchar | 255 | Description |
| `CURRENCY_UOM_ID` | varchar | 20 | Currency |
| `RECURRENCE_INFO_ID` | varchar | 20 | Recurrence info |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOICE_TYPE_ID` | [`INVOICE_TYPE`](#invoice_type) | matches INVOICE_TYPE_ID |
| `PARTY_ID_FROM` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `BILLING_ACCOUNT_ID` | [`BILLING_ACCOUNT`](15-odeme.md#billing_account) | matches BILLING_ACCOUNT_ID |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | matches CONTACT_MECH_ID |
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `RECURRENCE_INFO_ID` | [`RECURRENCE_INFO`](24-sistem.md#recurrence_info) | matches RECURRENCE_INFO_ID |

## INVOICE_NOTE

Invoice notes

**Primary key:** `INVOICE_ID + NOTE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVOICE_ID` | varchar | 20 | Invoice |
| `NOTE_ID` | varchar | 20 | Note data |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOICE_ID` | [`INVOICE`](#invoice) | matches INVOICE_ID |
| `NOTE_ID` | [`NOTE_DATA`](23-ortak.md#note_data) | matches NOTE_ID |

## INVOICE_TYPE_ATTR

Attributes of invoice types

**Primary key:** `INVOICE_TYPE_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVOICE_TYPE_ID` | varchar | 20 | Invoice type |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOICE_TYPE_ID` | [`INVOICE_TYPE`](#invoice_type) | matches INVOICE_TYPE_ID |

## INVOICE_TYPE

Invoice types

**Primary key:** `INVOICE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVOICE_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## INVOICE_STATUS

Invoice status history

**Primary key:** `STATUS_ID + INVOICE_ID + STATUS_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `STATUS_ID` | varchar | 20 | Status code |
| `INVOICE_ID` | varchar | 20 | Invoice |
| `STATUS_DATE` | timestamptz |  | Status date |
| `CHANGE_BY_USER_LOGIN_ID` | varchar | 255 | Changed by user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `INVOICE_ID` | [`INVOICE`](#invoice) | matches INVOICE_ID |
| `CHANGE_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |

## INVOICE_ROLE

Parties of invoice records and their roles

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `INVOICE_ID + PARTY_ID + ROLE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVOICE_ID` | varchar | 20 | Invoice |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `PERCENTAGE` | numeric | 18,6 | Percentage |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOICE_ID` | [`INVOICE`](#invoice) | matches INVOICE_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |

## INVOICE_CONTENT_TYPE

Invoice content types

**Primary key:** `INVOICE_CONTENT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVOICE_CONTENT_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## INVOICE_CONTENT

Content linked to invoice records (documents, images, text)

**Primary key:** `CONTENT_ID + INVOICE_ID + INVOICE_CONTENT_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTENT_ID` | varchar | 20 | Content |
| `INVOICE_ID` | varchar | 20 | Invoice |
| `INVOICE_CONTENT_TYPE_ID` | varchar | 20 | Invoice content type |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOICE_ID` | [`INVOICE`](#invoice) | matches INVOICE_ID |
| `CONTENT_ID` | [`CONTENT`](22-icerik.md#content) | matches CONTENT_ID |
| `INVOICE_CONTENT_TYPE_ID` | [`INVOICE_CONTENT_TYPE`](#invoice_content_type) | matches INVOICE_CONTENT_TYPE_ID |

## INVOICE_ATTRIBUTE

Attributes of invoice records

**Primary key:** `INVOICE_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVOICE_ID` | varchar | 20 | Invoice |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |
| `ATTR_DESCRIPTION` | varchar | 255 | Attribute description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOICE_ID` | [`INVOICE`](#invoice) | matches INVOICE_ID |

## INVOICE_ITEM

Invoice lines

**Primary key:** `INVOICE_ID + INVOICE_ITEM_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVOICE_ID` | varchar | 20 | Invoice |
| `INVOICE_ITEM_SEQ_ID` | varchar | 20 | Invoice line number |
| `INVOICE_ITEM_TYPE_ID` | varchar | 20 | Invoice item type |
| `OVERRIDE_GL_ACCOUNT_ID` | varchar | 20 | Overriding ledger account |
| `OVERRIDE_ORG_PARTY_ID` | varchar | 20 | Organization bearing the promotion |
| `INVENTORY_ITEM_ID` | varchar | 20 | Inventory item |
| `PRODUCT_ID` | varchar | 20 | Product |
| `PRODUCT_FEATURE_ID` | varchar | 20 | Product feature |
| `PARENT_INVOICE_ID` | varchar | 20 | Parent invoice |
| `PARENT_INVOICE_ITEM_SEQ_ID` | varchar | 20 | Parent invoice line |
| `UOM_ID` | varchar | 20 | Unit of measure |
| `TAXABLE_FLAG` | char | 1 | Taxable? (`Y`, `N`) |
| `QUANTITY` | numeric | 18,6 | Quantity |
| `AMOUNT` | numeric | 18,3 | Amount per unit (multiply by `QUANTITY` for the line amount) |
| `DESCRIPTION` | varchar | 255 | Description |
| `TAX_AUTH_PARTY_ID` | varchar | 20 | Tax authority party |
| `TAX_AUTH_GEO_ID` | varchar | 20 | Tax authority region |
| `TAX_AUTHORITY_RATE_SEQ_ID` | varchar | 20 | Tax rate number |
| `SALES_OPPORTUNITY_ID` | varchar | 20 | Sales opportunity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOICE_ITEM_TYPE_ID` | [`INVOICE_ITEM_TYPE`](#invoice_item_type) | matches INVOICE_ITEM_TYPE_ID |
| `INVOICE_ID` | [`INVOICE`](#invoice) | matches INVOICE_ID |
| `INVENTORY_ITEM_ID` | [`INVENTORY_ITEM`](08-stok.md#inventory_item) | matches INVENTORY_ITEM_ID |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `PRODUCT_FEATURE_ID` | [`PRODUCT_FEATURE`](05-kategori.md#product_feature) | matches PRODUCT_FEATURE_ID |
| `UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `OVERRIDE_GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | matches GL_ACCOUNT_ID |
| `TAX_AUTH_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `TAX_AUTH_GEO_ID` | [`GEO`](23-ortak.md#geo) | matches GEO_ID |
| `TAX_AUTHORITY_RATE_SEQ_ID` | [`TAX_AUTHORITY_RATE_PRODUCT`](#tax_authority_rate_product) | matches TAX_AUTHORITY_RATE_SEQ_ID |
| `OVERRIDE_ORG_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `SALES_OPPORTUNITY_ID` | [`SALES_OPPORTUNITY`](21-pazarlama.md#sales_opportunity) | matches SALES_OPPORTUNITY_ID |

## INVOICE_ITEM_ASSOC

Linked invoice lines

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `INVOICE_ID_FROM + INVOICE_ITEM_SEQ_ID_FROM + INVOICE_ID_TO + INVOICE_ITEM_SEQ_ID_TO + INVOICE_ITEM_ASSOC_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVOICE_ID_FROM` | varchar | 20 | Source invoice |
| `INVOICE_ID_TO` | varchar | 20 | Target invoice |
| `INVOICE_ITEM_ASSOC_TYPE_ID` | varchar | 20 | Type code |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `PARTY_ID_FROM` | varchar | 20 | First party of the relationship |
| `PARTY_ID_TO` | varchar | 20 | Second party of the relationship |
| `QUANTITY` | numeric | 18,6 | Quantity |
| `AMOUNT` | numeric | 18,2 | Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOICE_ITEM_ASSOC_TYPE_ID` | [`INVOICE_ITEM_ASSOC_TYPE`](#invoice_item_assoc_type) | matches INVOICE_ITEM_ASSOC_TYPE_ID |
| `PARTY_ID_FROM` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `PARTY_ID_TO` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |

## INVOICE_ITEM_TYPE_GL_ACCOUNT

Ledger account of an invoice line type

**Primary key:** `INVOICE_ITEM_TYPE_ID + ORGANIZATION_PARTY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVOICE_ITEM_TYPE_ID` | varchar | 20 | Invoice item type |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Organization (company whose books are kept) |
| `GL_ACCOUNT_ID` | varchar | 20 | Ledger account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOICE_ITEM_TYPE_ID` | [`INVOICE_ITEM_TYPE`](#invoice_item_type) | matches INVOICE_ITEM_TYPE_ID |
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | matches GL_ACCOUNT_ID |

## INVOICE_ITEM_TYPE_MAP

Mapping of line types by invoice type

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `INVOICE_ITEM_MAP_KEY + INVOICE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVOICE_TYPE_ID` | varchar | 20 | Invoice type |
| `INVOICE_ITEM_TYPE_ID` | varchar | 20 | Invoice item type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOICE_ITEM_TYPE_ID` | [`INVOICE_ITEM_TYPE`](#invoice_item_type) | matches INVOICE_ITEM_TYPE_ID |
| `INVOICE_TYPE_ID` | [`INVOICE_TYPE`](#invoice_type) | matches INVOICE_TYPE_ID |

## INVOICE_CONTACT_MECH

Addresses and contact details of an invoice

**Primary key:** `INVOICE_ID + CONTACT_MECH_PURPOSE_TYPE_ID + CONTACT_MECH_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVOICE_ID` | varchar | 20 | Invoice |
| `CONTACT_MECH_PURPOSE_TYPE_ID` | varchar | 20 | Contact detail purpose type |
| `CONTACT_MECH_ID` | varchar | 20 | Contact detail |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOICE_ID` | [`INVOICE`](#invoice) | matches INVOICE_ID |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | matches CONTACT_MECH_ID |
| `CONTACT_MECH_PURPOSE_TYPE_ID` | [`CONTACT_MECH_PURPOSE_TYPE`](02-iletisim.md#contact_mech_purpose_type) | matches CONTACT_MECH_PURPOSE_TYPE_ID |

## INVOICE_TERM

Invoice terms (payment due date)

**Primary key:** `INVOICE_TERM_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVOICE_TERM_ID` | varchar | 20 | Record ID (primary key) |
| `TERM_TYPE_ID` | varchar | 20 | Term type |
| `INVOICE_ID` | varchar | 20 | Invoice |
| `INVOICE_ITEM_SEQ_ID` | varchar | 20 | Invoice line number |
| `TERM_VALUE` | numeric | 18,2 | Value of the term |
| `TERM_DAYS` | numeric | 20,0 | Number of days of the term |
| `TEXT_VALUE` | varchar | 255 | Text value |
| `DESCRIPTION` | varchar | 255 | Description |
| `UOM_ID` | varchar | 20 | Unit of measure |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TERM_TYPE_ID` | [`TERM_TYPE`](03-sozlesme.md#term_type) | matches TERM_TYPE_ID |
| `INVOICE_ID` | [`INVOICE`](#invoice) | matches INVOICE_ID |
| `INVOICE_ITEM_SEQ_ID` | [`INVOICE_ITEM`](#invoice_item) | INVOICE_ID, INVOICE_ITEM_SEQ_ID match together |

## INVOICE_TERM_ATTRIBUTE

Attributes of invoice term records

**Primary key:** `INVOICE_TERM_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVOICE_TERM_ID` | varchar | 20 | Invoice term |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |
| `ATTR_DESCRIPTION` | varchar | 255 | Attribute description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOICE_TERM_ID` | [`INVOICE_TERM`](#invoice_term) | matches INVOICE_TERM_ID |

## TAX_AUTHORITY

Tax authorities and tax regions

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `TAX_AUTH_GEO_ID + TAX_AUTH_PARTY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TAX_AUTH_GEO_ID` | varchar | 20 | Tax authority region |
| `TAX_AUTH_PARTY_ID` | varchar | 20 | Tax authority party |
| `INCLUDE_TAX_IN_PRICE` | char | 1 | Tax included in the price? (`Y`, `N`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TAX_AUTH_GEO_ID` | [`GEO`](23-ortak.md#geo) | matches GEO_ID |
| `TAX_AUTH_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |

## TAX_AUTHORITY_ASSOC

Relations between tax authorities

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `TAX_AUTH_GEO_ID + TAX_AUTH_PARTY_ID + TO_TAX_AUTH_GEO_ID + TO_TAX_AUTH_PARTY_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TAX_AUTH_GEO_ID` | varchar | 20 | Tax authority region |
| `TAX_AUTH_PARTY_ID` | varchar | 20 | Tax authority party |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `TAX_AUTHORITY_ASSOC_TYPE_ID` | varchar | 20 | Type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TAX_AUTH_PARTY_ID` | [`TAX_AUTHORITY`](#tax_authority) | TAX_AUTH_GEO_ID, TAX_AUTH_PARTY_ID match together |
| `TAX_AUTHORITY_ASSOC_TYPE_ID` | [`TAX_AUTHORITY_ASSOC_TYPE`](#tax_authority_assoc_type) | matches TAX_AUTHORITY_ASSOC_TYPE_ID |

## TAX_AUTHORITY_CATEGORY

Taxable categories of a tax authority

**Primary key:** `TAX_AUTH_GEO_ID + TAX_AUTH_PARTY_ID + PRODUCT_CATEGORY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TAX_AUTH_GEO_ID` | varchar | 20 | Tax authority region |
| `TAX_AUTH_PARTY_ID` | varchar | 20 | Tax authority party |
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Product category |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TAX_AUTH_PARTY_ID` | [`TAX_AUTHORITY`](#tax_authority) | TAX_AUTH_GEO_ID, TAX_AUTH_PARTY_ID match together |
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](05-kategori.md#product_category) | matches PRODUCT_CATEGORY_ID |

## TAX_AUTHORITY_GL_ACCOUNT

Ledger account of a tax authority

**Primary key:** `TAX_AUTH_GEO_ID + TAX_AUTH_PARTY_ID + ORGANIZATION_PARTY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TAX_AUTH_GEO_ID` | varchar | 20 | Tax authority region |
| `TAX_AUTH_PARTY_ID` | varchar | 20 | Tax authority party |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Organization (company whose books are kept) |
| `GL_ACCOUNT_ID` | varchar | 20 | Ledger account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TAX_AUTH_PARTY_ID` | [`TAX_AUTHORITY`](#tax_authority) | TAX_AUTH_GEO_ID, TAX_AUTH_PARTY_ID match together |
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | matches GL_ACCOUNT_ID |

## TAX_AUTHORITY_RATE_PRODUCT

Tax rates

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `TAX_AUTHORITY_RATE_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TAX_AUTHORITY_RATE_SEQ_ID` | varchar | 20 | Record ID (primary key) |
| `TAX_AUTH_GEO_ID` | varchar | 20 | Tax authority region |
| `TAX_AUTH_PARTY_ID` | varchar | 20 | Tax authority party |
| `TAX_AUTHORITY_RATE_TYPE_ID` | varchar | 20 | Tax authority rate type |
| `PRODUCT_STORE_ID` | varchar | 20 | Product store |
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Product category |
| `MIN_ITEM_PRICE` | numeric | 18,2 | Min item price |
| `MIN_PURCHASE` | numeric | 18,2 | Min purchase |
| `TAX_SHIPPING` | char | 1 | Shipping taxed? (`Y`, `N`) |
| `TAX_PERCENTAGE` | numeric | 18,6 | Tax percentage |
| `TAX_PROMOTIONS` | char | 1 | Promotions affect tax? (`Y`, `N`) |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `DESCRIPTION` | varchar | 255 | Description |
| `IS_TAX_IN_SHIPPING_PRICE` | char | 1 | Tax included in the shipping price? (`Y`, `N`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TAX_AUTH_PARTY_ID` | [`TAX_AUTHORITY`](#tax_authority) | TAX_AUTH_GEO_ID, TAX_AUTH_PARTY_ID match together |
| `TAX_AUTHORITY_RATE_TYPE_ID` | [`TAX_AUTHORITY_RATE_TYPE`](#tax_authority_rate_type) | matches TAX_AUTHORITY_RATE_TYPE_ID |
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](07-magaza.md#product_store) | matches PRODUCT_STORE_ID |
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](05-kategori.md#product_category) | matches PRODUCT_CATEGORY_ID |

## TAX_AUTHORITY_RATE_TYPE

Tax rate types

**Primary key:** `TAX_AUTHORITY_RATE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TAX_AUTHORITY_RATE_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## PARTY_TAX_AUTH_INFO

Tax numbers and exemptions of parties

**Primary key:** `PARTY_ID + TAX_AUTH_GEO_ID + TAX_AUTH_PARTY_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Party |
| `TAX_AUTH_GEO_ID` | varchar | 20 | Tax authority region |
| `TAX_AUTH_PARTY_ID` | varchar | 20 | Tax authority party |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `PARTY_TAX_ID` | varchar | 60 | Tax number |
| `IS_EXEMPT` | char | 1 | Tax exempt? (`Y`, `N`) |
| `IS_NEXUS` | char | 1 | Has tax liability? (`Y`, `N`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `TAX_AUTH_PARTY_ID` | [`TAX_AUTHORITY`](#tax_authority) | TAX_AUTH_GEO_ID, TAX_AUTH_PARTY_ID match together |

## RATE_TYPE

Rate types (hourly, daily)

**Primary key:** `RATE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RATE_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## RATE_AMOUNT

Rate amounts

**Primary key:** `RATE_TYPE_ID + RATE_CURRENCY_UOM_ID + PERIOD_TYPE_ID + PARTY_ID + WORK_EFFORT_ID + EMPL_POSITION_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RATE_TYPE_ID` | varchar | 20 | Rate type |
| `RATE_CURRENCY_UOM_ID` | varchar | 20 | Rate currency |
| `PERIOD_TYPE_ID` | varchar | 20 | Period type |
| `PARTY_ID` | varchar | 20 | Party |
| `WORK_EFFORT_ID` | varchar | 20 | Work effort |
| `EMPL_POSITION_TYPE_ID` | varchar | 20 | Position type |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `RATE_AMOUNT` | numeric | 18,2 | Rate amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `RATE_TYPE_ID` | [`RATE_TYPE`](#rate_type) | matches RATE_TYPE_ID |
| `RATE_CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `WORK_EFFORT_ID` | [`WORK_EFFORT`](19-is.md#work_effort) | matches WORK_EFFORT_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `EMPL_POSITION_TYPE_ID` | [`EMPL_POSITION_TYPE`](20-ik.md#empl_position_type) | matches EMPL_POSITION_TYPE_ID |
| `PERIOD_TYPE_ID` | [`PERIOD_TYPE`](23-ortak.md#period_type) | matches PERIOD_TYPE_ID |

## PARTY_RATE_NEW

Rate types of a party

**Primary key:** `PARTY_ID + RATE_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Party |
| `RATE_TYPE_ID` | varchar | 20 | Rate type |
| `FROM_DATE` | timestamptz |  | Start date |
| `DEFAULT_RATE` | char | 1 | Default rate? (`Y`, `N`) |
| `PERCENTAGE_USED` | float8 |  | Percentage used |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `RATE_TYPE_ID` | [`RATE_TYPE`](#rate_type) | matches RATE_TYPE_ID |

## INVOICE_ITEM_ASSOC_TYPE

Invoice line association types

**Primary key:** `INVOICE_ITEM_ASSOC_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVOICE_ITEM_ASSOC_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## INVOICE_ITEM_ATTRIBUTE

Attributes of invoice lines

**Primary key:** `INVOICE_ID + INVOICE_ITEM_SEQ_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVOICE_ID` | varchar | 20 | Invoice |
| `INVOICE_ITEM_SEQ_ID` | varchar | 20 | Invoice line number |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |
| `ATTR_DESCRIPTION` | varchar | 255 | Attribute description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOICE_ITEM_SEQ_ID` | [`INVOICE_ITEM`](#invoice_item) | INVOICE_ID, INVOICE_ITEM_SEQ_ID match together |

## INVOICE_ITEM_TYPE

Invoice line types

**Primary key:** `INVOICE_ITEM_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVOICE_ITEM_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |
| `DEFAULT_GL_ACCOUNT_ID` | varchar | 20 | Default ledger account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DEFAULT_GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | matches GL_ACCOUNT_ID |

## INVOICE_ITEM_TYPE_ATTR

Attributes of invoice line types

**Primary key:** `INVOICE_ITEM_TYPE_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `INVOICE_ITEM_TYPE_ID` | varchar | 20 | Invoice item type |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVOICE_ITEM_TYPE_ID` | [`INVOICE_ITEM_TYPE`](#invoice_item_type) | matches INVOICE_ITEM_TYPE_ID |

## TAX_AUTHORITY_ASSOC_TYPE

Tax authority association types

**Primary key:** `TAX_AUTHORITY_ASSOC_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TAX_AUTHORITY_ASSOC_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |
