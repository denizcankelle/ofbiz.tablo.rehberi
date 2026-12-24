-- Open sales invoices and ageing. The invoice date is used when there is no due date
WITH k AS (
    SELECT i.PARTY_ID, i.CURRENCY_UOM_ID,
           DATE '2026-12-31' - CAST(COALESCE(i.DUE_DATE, i.INVOICE_DATE) AS DATE) AS days,
           COALESCE((SELECT SUM(ROUND(COALESCE(ii.QUANTITY, 1) * ii.AMOUNT, 2)) FROM INVOICE_ITEM ii WHERE ii.INVOICE_ID = i.INVOICE_ID), 0)
           - COALESCE((SELECT SUM(pa.AMOUNT_APPLIED)
                       FROM PAYMENT_APPLICATION pa
                       LEFT JOIN PAYMENT p ON p.PAYMENT_ID = pa.PAYMENT_ID
                       WHERE pa.INVOICE_ID = i.INVOICE_ID
                         AND (p.PAYMENT_ID IS NULL OR p.STATUS_ID IN ('PMNT_RECEIVED', 'PMNT_SENT', 'PMNT_CONFIRMED'))), 0) AS remaining
    FROM INVOICE i
    WHERE i.PARTY_ID_FROM = 'Company' AND i.INVOICE_TYPE_ID = 'SALES_INVOICE'
      AND i.STATUS_ID IN ('INVOICE_READY', 'INVOICE_SENT', 'INVOICE_RECEIVED')
)
SELECT k.PARTY_ID AS customer_code, COALESCE(pg.GROUP_NAME, TRIM(CONCAT(pr.FIRST_NAME, ' ', pr.LAST_NAME))) AS customer, k.CURRENCY_UOM_ID,
       SUM(k.remaining) AS total,
       SUM(CASE WHEN k.days <= 0 THEN k.remaining ELSE 0 END) AS not_due,
       SUM(CASE WHEN k.days BETWEEN 1 AND 30 THEN k.remaining ELSE 0 END) AS days_1_30,
       SUM(CASE WHEN k.days BETWEEN 31 AND 60 THEN k.remaining ELSE 0 END) AS days_31_60,
       SUM(CASE WHEN k.days BETWEEN 61 AND 90 THEN k.remaining ELSE 0 END) AS days_61_90,
       SUM(CASE WHEN k.days > 90 THEN k.remaining ELSE 0 END) AS over_90_days
FROM k
LEFT JOIN PARTY_GROUP pg ON pg.PARTY_ID = k.PARTY_ID
LEFT JOIN PERSON pr ON pr.PARTY_ID = k.PARTY_ID
GROUP BY k.PARTY_ID, COALESCE(pg.GROUP_NAME, TRIM(CONCAT(pr.FIRST_NAME, ' ', pr.LAST_NAME))), k.CURRENCY_UOM_ID
HAVING SUM(k.remaining) <> 0
ORDER BY 4 DESC, 1;
