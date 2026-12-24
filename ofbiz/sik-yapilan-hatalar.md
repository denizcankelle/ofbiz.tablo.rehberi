# Sık Yapılan Hatalar

[← Ana sayfa](../README.md)

## Fatura toplamı tabloda yok

[`INVOICE`](../moduller/14-fatura.md#invoice) tablosunda toplam alanı yoktur. Toplam, satırlardan hesaplanır. `QUANTITY` boşsa 1 sayılır.

```sql
SELECT INVOICE_ID, SUM(ROUND(COALESCE(QUANTITY, 1) * AMOUNT, 2)) AS toplam
FROM INVOICE_ITEM
GROUP BY INVOICE_ID;
```

## Müşteri ile tedarikçi karışıyor

Satış faturasında şirketiniz `PARTY_ID_FROM`, müşteri `PARTY_ID` alanındadır. Alış faturasında tam tersidir.

## Müşteri adı boş geliyor

Kişilerin adı [`PERSON`](../moduller/01-kisi.md#person), kuruluşların adı [`PARTY_GROUP`](../moduller/01-kisi.md#party_group) tablosundadır. İkisine de `LEFT JOIN` ile bağlanın.

## Sipariş satırları çoğalıyor

[`ORDER_ROLE`](../moduller/10-siparis.md#order_role) tablosunda bir siparişin birden çok rolü vardır. Bağlarken tek `ROLE_TYPE_ID` seçin; müşteri için `BILL_TO_CUSTOMER`, tedarikçi için `BILL_FROM_VENDOR`.

## Eski fiyatlar da geliyor

Fiyat kaydı silinmez, `THRU_DATE` ile kapatılır. Güncel olanı tarihle süzün.

## Satış toplamında vergi de var

Vergi, kargo ve iskonto fatura satırı olarak yazılır. Türü `INVOICE_ITEM_TYPE_ID` alanından ayırın; vergi satırlarının adında `TAX` geçer.

## Eldeki miktar ile satılabilir miktar farklı

`QUANTITY_ON_HAND_TOTAL` depodaki miktardır. `AVAILABLE_TO_PROMISE_TOTAL` siparişlere ayrılanlar düşülmüş halidir.

## Mizanda eksik veya fazla kayıt var

Yalnızca deftere işlenmiş (`IS_POSTED = 'Y'`) ve gerçekleşen (`GL_FISCAL_TYPE_ID = 'ACTUAL'`) fişleri alın.
