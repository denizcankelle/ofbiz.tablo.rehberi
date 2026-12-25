-- Bir müşterinin faturaları, tahsilatları ve yürüyen bakiyesi; PARTY_ID değerini değiştirin. Tek para birimi varsayılır
WITH h AS (
    SELECT CAST(i.INVOICE_DATE AS DATE) AS tarih, i.INVOICE_ID AS belge,
           (SELECT SUM(ROUND(COALESCE(ii.QUANTITY, 1) * ii.AMOUNT, 2)) FROM INVOICE_ITEM ii WHERE ii.INVOICE_ID = i.INVOICE_ID) AS tutar
    FROM INVOICE i
    WHERE i.INVOICE_TYPE_ID = 'SALES_INVOICE' AND i.PARTY_ID_FROM = 'Company' AND i.PARTY_ID = 'DemoCustomer'
      AND i.STATUS_ID NOT IN ('INVOICE_IN_PROCESS', 'INVOICE_CANCELLED')
    UNION ALL
    SELECT CAST(p.EFFECTIVE_DATE AS DATE), p.PAYMENT_ID, -p.AMOUNT
    FROM PAYMENT p
    WHERE p.PARTY_ID_FROM = 'DemoCustomer' AND p.PARTY_ID_TO = 'Company' AND p.STATUS_ID IN ('PMNT_RECEIVED', 'PMNT_CONFIRMED')
)
SELECT h.tarih, h.belge, h.tutar,
       SUM(h.tutar) OVER (ORDER BY h.tarih, h.belge) AS bakiye
FROM h
ORDER BY h.tarih, h.belge;
