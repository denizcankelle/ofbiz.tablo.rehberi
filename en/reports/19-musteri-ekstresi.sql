-- Invoices, receipts and running balance of a customer; change PARTY_ID. A single currency is assumed
WITH h AS (
    SELECT CAST(i.INVOICE_DATE AS DATE) AS move_date, i.INVOICE_ID AS document,
           (SELECT SUM(ROUND(COALESCE(ii.QUANTITY, 1) * ii.AMOUNT, 2)) FROM INVOICE_ITEM ii WHERE ii.INVOICE_ID = i.INVOICE_ID) AS amount
    FROM INVOICE i
    WHERE i.INVOICE_TYPE_ID = 'SALES_INVOICE' AND i.PARTY_ID_FROM = 'Company' AND i.PARTY_ID = 'DemoCustomer'
      AND i.STATUS_ID NOT IN ('INVOICE_IN_PROCESS', 'INVOICE_CANCELLED')
    UNION ALL
    SELECT CAST(p.EFFECTIVE_DATE AS DATE), p.PAYMENT_ID, -p.AMOUNT
    FROM PAYMENT p
    WHERE p.PARTY_ID_FROM = 'DemoCustomer' AND p.PARTY_ID_TO = 'Company' AND p.STATUS_ID IN ('PMNT_RECEIVED', 'PMNT_CONFIRMED')
)
SELECT h.move_date, h.document, h.amount,
       SUM(h.amount) OVER (ORDER BY h.move_date, h.document) AS balance
FROM h
ORDER BY h.move_date, h.document;
