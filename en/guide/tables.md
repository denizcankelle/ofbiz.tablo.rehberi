# Most Used Tables and Codes

[← Home](../README.md)

## Where to start

| Looking for | Table |
|---|---|
| Customers, suppliers, employees | [`PARTY`](../modules/01-kisi.md#party), [`PARTY_GROUP`](../modules/01-kisi.md#party_group), [`PERSON`](../modules/01-kisi.md#person), [`PARTY_ROLE`](../modules/01-kisi.md#party_role) |
| Addresses, phones | [`PARTY_CONTACT_MECH`](../modules/02-iletisim.md#party_contact_mech), [`POSTAL_ADDRESS`](../modules/02-iletisim.md#postal_address), [`TELECOM_NUMBER`](../modules/02-iletisim.md#telecom_number) |
| Products, barcodes | [`PRODUCT`](../modules/04-urun.md#product), [`GOOD_IDENTIFICATION`](../modules/04-urun.md#good_identification) |
| Bills of materials, variants | [`PRODUCT_ASSOC`](../modules/04-urun.md#product_assoc) |
| Categories | [`PRODUCT_CATEGORY`](../modules/05-kategori.md#product_category), [`PRODUCT_CATEGORY_MEMBER`](../modules/05-kategori.md#product_category_member) |
| Sales prices | [`PRODUCT_PRICE`](../modules/06-fiyat.md#product_price) |
| Supplier prices | [`SUPPLIER_PRODUCT`](../modules/09-satinalma.md#supplier_product) |
| Stock quantity | [`INVENTORY_ITEM`](../modules/08-stok.md#inventory_item) |
| Stock movements | [`INVENTORY_ITEM_DETAIL`](../modules/08-stok.md#inventory_item_detail) |
| Warehouses, locations | [`FACILITY`](../modules/08-stok.md#facility), [`FACILITY_LOCATION`](../modules/08-stok.md#facility_location) |
| Orders (sales and purchase) | [`ORDER_HEADER`](../modules/10-siparis.md#order_header), [`ORDER_ITEM`](../modules/10-siparis.md#order_item), [`ORDER_ADJUSTMENT`](../modules/10-siparis.md#order_adjustment), [`ORDER_ROLE`](../modules/10-siparis.md#order_role) |
| Quotations | [`QUOTE`](../modules/11-teklif.md#quote), [`QUOTE_ITEM`](../modules/11-teklif.md#quote_item) |
| Shipments | [`SHIPMENT`](../modules/13-sevkiyat.md#shipment), [`SHIPMENT_ITEM`](../modules/13-sevkiyat.md#shipment_item), [`ITEM_ISSUANCE`](../modules/13-sevkiyat.md#item_issuance) |
| Goods receipts | [`SHIPMENT_RECEIPT`](../modules/13-sevkiyat.md#shipment_receipt) |
| Returns | [`RETURN_HEADER`](../modules/12-iade.md#return_header), [`RETURN_ITEM`](../modules/12-iade.md#return_item) |
| Invoices (sales and purchase) | [`INVOICE`](../modules/14-fatura.md#invoice), [`INVOICE_ITEM`](../modules/14-fatura.md#invoice_item) |
| Receipts, payments | [`PAYMENT`](../modules/15-odeme.md#payment), [`PAYMENT_APPLICATION`](../modules/15-odeme.md#payment_application) |
| Bank accounts | [`FIN_ACCOUNT`](../modules/15-odeme.md#fin_account), [`FIN_ACCOUNT_TRANS`](../modules/15-odeme.md#fin_account_trans) |
| Accounting transactions | [`ACCTG_TRANS`](../modules/16-muhasebe.md#acctg_trans), [`ACCTG_TRANS_ENTRY`](../modules/16-muhasebe.md#acctg_trans_entry) |
| Chart of accounts | [`GL_ACCOUNT`](../modules/16-muhasebe.md#gl_account), [`GL_ACCOUNT_ORGANIZATION`](../modules/16-muhasebe.md#gl_account_organization) |
| Production runs, projects, tasks | [`WORK_EFFORT`](../modules/19-is.md#work_effort), [`WORK_EFFORT_GOOD_STANDARD`](../modules/19-is.md#work_effort_good_standard), [`WORK_EFFORT_ASSOC`](../modules/19-is.md#work_effort_assoc) |
| Fixed assets | [`FIXED_ASSET`](../modules/17-varlik.md#fixed_asset) |
| Employments, positions | [`EMPLOYMENT`](../modules/20-ik.md#employment), [`EMPL_POSITION`](../modules/20-ik.md#empl_position) |
| Users, permissions | [`USER_LOGIN`](../modules/24-sistem.md#user_login), [`SECURITY_GROUP`](../modules/24-sistem.md#security_group), [`USER_LOGIN_SECURITY_GROUP`](../modules/24-sistem.md#user_login_security_group) |
| Status and option codes | [`STATUS_ITEM`](../modules/23-ortak.md#status_item), [`ENUMERATION`](../modules/23-ortak.md#enumeration) |

## Basic concepts

### Table and field names

In the OFBiz source code a table is called an entity and its name is written as one word. In the database an underscore goes before each capital letter.

| In the source code | In the database |
|---|---|
| `OrderHeader` | `ORDER_HEADER` |
| `statusId` | `STATUS_ID` |

PostgreSQL stores the names in lower case; upper or lower case makes no difference as long as you do not use quotes.

### People and organizations: `PARTY`

Customers, suppliers, employees and the company itself are in [`PARTY`](../modules/01-kisi.md#party). The name of a person is in [`PERSON`](../modules/01-kisi.md#person), the name of an organization in [`PARTY_GROUP`](../modules/01-kisi.md#party_group), and the role in [`PARTY_ROLE`](../modules/01-kisi.md#party_role).

```sql
SELECT p.PARTY_ID, COALESCE(pg.GROUP_NAME, CONCAT(pr.FIRST_NAME, ' ', pr.LAST_NAME)) AS {{ad|name}}
FROM PARTY_ROLE p
LEFT JOIN PARTY_GROUP pg ON pg.PARTY_ID = p.PARTY_ID
LEFT JOIN PERSON pr ON pr.PARTY_ID = p.PARTY_ID
WHERE p.ROLE_TYPE_ID = 'CUSTOMER';
```

### Sales or purchase?

| Table | Sales | Purchase |
|---|---|---|
| [`ORDER_HEADER`](../modules/10-siparis.md#order_header) | `ORDER_TYPE_ID = 'SALES_ORDER'` | `'PURCHASE_ORDER'` |
| [`INVOICE`](../modules/14-fatura.md#invoice) | `INVOICE_TYPE_ID = 'SALES_INVOICE'` | `'PURCHASE_INVOICE'` |
| [`SHIPMENT`](../modules/13-sevkiyat.md#shipment) | `SHIPMENT_TYPE_ID = 'SALES_SHIPMENT'` | `'PURCHASE_SHIPMENT'` |

### Validity dates

Records such as prices, relationships and roles are not deleted; they are closed with `THRU_DATE`. Add this condition for current records.

```sql
SELECT PRODUCT_ID, PRICE, CURRENCY_UOM_ID
FROM PRODUCT_PRICE
WHERE PRODUCT_PRICE_TYPE_ID = 'DEFAULT_PRICE'
  AND FROM_DATE <= CURRENT_TIMESTAMP
  AND (THRU_DATE IS NULL OR THRU_DATE > CURRENT_TIMESTAMP);
```

### Fields found in every table

OFBiz adds `LAST_UPDATED_STAMP`, `LAST_UPDATED_TX_STAMP`, `CREATED_STAMP` and `CREATED_TX_STAMP` itself: the change and creation times of the record and its transaction. They are not repeated in each table.

## Code lists

### `ORDER_HEADER.STATUS_ID`: order status

| Code | Meaning |
|---|---|
| ORDER_CREATED | Created |
| ORDER_APPROVED | Approved |
| ORDER_SENT | Sent |
| ORDER_PROCESSING | Processing |
| ORDER_HOLD | Held |
| ORDER_COMPLETED | Completed |
| ORDER_REJECTED | Rejected |
| ORDER_CANCELLED | Cancelled |

### `ORDER_ITEM.STATUS_ID`: order line status

| Code | Meaning |
|---|---|
| ITEM_CREATED | Created |
| ITEM_APPROVED | Approved |
| ITEM_COMPLETED | Completed |
| ITEM_REJECTED | Rejected |
| ITEM_CANCELLED | Cancelled |

### `INVOICE.STATUS_ID`: invoice status

| Code | Meaning |
|---|---|
| INVOICE_IN_PROCESS | In process |
| INVOICE_APPROVED | Approved |
| INVOICE_SENT | Sent |
| INVOICE_RECEIVED | Received |
| INVOICE_READY | Ready for posting |
| INVOICE_PAID | Paid |
| INVOICE_WRITEOFF | Written off |
| INVOICE_CANCELLED | Cancelled |

### `INVOICE.INVOICE_TYPE_ID`: invoice type

| Code | Meaning |
|---|---|
| SALES_INVOICE | Sales invoice |
| PURCHASE_INVOICE | Purchase invoice |
| CUST_RTN_INVOICE | Customer return invoice |
| PURC_RTN_INVOICE | Purchase return invoice |
| COMMISSION_INVOICE | Commission invoice |
| INTEREST_INVOICE | Interest invoice |
| PAYROL_INVOICE | Payroll invoice |
| TEMPLATE | Template |

### `PAYMENT.STATUS_ID`: payment status

| Code | Meaning |
|---|---|
| PMNT_NOT_PAID | Not paid |
| PMNT_SENT | Sent |
| PMNT_RECEIVED | Received |
| PMNT_CONFIRMED | Confirmed |
| PMNT_CANCELLED | Cancelled |
| PMNT_VOID | Voided |

### `PAYMENT.PAYMENT_TYPE_ID`: payment type

| Code | Meaning |
|---|---|
| CUSTOMER_PAYMENT | Customer payment |
| CUSTOMER_DEPOSIT | Customer deposit |
| CUSTOMER_REFUND | Customer refund |
| VENDOR_PAYMENT | Vendor payment |
| VENDOR_PREPAY | Vendor prepayment |
| PAY_CHECK | Pay cheque |
| SALES_TAX_PAYMENT | Sales tax payment |
| INCOME_TAX_PAYMENT | Income tax payment |

### `SHIPMENT.STATUS_ID`: outgoing shipment status

| Code | Meaning |
|---|---|
| SHIPMENT_INPUT | Input |
| SHIPMENT_SCHEDULED | Scheduled |
| SHIPMENT_PICKED | Picked |
| SHIPMENT_PACKED | Packed |
| SHIPMENT_SHIPPED | Shipped |
| SHIPMENT_DELIVERED | Delivered |
| SHIPMENT_CANCELLED | Cancelled |

### `SHIPMENT.STATUS_ID`: incoming shipment status

| Code | Meaning |
|---|---|
| PURCH_SHIP_CREATED | Created |
| PURCH_SHIP_SHIPPED | Shipped |
| PURCH_SHIP_RECEIVED | Received |

### `WORK_EFFORT.WORK_EFFORT_TYPE_ID`: work effort type

| Code | Meaning |
|---|---|
| PROD_ORDER_HEADER | Production run |
| PROD_ORDER_TASK | Production run task |
| ROUTING | Routing |
| ROU_TASK | Routing task |
| PROJECT | Project |
| PHASE | Project phase |
| TASK | Task |
| EVENT | Event |
| MEETING | Meeting |

### `WORK_EFFORT.CURRENT_STATUS_ID`: production run status

| Code | Meaning |
|---|---|
| PRUN_CREATED | Created |
| PRUN_SCHEDULED | Scheduled |
| PRUN_DOC_PRINTED | Confirmed (documents printed) |
| PRUN_RUNNING | Running |
| PRUN_COMPLETED | Completed |
| PRUN_CLOSED | Closed |
| PRUN_CANCELLED | Cancelled |

### `PRODUCT.PRODUCT_TYPE_ID`: product type

| Code | Meaning |
|---|---|
| FINISHED_GOOD | Finished good |
| RAW_MATERIAL | Raw material |
| SUBASSEMBLY | Subassembly |
| WIP | Work in process |
| DIGITAL_GOOD | Digital good |
| SERVICE | Service |
| MARKETING_PKG | Marketing package |
| AGGREGATED | Configurable good |

### `PRODUCT_ASSOC.PRODUCT_ASSOC_TYPE_ID`: product association type

| Code | Meaning |
|---|---|
| MANUF_COMPONENT | Manufacturing bill of materials |
| ENGINEER_COMPONENT | Engineering bill of materials |
| PRODUCT_COMPONENT | Product component |
| PRODUCT_VARIANT | Variant |
| PRODUCT_SUBSTITUTE | Substitute |
| PRODUCT_COMPLEMENT | Cross-sell |
| PRODUCT_UPGRADE | Up-sell |
| PRODUCT_ACCESSORY | Accessory |

### `PRODUCT_PRICE.PRODUCT_PRICE_TYPE_ID`: price type

| Code | Meaning |
|---|---|
| LIST_PRICE | List price |
| DEFAULT_PRICE | Default price |
| PROMO_PRICE | Promotional price |
| SPECIAL_PROMO_PRICE | Special promotional price |
| WHOLESALE_PRICE | Wholesale price |
| MINIMUM_PRICE | Minimum price |
| MAXIMUM_PRICE | Maximum price |
| AVERAGE_COST | Average cost |

### `ORDER_ADJUSTMENT.ORDER_ADJUSTMENT_TYPE_ID`: order adjustment type

| Code | Meaning |
|---|---|
| SALES_TAX | Sales tax |
| VAT_TAX | VAT (included in the price) |
| SHIPPING_CHARGES | Shipping and handling |
| PROMOTION_ADJUSTMENT | Promotion |
| DISCOUNT_ADJUSTMENT | Discount |
| SURCHARGE_ADJUSTMENT | Surcharge |
| MISCELLANEOUS_CHARGE | Miscellaneous charge |

### `RETURN_HEADER.STATUS_ID`: customer return status

| Code | Meaning |
|---|---|
| RETURN_REQUESTED | Requested |
| RETURN_ACCEPTED | Accepted |
| RETURN_RECEIVED | Received |
| RETURN_COMPLETED | Completed |
| RETURN_MAN_REFUND | Manual refund required |
| RETURN_CANCELLED | Cancelled |

### `ACCTG_TRANS_ENTRY.DEBIT_CREDIT_FLAG`: debit or credit

| Code | Meaning |
|---|---|
| D | Debit |
| C | Credit |
