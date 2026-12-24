# Prices and Promotions

[← Home](../README.md) · [Türkçe](../../moduller/06-fiyat.md) · 25 tables

| Table | Description |
|---|---|
| [`PRODUCT_PRICE`](#product_price) | Product prices |
| [`PRODUCT_PRICE_PURPOSE`](#product_price_purpose) | Price purposes |
| [`PRODUCT_PRICE_RULE`](#product_price_rule) | Price rules |
| [`PRODUCT_PRICE_COND`](#product_price_cond) | Conditions of a price rule |
| [`PRODUCT_PRICE_ACTION`](#product_price_action) | Actions of a price rule |
| [`PRODUCT_PRICE_CHANGE`](#product_price_change) | History of price changes |
| [`PRODUCT_PRICE_AUTO_NOTICE`](#product_price_auto_notice) | Notices of automatic price changes |
| [`PRODUCT_FEATURE_PRICE`](#product_feature_price) | Price differences of product features |
| [`PRODUCT_PAYMENT_METHOD_TYPE`](#product_payment_method_type) | Payment methods of a product by price purpose |
| [`QUANTITY_BREAK`](#quantity_break) | Quantity breaks |
| [`QUANTITY_BREAK_TYPE`](#quantity_break_type) | Quantity break types |
| [`SALE_TYPE`](#sale_type) | Sale types |
| [`PRODUCT_PROMO`](#product_promo) | Promotions |
| [`PRODUCT_PROMO_CONTENT`](#product_promo_content) | Content linked to product promo records (documents, images, text) |
| [`PRODUCT_PROMO_RULE`](#product_promo_rule) | Promotion rules |
| [`PRODUCT_PROMO_COND`](#product_promo_cond) | Conditions of a promotion rule |
| [`PRODUCT_PROMO_ACTION`](#product_promo_action) | Actions of a promotion rule (discount, gift) |
| [`PRODUCT_PROMO_CATEGORY`](#product_promo_category) | Categories in a promotion |
| [`PRODUCT_PROMO_PRODUCT`](#product_promo_product) | Products in a promotion |
| [`PRODUCT_PROMO_CODE`](#product_promo_code) | Promotion (coupon) codes |
| [`PROD_PROMO_CODE_CONTACT_MECH`](#prod_promo_code_contact_mech) | Contact details allowed to use a promotion code |
| [`PRODUCT_PROMO_CODE_PARTY`](#product_promo_code_party) | Parties allowed to use a promotion code |
| [`PRODUCT_PROMO_USE`](#product_promo_use) | Promotions used in orders |
| [`PRODUCT_PRICE_ACTION_TYPE`](#product_price_action_type) | Price action types |
| [`PRODUCT_PRICE_TYPE`](#product_price_type) | Price types (list, default, promotional) |

## PRODUCT_PRICE

Product prices

**Primary key:** `PRODUCT_ID + PRODUCT_PRICE_TYPE_ID + PRODUCT_PRICE_PURPOSE_ID + CURRENCY_UOM_ID + PRODUCT_STORE_GROUP_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Product |
| `PRODUCT_PRICE_TYPE_ID` | varchar | 20 | Product price type |
| `PRODUCT_PRICE_PURPOSE_ID` | varchar | 20 | Product price purpose |
| `CURRENCY_UOM_ID` | varchar | 20 | Currency |
| `PRODUCT_STORE_GROUP_ID` | varchar | 20 | Product store group |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `PRICE` | numeric | 18,3 | Price |
| `TERM_UOM_ID` | varchar | 20 | Unit of the term |
| `CUSTOM_PRICE_CALC_SERVICE` | varchar | 20 | Service that calculates the price |
| `PRICE_WITHOUT_TAX` | numeric | 18,3 | Price without tax |
| `PRICE_WITH_TAX` | numeric | 18,3 | Price with tax |
| `TAX_AMOUNT` | numeric | 18,3 | Tax amount |
| `TAX_PERCENTAGE` | numeric | 18,6 | Tax percentage |
| `TAX_AUTH_PARTY_ID` | varchar | 20 | Tax authority party |
| `TAX_AUTH_GEO_ID` | varchar | 20 | Tax authority region |
| `TAX_IN_PRICE` | char | 1 | Tax included in the price? (`Y`, `N`) |
| `CREATED_DATE` | timestamptz |  | Creation date |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Created by user |
| `LAST_MODIFIED_DATE` | timestamptz |  | Last modified date |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Last modified by user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `PRODUCT_PRICE_TYPE_ID` | [`PRODUCT_PRICE_TYPE`](#product_price_type) | matches PRODUCT_PRICE_TYPE_ID |
| `PRODUCT_PRICE_PURPOSE_ID` | [`PRODUCT_PRICE_PURPOSE`](#product_price_purpose) | matches PRODUCT_PRICE_PURPOSE_ID |
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `TERM_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `PRODUCT_STORE_GROUP_ID` | [`PRODUCT_STORE_GROUP`](07-magaza.md#product_store_group) | matches PRODUCT_STORE_GROUP_ID |
| `CUSTOM_PRICE_CALC_SERVICE` | [`CUSTOM_METHOD`](23-ortak.md#custom_method) | matches CUSTOM_METHOD_ID |
| `TAX_AUTH_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `TAX_AUTH_GEO_ID` | [`GEO`](23-ortak.md#geo) | matches GEO_ID |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |
| `LAST_MODIFIED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |

## PRODUCT_PRICE_PURPOSE

Price purposes

**Primary key:** `PRODUCT_PRICE_PURPOSE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_PRICE_PURPOSE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## PRODUCT_PRICE_RULE

Price rules

**Primary key:** `PRODUCT_PRICE_RULE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_PRICE_RULE_ID` | varchar | 20 | Record ID (primary key) |
| `RULE_NAME` | varchar | 100 | Rule name |
| `DESCRIPTION` | varchar | 255 | Description |
| `IS_SALE` | char | 1 | On sale? (`Y`, `N`) |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

## PRODUCT_PRICE_COND

Conditions of a price rule

**Primary key:** `PRODUCT_PRICE_RULE_ID + PRODUCT_PRICE_COND_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_PRICE_RULE_ID` | varchar | 20 | Product price rule |
| `PRODUCT_PRICE_COND_SEQ_ID` | varchar | 20 | Price condition number |
| `INPUT_PARAM_ENUM_ID` | varchar | 20 | Value checked by the condition |
| `OPERATOR_ENUM_ID` | varchar | 20 | Comparison operator |
| `COND_VALUE` | varchar | 255 | Condition value |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_PRICE_RULE_ID` | [`PRODUCT_PRICE_RULE`](#product_price_rule) | matches PRODUCT_PRICE_RULE_ID |
| `INPUT_PARAM_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | matches ENUM_ID |
| `OPERATOR_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | matches ENUM_ID |

## PRODUCT_PRICE_ACTION

Actions of a price rule

**Primary key:** `PRODUCT_PRICE_RULE_ID + PRODUCT_PRICE_ACTION_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_PRICE_RULE_ID` | varchar | 20 | Product price rule |
| `PRODUCT_PRICE_ACTION_SEQ_ID` | varchar | 20 | Price action number |
| `PRODUCT_PRICE_ACTION_TYPE_ID` | varchar | 20 | Type code |
| `AMOUNT` | numeric | 18,6 | Amount |
| `RATE_CODE` | varchar | 60 | Rate code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_PRICE_ACTION_TYPE_ID` | [`PRODUCT_PRICE_ACTION_TYPE`](#product_price_action_type) | matches PRODUCT_PRICE_ACTION_TYPE_ID |
| `PRODUCT_PRICE_RULE_ID` | [`PRODUCT_PRICE_RULE`](#product_price_rule) | matches PRODUCT_PRICE_RULE_ID |

## PRODUCT_PRICE_CHANGE

History of price changes

**Primary key:** `PRODUCT_PRICE_CHANGE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_PRICE_CHANGE_ID` | varchar | 20 | Record ID (primary key) |
| `PRODUCT_ID` | varchar | 20 | Product |
| `PRODUCT_PRICE_TYPE_ID` | varchar | 20 | Product price type |
| `PRODUCT_PRICE_PURPOSE_ID` | varchar | 20 | Product price purpose |
| `CURRENCY_UOM_ID` | varchar | 20 | Currency |
| `PRODUCT_STORE_GROUP_ID` | varchar | 20 | Product store group |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `PRICE` | numeric | 18,2 | Price |
| `OLD_PRICE` | numeric | 18,2 | Old price |
| `CHANGED_DATE` | timestamptz |  | Change date |
| `CHANGED_BY_USER_LOGIN` | varchar | 255 | Changed by user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FROM_DATE` | [`PRODUCT_PRICE`](#product_price) | PRODUCT_ID, PRODUCT_PRICE_TYPE_ID, PRODUCT_PRICE_PURPOSE_ID, CURRENCY_UOM_ID, PRODUCT_STORE_GROUP_ID, FROM_DATE match together |
| `CHANGED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |

## PRODUCT_PRICE_AUTO_NOTICE

Notices of automatic price changes

**Primary key:** `PRODUCT_PRICE_NOTICE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_PRICE_NOTICE_ID` | varchar | 20 | Record ID (primary key) |
| `FACILITY_ID` | varchar | 20 | Facility |
| `RUN_DATE` | timestamptz |  | Run date |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

## PRODUCT_FEATURE_PRICE

Price differences of product features

**Primary key:** `PRODUCT_FEATURE_ID + PRODUCT_PRICE_TYPE_ID + CURRENCY_UOM_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_FEATURE_ID` | varchar | 20 | Product feature |
| `PRODUCT_PRICE_TYPE_ID` | varchar | 20 | Product price type |
| `CURRENCY_UOM_ID` | varchar | 20 | Currency |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `PRICE` | numeric | 18,3 | Price |
| `CREATED_DATE` | timestamptz |  | Creation date |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Created by user |
| `LAST_MODIFIED_DATE` | timestamptz |  | Last modified date |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Last modified by user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_PRICE_TYPE_ID` | [`PRODUCT_PRICE_TYPE`](#product_price_type) | matches PRODUCT_PRICE_TYPE_ID |
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |
| `LAST_MODIFIED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |

## PRODUCT_PAYMENT_METHOD_TYPE

Payment methods of a product by price purpose

**Primary key:** `PRODUCT_ID + PAYMENT_METHOD_TYPE_ID + PRODUCT_PRICE_PURPOSE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Product |
| `PAYMENT_METHOD_TYPE_ID` | varchar | 20 | Payment method type |
| `PRODUCT_PRICE_PURPOSE_ID` | varchar | 20 | Product price purpose |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `PAYMENT_METHOD_TYPE_ID` | [`PAYMENT_METHOD_TYPE`](15-odeme.md#payment_method_type) | matches PAYMENT_METHOD_TYPE_ID |
| `PRODUCT_PRICE_PURPOSE_ID` | [`PRODUCT_PRICE_PURPOSE`](#product_price_purpose) | matches PRODUCT_PRICE_PURPOSE_ID |

## QUANTITY_BREAK

Quantity breaks

**Primary key:** `QUANTITY_BREAK_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `QUANTITY_BREAK_ID` | varchar | 20 | Record ID (primary key) |
| `QUANTITY_BREAK_TYPE_ID` | varchar | 20 | Quantity break type |
| `FROM_QUANTITY` | numeric | 18,6 | From quantity |
| `THRU_QUANTITY` | numeric | 18,6 | Thru quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `QUANTITY_BREAK_TYPE_ID` | [`QUANTITY_BREAK_TYPE`](#quantity_break_type) | matches QUANTITY_BREAK_TYPE_ID |

## QUANTITY_BREAK_TYPE

Quantity break types

**Primary key:** `QUANTITY_BREAK_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `QUANTITY_BREAK_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## SALE_TYPE

Sale types

**Primary key:** `SALE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SALE_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## PRODUCT_PROMO

Promotions

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PRODUCT_PROMO_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_PROMO_ID` | varchar | 20 | Record ID (primary key) |
| `PROMO_NAME` | varchar | 100 | Promotion name |
| `PROMO_TEXT` | varchar | 255 | Promotion text |
| `USER_ENTERED` | char | 1 | Entered by a user? (`Y`, `N`) |
| `SHOW_TO_CUSTOMER` | char | 1 | Shown to customers? (`Y`, `N`) |
| `REQUIRE_CODE` | char | 1 | Code required? (`Y`, `N`) |
| `USE_LIMIT_PER_ORDER` | numeric | 20,0 | Use limit per order |
| `USE_LIMIT_PER_CUSTOMER` | numeric | 20,0 | Use limit per customer |
| `USE_LIMIT_PER_PROMOTION` | numeric | 20,0 | Use limit per promotion |
| `OVERRIDE_ORG_PARTY_ID` | varchar | 20 | Organization bearing the promotion |
| `CREATED_DATE` | timestamptz |  | Creation date |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Created by user |
| `LAST_MODIFIED_DATE` | timestamptz |  | Last modified date |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Last modified by user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OVERRIDE_ORG_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |
| `LAST_MODIFIED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |

## PRODUCT_PROMO_CONTENT

Content linked to product promo records (documents, images, text)

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PRODUCT_PROMO_ID + CONTENT_ID + PRODUCT_PROMO_CONTENT_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_PROMO_ID` | varchar | 20 | Product promo |
| `CONTENT_ID` | varchar | 20 | Content |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_PROMO_ID` | [`PRODUCT_PROMO`](#product_promo) | matches PRODUCT_PROMO_ID |
| `CONTENT_ID` | [`CONTENT`](22-icerik.md#content) | matches CONTENT_ID |

## PRODUCT_PROMO_RULE

Promotion rules

**Primary key:** `PRODUCT_PROMO_ID + PRODUCT_PROMO_RULE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_PROMO_ID` | varchar | 20 | Product promo |
| `PRODUCT_PROMO_RULE_ID` | varchar | 20 | Promotion rule |
| `RULE_NAME` | varchar | 100 | Rule name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_PROMO_ID` | [`PRODUCT_PROMO`](#product_promo) | matches PRODUCT_PROMO_ID |

## PRODUCT_PROMO_COND

Conditions of a promotion rule

**Primary key:** `PRODUCT_PROMO_ID + PRODUCT_PROMO_RULE_ID + PRODUCT_PROMO_COND_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_PROMO_ID` | varchar | 20 | Product promo |
| `PRODUCT_PROMO_RULE_ID` | varchar | 20 | Promotion rule |
| `PRODUCT_PROMO_COND_SEQ_ID` | varchar | 20 | Promotion condition number |
| `CUSTOM_METHOD_ID` | varchar | 20 | Custom method |
| `INPUT_PARAM_ENUM_ID` | varchar | 20 | Value checked by the condition |
| `OPERATOR_ENUM_ID` | varchar | 20 | Comparison operator |
| `COND_VALUE` | varchar | 255 | Condition value |
| `OTHER_VALUE` | varchar | 255 | Other value |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_PROMO_ID` | [`PRODUCT_PROMO`](#product_promo) | matches PRODUCT_PROMO_ID |
| `PRODUCT_PROMO_RULE_ID` | [`PRODUCT_PROMO_RULE`](#product_promo_rule) | PRODUCT_PROMO_ID, PRODUCT_PROMO_RULE_ID match together |
| `CUSTOM_METHOD_ID` | [`CUSTOM_METHOD`](23-ortak.md#custom_method) | matches CUSTOM_METHOD_ID |
| `INPUT_PARAM_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | matches ENUM_ID |
| `OPERATOR_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | matches ENUM_ID |

## PRODUCT_PROMO_ACTION

Actions of a promotion rule (discount, gift)

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PRODUCT_PROMO_ID + PRODUCT_PROMO_RULE_ID + PRODUCT_PROMO_ACTION_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_PROMO_ID` | varchar | 20 | Product promo |
| `PRODUCT_PROMO_RULE_ID` | varchar | 20 | Promotion rule |
| `PRODUCT_PROMO_ACTION_SEQ_ID` | varchar | 20 | Promotion action number |
| `PRODUCT_PROMO_ACTION_ENUM_ID` | varchar | 20 | Type of the promotion action |
| `CUSTOM_METHOD_ID` | varchar | 20 | Custom method |
| `ORDER_ADJUSTMENT_TYPE_ID` | varchar | 20 | Order adjustment type |
| `SERVICE_NAME` | varchar | 255 | Service name |
| `QUANTITY` | numeric | 18,6 | Quantity |
| `AMOUNT` | numeric | 18,6 | Amount |
| `PRODUCT_ID` | varchar | 20 | Product |
| `PARTY_ID` | varchar | 20 | Party |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_PROMO_ACTION_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | matches ENUM_ID |
| `CUSTOM_METHOD_ID` | [`CUSTOM_METHOD`](23-ortak.md#custom_method) | matches CUSTOM_METHOD_ID |
| `PRODUCT_PROMO_ID` | [`PRODUCT_PROMO`](#product_promo) | matches PRODUCT_PROMO_ID |
| `PRODUCT_PROMO_RULE_ID` | [`PRODUCT_PROMO_RULE`](#product_promo_rule) | PRODUCT_PROMO_ID, PRODUCT_PROMO_RULE_ID match together |
| `ORDER_ADJUSTMENT_TYPE_ID` | [`ORDER_ADJUSTMENT_TYPE`](10-siparis.md#order_adjustment_type) | matches ORDER_ADJUSTMENT_TYPE_ID |

## PRODUCT_PROMO_CATEGORY

Categories in a promotion

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PRODUCT_PROMO_ID + PRODUCT_PROMO_RULE_ID + PRODUCT_PROMO_ACTION_SEQ_ID + PRODUCT_PROMO_COND_SEQ_ID + PRODUCT_CATEGORY_ID + AND_GROUP_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_PROMO_ID` | varchar | 20 | Product promo |
| `PRODUCT_PROMO_RULE_ID` | varchar | 20 | Promotion rule |
| `PRODUCT_PROMO_ACTION_SEQ_ID` | varchar | 20 | Promotion action number |
| `PRODUCT_PROMO_COND_SEQ_ID` | varchar | 20 | Promotion condition number |
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Product category |
| `PRODUCT_PROMO_APPL_ENUM_ID` | varchar | 20 | How it applies (include, exclude, always) |
| `INCLUDE_SUB_CATEGORIES` | char | 1 | Subcategories included? (`Y`, `N`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_PROMO_ID` | [`PRODUCT_PROMO`](#product_promo) | matches PRODUCT_PROMO_ID |
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](05-kategori.md#product_category) | matches PRODUCT_CATEGORY_ID |
| `PRODUCT_PROMO_APPL_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | matches ENUM_ID |

## PRODUCT_PROMO_PRODUCT

Products in a promotion

**Primary key:** `PRODUCT_PROMO_ID + PRODUCT_PROMO_RULE_ID + PRODUCT_PROMO_ACTION_SEQ_ID + PRODUCT_PROMO_COND_SEQ_ID + PRODUCT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_PROMO_ID` | varchar | 20 | Product promo |
| `PRODUCT_PROMO_RULE_ID` | varchar | 20 | Promotion rule |
| `PRODUCT_PROMO_ACTION_SEQ_ID` | varchar | 20 | Promotion action number |
| `PRODUCT_PROMO_COND_SEQ_ID` | varchar | 20 | Promotion condition number |
| `PRODUCT_ID` | varchar | 20 | Product |
| `PRODUCT_PROMO_APPL_ENUM_ID` | varchar | 20 | How it applies (include, exclude, always) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_PROMO_ID` | [`PRODUCT_PROMO`](#product_promo) | matches PRODUCT_PROMO_ID |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `PRODUCT_PROMO_APPL_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | matches ENUM_ID |

## PRODUCT_PROMO_CODE

Promotion (coupon) codes

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PRODUCT_PROMO_CODE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_PROMO_CODE_ID` | varchar | 20 | Record ID (primary key) |
| `PRODUCT_PROMO_ID` | varchar | 20 | Product promo |
| `USER_ENTERED` | char | 1 | Entered by a user? (`Y`, `N`) |
| `USE_LIMIT_PER_CODE` | numeric | 20,0 | Use limit per code |
| `USE_LIMIT_PER_CUSTOMER` | numeric | 20,0 | Use limit per customer |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `CREATED_DATE` | timestamptz |  | Creation date |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Created by user |
| `LAST_MODIFIED_DATE` | timestamptz |  | Last modified date |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Last modified by user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_PROMO_ID` | [`PRODUCT_PROMO`](#product_promo) | matches PRODUCT_PROMO_ID |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |
| `LAST_MODIFIED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |

## PROD_PROMO_CODE_CONTACT_MECH

Contact details allowed to use a promotion code

**Primary key:** `PRODUCT_PROMO_CODE_ID + CONTACT_MECH_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_PROMO_CODE_ID` | varchar | 20 | Product promo code |
| `CONTACT_MECH_ID` | varchar | 20 | Contact detail |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_PROMO_CODE_ID` | [`PRODUCT_PROMO_CODE`](#product_promo_code) | matches PRODUCT_PROMO_CODE_ID |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | matches CONTACT_MECH_ID |

## PRODUCT_PROMO_CODE_PARTY

Parties allowed to use a promotion code

**Primary key:** `PRODUCT_PROMO_CODE_ID + PARTY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_PROMO_CODE_ID` | varchar | 20 | Product promo code |
| `PARTY_ID` | varchar | 20 | Party |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_PROMO_CODE_ID` | [`PRODUCT_PROMO_CODE`](#product_promo_code) | matches PRODUCT_PROMO_CODE_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |

## PRODUCT_PROMO_USE

Promotions used in orders

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `ORDER_ID + PROMO_SEQUENCE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ORDER_ID` | varchar | 20 | Order |
| `PRODUCT_PROMO_ID` | varchar | 20 | Product promo |
| `PRODUCT_PROMO_CODE_ID` | varchar | 20 | Product promo code |
| `PARTY_ID` | varchar | 20 | Party |
| `TOTAL_DISCOUNT_AMOUNT` | numeric | 18,2 | Total discount amount |
| `QUANTITY_LEFT_IN_ACTIONS` | numeric | 18,6 | Quantity left in actions |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_PROMO_ID` | [`PRODUCT_PROMO`](#product_promo) | matches PRODUCT_PROMO_ID |
| `PRODUCT_PROMO_CODE_ID` | [`PRODUCT_PROMO_CODE`](#product_promo_code) | matches PRODUCT_PROMO_CODE_ID |
| `ORDER_ID` | [`ORDER_HEADER`](10-siparis.md#order_header) | matches ORDER_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |

## PRODUCT_PRICE_ACTION_TYPE

Price action types

**Primary key:** `PRODUCT_PRICE_ACTION_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_PRICE_ACTION_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## PRODUCT_PRICE_TYPE

Price types (list, default, promotional)

**Primary key:** `PRODUCT_PRICE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_PRICE_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |
