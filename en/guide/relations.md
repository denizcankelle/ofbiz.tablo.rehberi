# Table Relations

[← Home](../README.md)

The relations come from the table definitions of OFBiz. The joining field is usually the name of the target table followed by `_ID`.

## Sales and purchasing

```mermaid
erDiagram
    PARTY ||--o{ ORDER_ROLE : "PARTY_ID"
    ORDER_HEADER ||--o{ ORDER_ROLE : "ORDER_ID"
    ORDER_HEADER ||--o{ ORDER_ITEM : "ORDER_ID"
    ORDER_HEADER ||--o{ ORDER_ADJUSTMENT : "ORDER_ID"
    PRODUCT ||--o{ ORDER_ITEM : "PRODUCT_ID"
    ORDER_ITEM ||--o{ ITEM_ISSUANCE : "ORDER_ID, ORDER_ITEM_SEQ_ID"
    SHIPMENT ||--o{ ITEM_ISSUANCE : "SHIPMENT_ID"
    ORDER_ITEM ||--o{ ORDER_ITEM_BILLING : "ORDER_ID, ORDER_ITEM_SEQ_ID"
    INVOICE ||--o{ ORDER_ITEM_BILLING : "INVOICE_ID"
```

## Invoices and payments

```mermaid
erDiagram
    PARTY ||--o{ INVOICE : "PARTY_ID, PARTY_ID_FROM"
    INVOICE ||--o{ INVOICE_ITEM : "INVOICE_ID"
    INVOICE ||--o{ PAYMENT_APPLICATION : "INVOICE_ID"
    PAYMENT ||--o{ PAYMENT_APPLICATION : "PAYMENT_ID"
    INVOICE ||--o{ ACCTG_TRANS : "INVOICE_ID"
    PAYMENT ||--o{ ACCTG_TRANS : "PAYMENT_ID"
    ACCTG_TRANS ||--o{ ACCTG_TRANS_ENTRY : "ACCTG_TRANS_ID"
    GL_ACCOUNT ||--o{ ACCTG_TRANS_ENTRY : "GL_ACCOUNT_ID"
```

## Stock and manufacturing

```mermaid
erDiagram
    PRODUCT ||--o{ INVENTORY_ITEM : "PRODUCT_ID"
    FACILITY ||--o{ INVENTORY_ITEM : "FACILITY_ID"
    INVENTORY_ITEM ||--o{ INVENTORY_ITEM_DETAIL : "INVENTORY_ITEM_ID"
    PRODUCT ||--o{ PRODUCT_ASSOC : "PRODUCT_ID, PRODUCT_ID_TO"
    WORK_EFFORT ||--o{ WORK_EFFORT_GOOD_STANDARD : "WORK_EFFORT_ID"
    PRODUCT ||--o{ WORK_EFFORT_GOOD_STANDARD : "PRODUCT_ID"
```

## Parties and addresses

```mermaid
erDiagram
    PARTY ||--o{ PERSON : "PARTY_ID"
    PARTY ||--o{ PARTY_GROUP : "PARTY_ID"
    PARTY ||--o{ PARTY_ROLE : "PARTY_ID"
    PARTY ||--o{ PARTY_CONTACT_MECH : "PARTY_ID"
    CONTACT_MECH ||--o{ PARTY_CONTACT_MECH : "CONTACT_MECH_ID"
    CONTACT_MECH ||--o{ POSTAL_ADDRESS : "CONTACT_MECH_ID"
    CONTACT_MECH ||--o{ TELECOM_NUMBER : "CONTACT_MECH_ID"
```
