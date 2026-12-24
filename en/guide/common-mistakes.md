# Common Mistakes

[← Home](../README.md)

## There is no invoice total in the table

[`INVOICE`](../modules/14-fatura.md#invoice) has no total field. The total is worked out from the lines. An empty `QUANTITY` counts as 1.

```sql
SELECT INVOICE_ID, SUM(ROUND(COALESCE(QUANTITY, 1) * AMOUNT, 2)) AS toplam
FROM INVOICE_ITEM
GROUP BY INVOICE_ID;
```

## Customers and suppliers are mixed up

On a sales invoice your company is in `PARTY_ID_FROM` and the customer in `PARTY_ID`. On a purchase invoice it is the other way round.

## The customer name is empty

The names of people are in [`PERSON`](../modules/01-kisi.md#person) and of organizations in [`PARTY_GROUP`](../modules/01-kisi.md#party_group). Use a `LEFT JOIN` to both.

## Order lines are repeated

An order has several roles in [`ORDER_ROLE`](../modules/10-siparis.md#order_role). Choose one `ROLE_TYPE_ID` when joining: `BILL_TO_CUSTOMER` for the customer, `BILL_FROM_VENDOR` for the supplier.

## Old prices are returned too

A price is not deleted; it is closed with `THRU_DATE`. Filter by date for the current one.

## The sales total includes tax

Tax, shipping and discounts are written as invoice lines. Use `INVOICE_ITEM_TYPE_ID` to tell them apart; tax lines have `TAX` in the type.

## Quantity on hand and available differ

`QUANTITY_ON_HAND_TOTAL` is what is in the warehouse. `AVAILABLE_TO_PROMISE_TOTAL` excludes what is reserved for orders.

## The trial balance has missing or extra entries

Take only posted (`IS_POSTED = 'Y'`) and actual (`GL_FISCAL_TYPE_ID = 'ACTUAL'`) transactions.
