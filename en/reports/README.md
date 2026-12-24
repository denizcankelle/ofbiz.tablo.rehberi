# Reports

[← Home](../README.md)

| Report | What it shows |
|---|---|
| [Customer ageing](01-musteri-yaslandirma.sql) | Open invoices by days overdue: 30/60/90 |
| [Payables](02-tedarikci-borclari.sql) | Unpaid purchase invoices |
| [Stock on hand](03-stok-durumu.sql) | Quantity on hand and available by facility |
| [Low stock](04-kritik-stok.sql) | Products below their minimum stock |
| [Open sales orders](05-acik-siparisler.sql) | Order lines not shipped yet |
| [Open purchase orders](06-acik-satinalma-siparisleri.sql) | Purchase order lines not received yet |
| [Monthly sales](07-aylik-satis.sql) | Monthly sales without tax, net of customer returns |
| [Best-selling products](08-en-cok-satan-urunler.sql) | Invoiced quantity and amount by product |
| [Slow-moving stock](09-hareketsiz-stok.sql) | Products not issued to orders for 180 days |
| [Trial balance](10-mizan.sql) | Debit, credit and balance by account |
| [Receipts and payments](11-tahsilat-odeme.sql) | Receipts and payments by payment method |
| [Open production runs](12-acik-uretim-emirleri.sql) | Unfinished production runs and quantity produced |

## Before you run them

- The queries are for **PostgreSQL**.
- Replace `Company` with the `PARTY_ID` of your own company.
- Amounts are in the currency of the document. The trial balance is in the accounting currency.
- Change the dates inside the query.
- The queries do not apply the permissions of OFBiz. Use a database user with read-only rights.
