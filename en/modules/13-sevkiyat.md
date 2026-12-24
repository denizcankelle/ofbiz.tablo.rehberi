# Shipping and Receiving

[← Home](../README.md) · [Türkçe](../../moduller/13-sevkiyat.md) · 34 tables

| Table | Description |
|---|---|
| [`SHIPMENT`](#shipment) | Shipments (outgoing, incoming, transfer) |
| [`SHIPMENT_TYPE_ATTR`](#shipment_type_attr) | Attributes of shipment types |
| [`SHIPMENT_TYPE`](#shipment_type) | Shipment types |
| [`SHIPMENT_STATUS`](#shipment_status) | Shipment status history |
| [`SHIPMENT_ATTRIBUTE`](#shipment_attribute) | Attributes of shipment records |
| [`SHIPMENT_ITEM`](#shipment_item) | Shipment lines |
| [`SHIPMENT_ITEM_BILLING`](#shipment_item_billing) | Links between shipment lines and invoice lines |
| [`SHIPMENT_ITEM_FEATURE`](#shipment_item_feature) | Product features of a shipment line |
| [`SHIPMENT_RECEIPT`](#shipment_receipt) | Goods receipts |
| [`SHIPMENT_PACKAGE`](#shipment_package) | Packages of a shipment |
| [`SHIPMENT_PACKAGE_CONTENT`](#shipment_package_content) | Contents of a package |
| [`SHIPMENT_PACKAGE_ROUTE_SEG`](#shipment_package_route_seg) | Transport and tracking details of a package |
| [`SHIPMENT_ROUTE_SEGMENT`](#shipment_route_segment) | Route segments of a shipment |
| [`SHIPMENT_CONTACT_MECH`](#shipment_contact_mech) | Contact details of a shipment |
| [`SHIPMENT_COST_ESTIMATE`](#shipment_cost_estimate) | Rules for estimating shipping costs |
| [`SHIPMENT_TIME_ESTIMATE`](#shipment_time_estimate) | Estimated transport times |
| [`SHIPMENT_GATEWAY_CONFIG`](#shipment_gateway_config) | Carrier connection settings |
| [`SHIPMENT_GATEWAY_CONFIG_TYPE`](#shipment_gateway_config_type) | Carrier connection types |
| [`SHIPMENT_METHOD_TYPE`](#shipment_method_type) | Shipment methods |
| [`SHIPMENT_BOX_TYPE`](#shipment_box_type) | Box types |
| [`CARRIER_SHIPMENT_METHOD`](#carrier_shipment_method) | Shipment methods of a carrier |
| [`CARRIER_SHIPMENT_BOX_TYPE`](#carrier_shipment_box_type) | Box types of a carrier |
| [`DELIVERY`](#delivery) | Vehicle deliveries |
| [`SHIPPING_DOCUMENT`](#shipping_document) | Shipping documents |
| [`ITEM_ISSUANCE`](#item_issuance) | Stock issues to orders or work |
| [`ITEM_ISSUANCE_ROLE`](#item_issuance_role) | Parties of item issuance records and their roles |
| [`PICKLIST`](#picklist) | Picklists |
| [`PICKLIST_STATUS`](#picklist_status) | Picklist status history |
| [`PICKLIST_ROLE`](#picklist_role) | Parties of picklist records and their roles |
| [`PICKLIST_BIN`](#picklist_bin) | Bins of a picklist |
| [`PICKLIST_ITEM`](#picklist_item) | Picklist lines |
| [`REJECTION_REASON`](#rejection_reason) | Rejection reasons at receipt |
| [`SHIPMENT_RECEIPT_ROLE`](#shipment_receipt_role) | Parties of a goods receipt and their roles |
| [`SHIPMENT_CONTACT_MECH_TYPE`](#shipment_contact_mech_type) | Shipment contact types |

## SHIPMENT

Shipments (outgoing, incoming, transfer)

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `SHIPMENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SHIPMENT_ID` | varchar | 20 | Record ID (primary key) |
| `SHIPMENT_TYPE_ID` | varchar | 20 | Shipment type |
| `STATUS_ID` | varchar | 20 | Status code |
| `PRIMARY_ORDER_ID` | varchar | 20 | Primary order |
| `PRIMARY_RETURN_ID` | varchar | 20 | Primary return |
| `PRIMARY_SHIP_GROUP_SEQ_ID` | varchar | 20 | Primary ship group |
| `PICKLIST_BIN_ID` | varchar | 20 | Picklist bin |
| `ESTIMATED_READY_DATE` | timestamptz |  | Estimated ready date |
| `ESTIMATED_SHIP_DATE` | timestamptz |  | Estimated ship date |
| `ESTIMATED_ARRIVAL_DATE` | timestamptz |  | Estimated arrival date |
| `LATEST_CANCEL_DATE` | timestamptz |  | Latest cancel date |
| `ESTIMATED_SHIP_COST` | numeric | 18,2 | Estimated shipping cost |
| `CURRENCY_UOM_ID` | varchar | 20 | Currency |
| `HANDLING_INSTRUCTIONS` | varchar | 255 | Handling instructions |
| `ORIGIN_FACILITY_ID` | varchar | 20 | Origin facility |
| `DESTINATION_FACILITY_ID` | varchar | 20 | Destination facility |
| `ORIGIN_CONTACT_MECH_ID` | varchar | 20 | Origin address |
| `ORIGIN_TELECOM_NUMBER_ID` | varchar | 20 | Origin phone |
| `DESTINATION_CONTACT_MECH_ID` | varchar | 20 | Destination address |
| `DESTINATION_TELECOM_NUMBER_ID` | varchar | 20 | Destination phone |
| `PARTY_ID_TO` | varchar | 20 | Second party of the relationship |
| `PARTY_ID_FROM` | varchar | 20 | First party of the relationship |
| `ADDITIONAL_SHIPPING_CHARGE` | numeric | 18,2 | Additional shipping charge |
| `CREATED_DATE` | timestamptz |  | Creation date |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Created by user |
| `LAST_MODIFIED_DATE` | timestamptz |  | Last modified date |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Last modified by user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SHIPMENT_TYPE_ID` | [`SHIPMENT_TYPE`](#shipment_type) | matches SHIPMENT_TYPE_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `ORIGIN_FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | matches FACILITY_ID |
| `DESTINATION_FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | matches FACILITY_ID |
| `ORIGIN_CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | matches CONTACT_MECH_ID |
| `DESTINATION_CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | matches CONTACT_MECH_ID |
| `ORIGIN_CONTACT_MECH_ID` | [`POSTAL_ADDRESS`](02-iletisim.md#postal_address) | matches CONTACT_MECH_ID |
| `ORIGIN_TELECOM_NUMBER_ID` | [`TELECOM_NUMBER`](02-iletisim.md#telecom_number) | matches CONTACT_MECH_ID |
| `DESTINATION_CONTACT_MECH_ID` | [`POSTAL_ADDRESS`](02-iletisim.md#postal_address) | matches CONTACT_MECH_ID |
| `DESTINATION_TELECOM_NUMBER_ID` | [`TELECOM_NUMBER`](02-iletisim.md#telecom_number) | matches CONTACT_MECH_ID |
| `PRIMARY_ORDER_ID` | [`ORDER_HEADER`](10-siparis.md#order_header) | matches ORDER_ID |
| `PRIMARY_RETURN_ID` | [`RETURN_HEADER`](12-iade.md#return_header) | matches RETURN_ID |
| `PICKLIST_BIN_ID` | [`PICKLIST_BIN`](#picklist_bin) | matches PICKLIST_BIN_ID |
| `PRIMARY_SHIP_GROUP_SEQ_ID` | [`ORDER_ITEM_SHIP_GROUP`](10-siparis.md#order_item_ship_group) | PRIMARY_ORDER_ID, PRIMARY_SHIP_GROUP_SEQ_ID match together |
| `PARTY_ID_TO` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `PARTY_ID_TO` | [`PERSON`](01-kisi.md#person) | matches PARTY_ID |
| `PARTY_ID_TO` | [`PARTY_GROUP`](01-kisi.md#party_group) | matches PARTY_ID |
| `PARTY_ID_FROM` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `PARTY_ID_FROM` | [`PERSON`](01-kisi.md#person) | matches PARTY_ID |
| `PARTY_ID_FROM` | [`PARTY_GROUP`](01-kisi.md#party_group) | matches PARTY_ID |

## SHIPMENT_TYPE_ATTR

Attributes of shipment types

**Primary key:** `SHIPMENT_TYPE_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SHIPMENT_TYPE_ID` | varchar | 20 | Shipment type |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SHIPMENT_TYPE_ID` | [`SHIPMENT_TYPE`](#shipment_type) | matches SHIPMENT_TYPE_ID |

## SHIPMENT_TYPE

Shipment types

**Primary key:** `SHIPMENT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SHIPMENT_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## SHIPMENT_STATUS

Shipment status history

**Primary key:** `STATUS_ID + SHIPMENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `STATUS_ID` | varchar | 20 | Status code |
| `SHIPMENT_ID` | varchar | 20 | Shipment |
| `STATUS_DATE` | timestamptz |  | Status date |
| `CHANGE_BY_USER_LOGIN_ID` | varchar | 255 | Changed by user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `SHIPMENT_ID` | [`SHIPMENT`](#shipment) | matches SHIPMENT_ID |
| `CHANGE_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |

## SHIPMENT_ATTRIBUTE

Attributes of shipment records

**Primary key:** `SHIPMENT_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SHIPMENT_ID` | varchar | 20 | Shipment |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |
| `ATTR_DESCRIPTION` | varchar | 255 | Attribute description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SHIPMENT_ID` | [`SHIPMENT`](#shipment) | matches SHIPMENT_ID |

## SHIPMENT_ITEM

Shipment lines

**Primary key:** `SHIPMENT_ID + SHIPMENT_ITEM_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SHIPMENT_ID` | varchar | 20 | Shipment |
| `SHIPMENT_ITEM_SEQ_ID` | varchar | 20 | Shipment line number |
| `PRODUCT_ID` | varchar | 20 | Product |
| `QUANTITY` | numeric | 18,6 | Quantity |
| `SHIPMENT_CONTENT_DESCRIPTION` | varchar | 255 | Shipment content description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SHIPMENT_ID` | [`SHIPMENT`](#shipment) | matches SHIPMENT_ID |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |

## SHIPMENT_ITEM_BILLING

Links between shipment lines and invoice lines

**Primary key:** `SHIPMENT_ID + SHIPMENT_ITEM_SEQ_ID + INVOICE_ID + INVOICE_ITEM_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SHIPMENT_ID` | varchar | 20 | Shipment |
| `SHIPMENT_ITEM_SEQ_ID` | varchar | 20 | Shipment line number |
| `INVOICE_ID` | varchar | 20 | Invoice |
| `INVOICE_ITEM_SEQ_ID` | varchar | 20 | Invoice line number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SHIPMENT_ID` | [`SHIPMENT`](#shipment) | matches SHIPMENT_ID |
| `SHIPMENT_ITEM_SEQ_ID` | [`SHIPMENT_ITEM`](#shipment_item) | SHIPMENT_ID, SHIPMENT_ITEM_SEQ_ID match together |
| `INVOICE_ID` | [`INVOICE`](14-fatura.md#invoice) | matches INVOICE_ID |
| `INVOICE_ITEM_SEQ_ID` | [`INVOICE_ITEM`](14-fatura.md#invoice_item) | INVOICE_ID, INVOICE_ITEM_SEQ_ID match together |

## SHIPMENT_ITEM_FEATURE

Product features of a shipment line

**Primary key:** `SHIPMENT_ID + SHIPMENT_ITEM_SEQ_ID + PRODUCT_FEATURE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SHIPMENT_ID` | varchar | 20 | Shipment |
| `SHIPMENT_ITEM_SEQ_ID` | varchar | 20 | Shipment line number |
| `PRODUCT_FEATURE_ID` | varchar | 20 | Product feature |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SHIPMENT_ID` | [`SHIPMENT`](#shipment) | matches SHIPMENT_ID |
| `SHIPMENT_ITEM_SEQ_ID` | [`SHIPMENT_ITEM`](#shipment_item) | SHIPMENT_ID, SHIPMENT_ITEM_SEQ_ID match together |
| `PRODUCT_FEATURE_ID` | [`PRODUCT_FEATURE`](05-kategori.md#product_feature) | matches PRODUCT_FEATURE_ID |

## SHIPMENT_RECEIPT

Goods receipts

**Primary key:** `RECEIPT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RECEIPT_ID` | varchar | 20 | Record ID (primary key) |
| `INVENTORY_ITEM_ID` | varchar | 20 | Inventory item |
| `PRODUCT_ID` | varchar | 20 | Product |
| `SHIPMENT_ID` | varchar | 20 | Shipment |
| `SHIPMENT_ITEM_SEQ_ID` | varchar | 20 | Shipment line number |
| `SHIPMENT_PACKAGE_SEQ_ID` | varchar | 20 | Package number |
| `ORDER_ID` | varchar | 20 | Order |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Order line number |
| `RETURN_ID` | varchar | 20 | Return |
| `RETURN_ITEM_SEQ_ID` | varchar | 20 | Return line number |
| `REJECTION_ID` | varchar | 20 | Rejection reason |
| `RECEIVED_BY_USER_LOGIN_ID` | varchar | 255 | Received by user |
| `DATETIME_RECEIVED` | timestamptz |  | Date and time received |
| `ITEM_DESCRIPTION` | varchar | 255 | Line description |
| `QUANTITY_ACCEPTED` | numeric | 18,6 | Quantity accepted |
| `QUANTITY_REJECTED` | numeric | 18,6 | Quantity rejected |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`INVENTORY_ITEM`](08-stok.md#inventory_item) | matches INVENTORY_ITEM_ID |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `SHIPMENT_PACKAGE_SEQ_ID` | [`SHIPMENT_PACKAGE`](#shipment_package) | SHIPMENT_ID, SHIPMENT_PACKAGE_SEQ_ID match together |
| `ORDER_ID` | [`ORDER_HEADER`](10-siparis.md#order_header) | matches ORDER_ID |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](10-siparis.md#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID match together |
| `REJECTION_ID` | [`REJECTION_REASON`](#rejection_reason) | matches REJECTION_ID |
| `RECEIVED_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |
| `SHIPMENT_ID` | [`SHIPMENT`](#shipment) | matches SHIPMENT_ID |
| `SHIPMENT_ITEM_SEQ_ID` | [`SHIPMENT_ITEM`](#shipment_item) | SHIPMENT_ID, SHIPMENT_ITEM_SEQ_ID match together |
| `RETURN_ITEM_SEQ_ID` | [`RETURN_ITEM`](12-iade.md#return_item) | RETURN_ID, RETURN_ITEM_SEQ_ID match together |

## SHIPMENT_PACKAGE

Packages of a shipment

**Primary key:** `SHIPMENT_ID + SHIPMENT_PACKAGE_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SHIPMENT_ID` | varchar | 20 | Shipment |
| `SHIPMENT_PACKAGE_SEQ_ID` | varchar | 20 | Package number |
| `SHIPMENT_BOX_TYPE_ID` | varchar | 20 | Shipment box type |
| `DATE_CREATED` | timestamptz |  | Creation date |
| `BOX_LENGTH` | numeric | 18,6 | Box length |
| `BOX_HEIGHT` | numeric | 18,6 | Box height |
| `BOX_WIDTH` | numeric | 18,6 | Box width |
| `DIMENSION_UOM_ID` | varchar | 20 | Dimension unit |
| `WEIGHT` | numeric | 18,6 | Weight |
| `WEIGHT_UOM_ID` | varchar | 20 | Weight unit |
| `INSURED_VALUE` | numeric | 18,2 | Insured value |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SHIPMENT_ID` | [`SHIPMENT`](#shipment) | matches SHIPMENT_ID |
| `SHIPMENT_BOX_TYPE_ID` | [`SHIPMENT_BOX_TYPE`](#shipment_box_type) | matches SHIPMENT_BOX_TYPE_ID |
| `DIMENSION_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `WEIGHT_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |

## SHIPMENT_PACKAGE_CONTENT

Contents of a package

**Primary key:** `SHIPMENT_ID + SHIPMENT_PACKAGE_SEQ_ID + SHIPMENT_ITEM_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SHIPMENT_ID` | varchar | 20 | Shipment |
| `SHIPMENT_PACKAGE_SEQ_ID` | varchar | 20 | Package number |
| `SHIPMENT_ITEM_SEQ_ID` | varchar | 20 | Shipment line number |
| `QUANTITY` | numeric | 18,6 | Quantity |
| `SUB_PRODUCT_ID` | varchar | 20 | Sub-product |
| `SUB_PRODUCT_QUANTITY` | numeric | 18,6 | Sub-product quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SHIPMENT_PACKAGE_SEQ_ID` | [`SHIPMENT_PACKAGE`](#shipment_package) | SHIPMENT_ID, SHIPMENT_PACKAGE_SEQ_ID match together |
| `SHIPMENT_ID` | [`SHIPMENT`](#shipment) | matches SHIPMENT_ID |
| `SHIPMENT_ITEM_SEQ_ID` | [`SHIPMENT_ITEM`](#shipment_item) | SHIPMENT_ID, SHIPMENT_ITEM_SEQ_ID match together |
| `SUB_PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |

## SHIPMENT_PACKAGE_ROUTE_SEG

Transport and tracking details of a package

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `SHIPMENT_ID + SHIPMENT_PACKAGE_SEQ_ID + SHIPMENT_ROUTE_SEGMENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SHIPMENT_ID` | varchar | 20 | Shipment |
| `SHIPMENT_PACKAGE_SEQ_ID` | varchar | 20 | Package number |
| `SHIPMENT_ROUTE_SEGMENT_ID` | varchar | 20 | Route segment number |
| `TRACKING_CODE` | varchar | 60 | Tracking number |
| `BOX_NUMBER` | varchar | 60 | Box number |
| `LABEL_IMAGE` | bytea |  | Label image |
| `LABEL_PRINTED` | char | 1 | Label printed? (`Y`, `N`) |
| `PACKAGE_TRANSPORT_COST` | numeric | 18,2 | Package transport cost |
| `PACKAGE_SERVICE_COST` | numeric | 18,2 | Package service cost |
| `PACKAGE_OTHER_COST` | numeric | 18,2 | Package other cost |
| `COD_AMOUNT` | numeric | 18,2 | Cash on delivery amount |
| `INSURED_AMOUNT` | numeric | 18,2 | Insured amount |
| `CURRENCY_UOM_ID` | varchar | 20 | Currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SHIPMENT_PACKAGE_SEQ_ID` | [`SHIPMENT_PACKAGE`](#shipment_package) | SHIPMENT_ID, SHIPMENT_PACKAGE_SEQ_ID match together |
| `SHIPMENT_ID` | [`SHIPMENT`](#shipment) | matches SHIPMENT_ID |
| `SHIPMENT_ROUTE_SEGMENT_ID` | [`SHIPMENT_ROUTE_SEGMENT`](#shipment_route_segment) | SHIPMENT_ID, SHIPMENT_ROUTE_SEGMENT_ID match together |
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |

## SHIPMENT_ROUTE_SEGMENT

Route segments of a shipment

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `SHIPMENT_ID + SHIPMENT_ROUTE_SEGMENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SHIPMENT_ID` | varchar | 20 | Shipment |
| `SHIPMENT_ROUTE_SEGMENT_ID` | varchar | 20 | Route segment number |
| `DELIVERY_ID` | varchar | 20 | Delivery |
| `ORIGIN_FACILITY_ID` | varchar | 20 | Origin facility |
| `DEST_FACILITY_ID` | varchar | 20 | Destination facility |
| `ORIGIN_CONTACT_MECH_ID` | varchar | 20 | Origin address |
| `ORIGIN_TELECOM_NUMBER_ID` | varchar | 20 | Origin phone |
| `DEST_CONTACT_MECH_ID` | varchar | 20 | Destination address |
| `DEST_TELECOM_NUMBER_ID` | varchar | 20 | Destination phone |
| `CARRIER_PARTY_ID` | varchar | 20 | Carrier |
| `SHIPMENT_METHOD_TYPE_ID` | varchar | 20 | Shipment method type |
| `CARRIER_SERVICE_STATUS_ID` | varchar | 20 | Carrier service status |
| `BILLING_WEIGHT` | numeric | 18,6 | Billing weight |
| `BILLING_WEIGHT_UOM_ID` | varchar | 20 | Billing weight unit |
| `ACTUAL_TRANSPORT_COST` | numeric | 18,2 | Actual transport cost |
| `ACTUAL_SERVICE_COST` | numeric | 18,2 | Actual service cost |
| `ACTUAL_OTHER_COST` | numeric | 18,2 | Actual other cost |
| `ACTUAL_COST` | numeric | 18,2 | Actual cost |
| `CURRENCY_UOM_ID` | varchar | 20 | Currency |
| `ACTUAL_START_DATE` | timestamptz |  | Actual start date |
| `ACTUAL_ARRIVAL_DATE` | timestamptz |  | Actual arrival date |
| `ESTIMATED_START_DATE` | timestamptz |  | Estimated start date |
| `ESTIMATED_ARRIVAL_DATE` | timestamptz |  | Estimated arrival date |
| `TRACKING_ID_NUMBER` | varchar | 60 | Tracking number |
| `UPDATED_BY_USER_LOGIN_ID` | varchar | 255 | Updated by user |
| `LAST_UPDATED_DATE` | timestamptz |  | Last updated date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SHIPMENT_ID` | [`SHIPMENT`](#shipment) | matches SHIPMENT_ID |
| `DELIVERY_ID` | [`DELIVERY`](#delivery) | matches DELIVERY_ID |
| `CARRIER_PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `CARRIER_PARTY_ID` | [`PERSON`](01-kisi.md#person) | matches PARTY_ID |
| `CARRIER_PARTY_ID` | [`PARTY_GROUP`](01-kisi.md#party_group) | matches PARTY_ID |
| `SHIPMENT_METHOD_TYPE_ID` | [`SHIPMENT_METHOD_TYPE`](#shipment_method_type) | matches SHIPMENT_METHOD_TYPE_ID |
| `ORIGIN_FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | matches FACILITY_ID |
| `DEST_FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | matches FACILITY_ID |
| `ORIGIN_CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | matches CONTACT_MECH_ID |
| `DEST_CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | matches CONTACT_MECH_ID |
| `ORIGIN_CONTACT_MECH_ID` | [`POSTAL_ADDRESS`](02-iletisim.md#postal_address) | matches CONTACT_MECH_ID |
| `ORIGIN_TELECOM_NUMBER_ID` | [`TELECOM_NUMBER`](02-iletisim.md#telecom_number) | matches CONTACT_MECH_ID |
| `DEST_CONTACT_MECH_ID` | [`POSTAL_ADDRESS`](02-iletisim.md#postal_address) | matches CONTACT_MECH_ID |
| `DEST_TELECOM_NUMBER_ID` | [`TELECOM_NUMBER`](02-iletisim.md#telecom_number) | matches CONTACT_MECH_ID |
| `CARRIER_SERVICE_STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `BILLING_WEIGHT_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |

## SHIPMENT_CONTACT_MECH

Contact details of a shipment

**Primary key:** `SHIPMENT_ID + SHIPMENT_CONTACT_MECH_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SHIPMENT_ID` | varchar | 20 | Shipment |
| `SHIPMENT_CONTACT_MECH_TYPE_ID` | varchar | 20 | Type code |
| `CONTACT_MECH_ID` | varchar | 20 | Contact detail |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SHIPMENT_ID` | [`SHIPMENT`](#shipment) | matches SHIPMENT_ID |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | matches CONTACT_MECH_ID |
| `SHIPMENT_CONTACT_MECH_TYPE_ID` | [`SHIPMENT_CONTACT_MECH_TYPE`](#shipment_contact_mech_type) | matches SHIPMENT_CONTACT_MECH_TYPE_ID |

## SHIPMENT_COST_ESTIMATE

Rules for estimating shipping costs

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `SHIPMENT_COST_ESTIMATE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SHIPMENT_COST_ESTIMATE_ID` | varchar | 20 | Record ID (primary key) |
| `SHIPMENT_METHOD_TYPE_ID` | varchar | 20 | Shipment method type |
| `CARRIER_PARTY_ID` | varchar | 20 | Carrier |
| `CARRIER_ROLE_TYPE_ID` | varchar | 20 | Role of the carrier |
| `PRODUCT_STORE_ID` | varchar | 20 | Product store |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `GEO_ID_TO` | varchar | 20 | Second region |
| `GEO_ID_FROM` | varchar | 20 | From region |
| `WEIGHT_UOM_ID` | varchar | 20 | Weight unit |
| `QUANTITY_BREAK_ID` | varchar | 20 | Quantity break |
| `QUANTITY_UOM_ID` | varchar | 20 | Quantity unit |
| `PRICE_UOM_ID` | varchar | 20 | Price currency |
| `PRODUCT_FEATURE_GROUP_ID` | varchar | 20 | Product feature group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CARRIER_ROLE_TYPE_ID` | [`CARRIER_SHIPMENT_METHOD`](#carrier_shipment_method) | SHIPMENT_METHOD_TYPE_ID, CARRIER_PARTY_ID, CARRIER_ROLE_TYPE_ID match together |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |
| `WEIGHT_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `QUANTITY_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `PRICE_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `GEO_ID_TO` | [`GEO`](23-ortak.md#geo) | matches GEO_ID |
| `GEO_ID_FROM` | [`GEO`](23-ortak.md#geo) | matches GEO_ID |
| `QUANTITY_BREAK_ID` | [`QUANTITY_BREAK`](06-fiyat.md#quantity_break) | matches QUANTITY_BREAK_ID |

## SHIPMENT_TIME_ESTIMATE

Estimated transport times

**Primary key:** `SHIPMENT_METHOD_TYPE_ID + PARTY_ID + ROLE_TYPE_ID + GEO_ID_TO + GEO_ID_FROM + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SHIPMENT_METHOD_TYPE_ID` | varchar | 20 | Shipment method type |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `GEO_ID_TO` | varchar | 20 | Second region |
| `GEO_ID_FROM` | varchar | 20 | From region |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `LEAD_TIME` | numeric | 18,6 | Lead time |
| `LEAD_TIME_UOM_ID` | varchar | 20 | Lead time unit |
| `SEQUENCE_NUMBER` | numeric | 20,0 | Sequence number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ROLE_TYPE_ID` | [`CARRIER_SHIPMENT_METHOD`](#carrier_shipment_method) | SHIPMENT_METHOD_TYPE_ID, PARTY_ID, ROLE_TYPE_ID match together |
| `GEO_ID_TO` | [`GEO`](23-ortak.md#geo) | matches GEO_ID |
| `GEO_ID_FROM` | [`GEO`](23-ortak.md#geo) | matches GEO_ID |
| `LEAD_TIME_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |

## SHIPMENT_GATEWAY_CONFIG

Carrier connection settings

**Primary key:** `SHIPMENT_GATEWAY_CONFIG_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SHIPMENT_GATEWAY_CONFIG_ID` | varchar | 20 | Record ID (primary key) |
| `SHIPMENT_GATEWAY_CONF_TYPE_ID` | varchar | 20 | Type code |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SHIPMENT_GATEWAY_CONF_TYPE_ID` | [`SHIPMENT_GATEWAY_CONFIG_TYPE`](#shipment_gateway_config_type) | matches SHIPMENT_GATEWAY_CONF_TYPE_ID |

## SHIPMENT_GATEWAY_CONFIG_TYPE

Carrier connection types

**Primary key:** `SHIPMENT_GATEWAY_CONF_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SHIPMENT_GATEWAY_CONF_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## SHIPMENT_METHOD_TYPE

Shipment methods

**Primary key:** `SHIPMENT_METHOD_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SHIPMENT_METHOD_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |

## SHIPMENT_BOX_TYPE

Box types

**Primary key:** `SHIPMENT_BOX_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SHIPMENT_BOX_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |
| `DIMENSION_UOM_ID` | varchar | 20 | Dimension unit |
| `BOX_LENGTH` | numeric | 18,6 | Box length |
| `BOX_WIDTH` | numeric | 18,6 | Box width |
| `BOX_HEIGHT` | numeric | 18,6 | Box height |
| `WEIGHT_UOM_ID` | varchar | 20 | Weight unit |
| `BOX_WEIGHT` | numeric | 18,6 | Box weight |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DIMENSION_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `WEIGHT_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |

## CARRIER_SHIPMENT_METHOD

Shipment methods of a carrier

**Primary key:** `SHIPMENT_METHOD_TYPE_ID + PARTY_ID + ROLE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SHIPMENT_METHOD_TYPE_ID` | varchar | 20 | Shipment method type |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `SEQUENCE_NUMBER` | numeric | 20,0 | Sequence number |
| `CARRIER_SERVICE_CODE` | varchar | 60 | Service code of the carrier |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SHIPMENT_METHOD_TYPE_ID` | [`SHIPMENT_METHOD_TYPE`](#shipment_method_type) | matches SHIPMENT_METHOD_TYPE_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |

## CARRIER_SHIPMENT_BOX_TYPE

Box types of a carrier

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `SHIPMENT_BOX_TYPE_ID + PARTY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SHIPMENT_BOX_TYPE_ID` | varchar | 20 | Shipment box type |
| `PARTY_ID` | varchar | 20 | Party |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SHIPMENT_BOX_TYPE_ID` | [`SHIPMENT_BOX_TYPE`](#shipment_box_type) | matches SHIPMENT_BOX_TYPE_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |

## DELIVERY

Vehicle deliveries

**Primary key:** `DELIVERY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DELIVERY_ID` | varchar | 20 | Record ID (primary key) |
| `ORIGIN_FACILITY_ID` | varchar | 20 | Origin facility |
| `DEST_FACILITY_ID` | varchar | 20 | Destination facility |
| `ACTUAL_START_DATE` | timestamptz |  | Actual start date |
| `ACTUAL_ARRIVAL_DATE` | timestamptz |  | Actual arrival date |
| `ESTIMATED_START_DATE` | timestamptz |  | Estimated start date |
| `ESTIMATED_ARRIVAL_DATE` | timestamptz |  | Estimated arrival date |
| `FIXED_ASSET_ID` | varchar | 20 | Fixed asset |
| `START_MILEAGE` | numeric | 18,6 | Start mileage |
| `END_MILEAGE` | numeric | 18,6 | End mileage |
| `FUEL_USED` | numeric | 18,6 | Fuel used |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](17-varlik.md#fixed_asset) | matches FIXED_ASSET_ID |
| `ORIGIN_FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | matches FACILITY_ID |
| `DEST_FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | matches FACILITY_ID |

## SHIPPING_DOCUMENT

Shipping documents

**Primary key:** `DOCUMENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DOCUMENT_ID` | varchar | 20 | Document |
| `SHIPMENT_ID` | varchar | 20 | Shipment |
| `SHIPMENT_ITEM_SEQ_ID` | varchar | 20 | Shipment line number |
| `SHIPMENT_PACKAGE_SEQ_ID` | varchar | 20 | Package number |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DOCUMENT_ID` | [`DOCUMENT`](22-icerik.md#document) | matches DOCUMENT_ID |
| `SHIPMENT_ITEM_SEQ_ID` | [`SHIPMENT_ITEM`](#shipment_item) | SHIPMENT_ID, SHIPMENT_ITEM_SEQ_ID match together |
| `SHIPMENT_PACKAGE_SEQ_ID` | [`SHIPMENT_PACKAGE`](#shipment_package) | SHIPMENT_ID, SHIPMENT_PACKAGE_SEQ_ID match together |

## ITEM_ISSUANCE

Stock issues to orders or work

**Primary key:** `ITEM_ISSUANCE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ITEM_ISSUANCE_ID` | varchar | 20 | Record ID (primary key) |
| `ORDER_ID` | varchar | 20 | Order |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Order line number |
| `SHIP_GROUP_SEQ_ID` | varchar | 20 | Ship group number |
| `INVENTORY_ITEM_ID` | varchar | 20 | Inventory item |
| `SHIPMENT_ID` | varchar | 20 | Shipment |
| `SHIPMENT_ITEM_SEQ_ID` | varchar | 20 | Shipment line number |
| `FIXED_ASSET_ID` | varchar | 20 | Fixed asset |
| `MAINT_HIST_SEQ_ID` | varchar | 20 | Maintenance number |
| `ISSUED_DATE_TIME` | timestamptz |  | Date and time issued |
| `ISSUED_BY_USER_LOGIN_ID` | varchar | 255 | Issued by user |
| `QUANTITY` | numeric | 18,6 | Quantity |
| `CANCEL_QUANTITY` | numeric | 18,6 | Cancelled quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `INVENTORY_ITEM_ID` | [`INVENTORY_ITEM`](08-stok.md#inventory_item) | matches INVENTORY_ITEM_ID |
| `INVENTORY_ITEM_ID` | [`ORDER_ITEM_SHIP_GRP_INV_RES`](10-siparis.md#order_item_ship_grp_inv_res) | ORDER_ID, ORDER_ITEM_SEQ_ID, SHIP_GROUP_SEQ_ID, INVENTORY_ITEM_ID match together |
| `SHIPMENT_ID` | [`SHIPMENT`](#shipment) | matches SHIPMENT_ID |
| `SHIPMENT_ITEM_SEQ_ID` | [`SHIPMENT_ITEM`](#shipment_item) | SHIPMENT_ID, SHIPMENT_ITEM_SEQ_ID match together |
| `MAINT_HIST_SEQ_ID` | [`FIXED_ASSET_MAINT`](17-varlik.md#fixed_asset_maint) | FIXED_ASSET_ID, MAINT_HIST_SEQ_ID match together |
| `ORDER_ID` | [`ORDER_HEADER`](10-siparis.md#order_header) | matches ORDER_ID |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](10-siparis.md#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID match together |
| `ISSUED_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |

## ITEM_ISSUANCE_ROLE

Parties of item issuance records and their roles

**Primary key:** `ITEM_ISSUANCE_ID + PARTY_ID + ROLE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ITEM_ISSUANCE_ID` | varchar | 20 | Item issuance |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITEM_ISSUANCE_ID` | [`ITEM_ISSUANCE`](#item_issuance) | matches ITEM_ISSUANCE_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |

## PICKLIST

Picklists

**Primary key:** `PICKLIST_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PICKLIST_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |
| `FACILITY_ID` | varchar | 20 | Facility |
| `SHIPMENT_METHOD_TYPE_ID` | varchar | 20 | Shipment method type |
| `STATUS_ID` | varchar | 20 | Status code |
| `PICKLIST_DATE` | timestamptz |  | Picklist date |
| `CREATED_DATE` | timestamptz |  | Creation date |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Created by user |
| `LAST_MODIFIED_DATE` | timestamptz |  | Last modified date |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Last modified by user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | matches FACILITY_ID |
| `SHIPMENT_METHOD_TYPE_ID` | [`SHIPMENT_METHOD_TYPE`](#shipment_method_type) | matches SHIPMENT_METHOD_TYPE_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |

## PICKLIST_STATUS

Picklist status history

**Primary key:** `PICKLIST_ID + STATUS_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PICKLIST_ID` | varchar | 20 | Picklist |
| `STATUS_DATE` | timestamptz |  | Status date |
| `CHANGE_BY_USER_LOGIN_ID` | varchar | 255 | Changed by user |
| `STATUS_ID` | varchar | 20 | Status code |
| `STATUS_ID_TO` | varchar | 20 | New status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PICKLIST_ID` | [`PICKLIST`](#picklist) | matches PICKLIST_ID |
| `CHANGE_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `STATUS_ID_TO` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |

## PICKLIST_ROLE

Parties of picklist records and their roles

**Primary key:** `PICKLIST_ID + PARTY_ID + ROLE_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PICKLIST_ID` | varchar | 20 | Picklist |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Created by user |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Last modified by user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PICKLIST_ID` | [`PICKLIST`](#picklist) | matches PICKLIST_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |
| `LAST_MODIFIED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |

## PICKLIST_BIN

Bins of a picklist

**Primary key:** `PICKLIST_BIN_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PICKLIST_BIN_ID` | varchar | 20 | Record ID (primary key) |
| `PICKLIST_ID` | varchar | 20 | Picklist |
| `BIN_LOCATION_NUMBER` | numeric | 20,0 | Bin location number |
| `PRIMARY_ORDER_ID` | varchar | 20 | Primary order |
| `PRIMARY_SHIP_GROUP_SEQ_ID` | varchar | 20 | Primary ship group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PICKLIST_ID` | [`PICKLIST`](#picklist) | matches PICKLIST_ID |
| `PRIMARY_SHIP_GROUP_SEQ_ID` | [`ORDER_ITEM_SHIP_GROUP`](10-siparis.md#order_item_ship_group) | PRIMARY_ORDER_ID, PRIMARY_SHIP_GROUP_SEQ_ID match together |
| `PRIMARY_ORDER_ID` | [`ORDER_HEADER`](10-siparis.md#order_header) | matches ORDER_ID |

## PICKLIST_ITEM

Picklist lines

**Primary key:** `PICKLIST_BIN_ID + ORDER_ID + ORDER_ITEM_SEQ_ID + SHIP_GROUP_SEQ_ID + INVENTORY_ITEM_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PICKLIST_BIN_ID` | varchar | 20 | Picklist bin |
| `ORDER_ID` | varchar | 20 | Order |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Order line number |
| `SHIP_GROUP_SEQ_ID` | varchar | 20 | Ship group number |
| `INVENTORY_ITEM_ID` | varchar | 20 | Inventory item |
| `ITEM_STATUS_ID` | varchar | 20 | Line status |
| `QUANTITY` | numeric | 18,6 | Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PICKLIST_BIN_ID` | [`PICKLIST_BIN`](#picklist_bin) | matches PICKLIST_BIN_ID |
| `SHIP_GROUP_SEQ_ID` | [`ORDER_ITEM_SHIP_GROUP`](10-siparis.md#order_item_ship_group) | ORDER_ID, SHIP_GROUP_SEQ_ID match together |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](10-siparis.md#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID match together |
| `ORDER_ID` | [`ORDER_HEADER`](10-siparis.md#order_header) | matches ORDER_ID |
| `ITEM_STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `INVENTORY_ITEM_ID` | [`INVENTORY_ITEM`](08-stok.md#inventory_item) | matches INVENTORY_ITEM_ID |
| `INVENTORY_ITEM_ID` | [`ORDER_ITEM_SHIP_GRP_INV_RES`](10-siparis.md#order_item_ship_grp_inv_res) | ORDER_ID, ORDER_ITEM_SEQ_ID, SHIP_GROUP_SEQ_ID, INVENTORY_ITEM_ID match together |

## REJECTION_REASON

Rejection reasons at receipt

**Primary key:** `REJECTION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `REJECTION_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## SHIPMENT_RECEIPT_ROLE

Parties of a goods receipt and their roles

**Primary key:** `RECEIPT_ID + PARTY_ID + ROLE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RECEIPT_ID` | varchar | 20 | Receipt number |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `RECEIPT_ID` | [`SHIPMENT_RECEIPT`](#shipment_receipt) | matches RECEIPT_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |

## SHIPMENT_CONTACT_MECH_TYPE

Shipment contact types

**Primary key:** `SHIPMENT_CONTACT_MECH_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SHIPMENT_CONTACT_MECH_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |
