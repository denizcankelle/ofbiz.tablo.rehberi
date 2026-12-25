[Türkçe](../README.md)

# Apache OFBiz Table Guide

English reference for the database of the open source Apache OFBiz ERP (PostgreSQL, MySQL and others), split into modules. 832 tables and 4,824 fields with their types, descriptions, codes and relations.

> **Note:** The descriptions were prepared with the help of AI. This is not official documentation and may contain mistakes. Tables vary by version and installed plugins. Check against your own database before use.

**[Search tables, fields and ready-made queries](https://denizcankelle.github.io/ofbiz.tablo.rehberi/en/)** (works on phones too).

## Modules

| Module | Tables |
|---|---|
| [Parties](modules/01-kisi.md) | 37 |
| [Addresses and Communication](modules/02-iletisim.md) | 23 |
| [Agreements](modules/03-sozlesme.md) | 24 |
| [Products](modules/04-urun.md) | 34 |
| [Categories, Catalogs and Features](modules/05-kategori.md) | 29 |
| [Prices and Promotions](modules/06-fiyat.md) | 25 |
| [Stores and Subscriptions](modules/07-magaza.md) | 28 |
| [Stock and Facilities](modules/08-stok.md) | 40 |
| [Purchasing and Requirements](modules/09-satinalma.md) | 18 |
| [Orders](modules/10-siparis.md) | 55 |
| [Quotations and Customer Requests](modules/11-teklif.md) | 28 |
| [Returns](modules/12-iade.md) | 15 |
| [Shipping and Receiving](modules/13-sevkiyat.md) | 34 |
| [Invoices and Taxes](modules/14-fatura.md) | 31 |
| [Payments and Financial Accounts](modules/15-odeme.md) | 44 |
| [Accounting and Budgets](modules/16-muhasebe.md) | 50 |
| [Fixed Assets](modules/17-varlik.md) | 22 |
| [Manufacturing and Costs](modules/18-uretim.md) | 14 |
| [Work Efforts, Projects and Time](modules/19-is.md) | 40 |
| [Human Resources](modules/20-ik.md) | 41 |
| [Marketing and Sales Opportunities](modules/21-pazarlama.md) | 32 |
| [Content, Websites and Surveys](modules/22-icerik.md) | 63 |
| [Common Definitions](modules/23-ortak.md) | 48 |
| [System, Users and Access](modules/24-sistem.md) | 57 |

## Other files

- [List of all tables](https://denizcankelle.github.io/ofbiz.tablo.rehberi/en/tablolar.html): a separate page for each table
- [Quick start: most used tables, basic concepts and codes](guide/tables.md)
- [Ready-made reports](reports/README.md): customer ageing, payables, stock, low stock, open orders, sales, trial balance, receipts, production, price list, shipments not invoiced, returns, quotes, expiry dates, stock value, statement
- [Table relations](guide/relations.md) ([view on the site](https://denizcankelle.github.io/erp.tablo.rehberi/en/sema/ofbiz.html))
- [Common mistakes](guide/common-mistakes.md)
- [Checking against your own system](../dogrulama/README.md) (in Turkish)
- [Changelog](CHANGELOG.md)

Search all programs together and compare their tables: [ERP Table Guide](https://denizcankelle.github.io/erp.tablo.rehberi/en/)

AI tools such as Claude can read table and field names straight from this guide: [AI connection (MCP)](https://github.com/denizcankelle/erp.tablo.rehberi/blob/main/mcp/README.md#english)

## Reading notes

- **Names:** tables and fields are written as they are in the database. `OrderHeader` in the source code is `ORDER_HEADER` in the database.
- **Types:** for PostgreSQL. In other databases the lengths are the same, but the type names may differ.
- **Tables ending in `_NEW`:** OFBiz added this ending to a few tables it redesigned; these are the current ones.
- **Not included:** views, old tables, plugin tables and the four time fields added by OFBiz itself.
- The sample queries only read data.

## How it was prepared

Tables, fields, types, keys and relations were read by a script from the table definition files (entitymodel.xml) of OFBiz. The status and type codes come from the seed data shipped with the program. The descriptions were written for this guide. The reports were run with made-up data in a PostgreSQL database, on tables created with the same names and types, and the results were compared with values worked out by hand.

## Sources

- [apache/ofbiz-framework](https://github.com/apache/ofbiz-framework), branch `trunk` (24 December 2026), Apache 2.0
- [apache/ofbiz-applications](https://github.com/apache/ofbiz-applications), branch `trunk` (24 December 2026), Apache 2.0

Only facts such as names, types, codes and relations were taken.

## Contributing

If you see a missing or wrong description, fill in the [correction form](https://github.com/denizcankelle/ofbiz.tablo.rehberi/issues/new?template=fix-description.yml) or open a pull request. Do not share real company data, passwords or connection details. The English texts are in `ceviri/en.json`; after a change, run `python arac/veri_uret.py`, `python arac/en_uret.py`, `python arac/sayfa_uret.py` and `python arac/denetle.py` in this order. GitHub runs the same check automatically.

## License

[Apache 2.0](../LICENSE). Notices are in the [NOTICE](../NOTICE) file.

Apache OFBiz and Apache are trademarks of the Apache Software Foundation. This guide is not affiliated with the Apache Software Foundation.
