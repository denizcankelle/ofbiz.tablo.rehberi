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
| [Sales price list](13-satis-fiyat-listesi.sql) | Current list and default prices of products |
| [Shipments not invoiced](14-faturalanmamis-sevkiyatlar.sql) | Sales lines issued from stock but not invoiced |
| [Customer returns](15-musteri-iadeleri.sql) | Returned quantity by product and reason |
| [Open quotes](16-acik-teklifler.sql) | Quotes not turned into orders and their amounts |
| [Stock close to expiry](17-son-kullanma-tarihi.sql) | Expiry date and quantity on hand by lot |
| [Stock value](18-stok-degeri.sql) | Value of stock on hand by facility at unit cost |
| [Customer statement](19-musteri-ekstresi.sql) | Invoices and receipts with a running balance |
| [Purchases by supplier](20-tedarikci-bazinda-alis.sql) | Total of purchase invoices by supplier |
| [Unapplied payments](21-eslesmemis-odemeler.sql) | Receipts and payments not applied to an invoice |

## Before you run them

- The queries are for **PostgreSQL**.
- Replace `Company` with the `PARTY_ID` of your own company.
- Amounts are in the currency of the document. The trial balance is in the accounting currency.
- Change the dates inside the query.
- The queries do not apply the permissions of OFBiz. Use a database user with read-only rights.
