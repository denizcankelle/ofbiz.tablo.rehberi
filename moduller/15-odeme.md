# Ödeme ve Finans Hesabı Modülü

[← Ana sayfa](../README.md) · 44 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`PAYMENT`](#payment) | Tahsilat ve ödemeler | 19 |
| [`PAYMENT_TYPE_ATTR`](#payment_type_attr) | Ödeme türünün ek özellikleri | 3 |
| [`PAYMENT_TYPE`](#payment_type) | Ödeme türleri | 4 |
| [`PAYMENT_CONTENT_TYPE`](#payment_content_type) | Ödeme içeriği türleri | 4 |
| [`PAYMENT_CONTENT`](#payment_content) | Ödeme kaydına bağlı içerikler (belge, görsel, metin) | 5 |
| [`PAYMENT_ATTRIBUTE`](#payment_attribute) | Ödeme kaydının ek özellikleri | 4 |
| [`PAYMENT_APPLICATION`](#payment_application) | Ödemenin faturaya uygulanması | 9 |
| [`PAYMENT_BUDGET_ALLOCATION`](#payment_budget_allocation) | Ödemenin bütçeden karşılanan kısmı | 4 |
| [`PAYMENT_METHOD`](#payment_method) | Kişi ve kuruluşların ödeme yöntemleri | 8 |
| [`PAYMENT_METHOD_TYPE`](#payment_method_type) | Ödeme yöntemi türleri | 3 |
| [`PAYMENT_METHOD_TYPE_GL_ACCOUNT`](#payment_method_type_gl_account) | Ödeme yöntemi türünün muhasebe hesabı | 3 |
| [`PAYMENT_GL_ACCOUNT_TYPE_MAP`](#payment_gl_account_type_map) | Ödeme türüne göre muhasebe hesabı türü | 3 |
| [`PAYMENT_GROUP`](#payment_group) | Ödeme grupları | 2 |
| [`PAYMENT_GROUP_TYPE`](#payment_group_type) | Ödeme grubu türleri | 4 |
| [`PAYMENT_GROUP_MEMBER`](#payment_group_member) | Gruptaki ödemeler | 5 |
| [`PAYMENT_GATEWAY_CONFIG`](#payment_gateway_config) | Sanal POS ayarları | 3 |
| [`PAYMENT_GATEWAY_CONFIG_TYPE`](#payment_gateway_config_type) | Sanal POS türleri | 4 |
| [`PAYMENT_GATEWAY_RESPONSE`](#payment_gateway_response) | Sanal POS yanıtları | 8 |
| [`PAYMENT_GATEWAY_RESP_MSG`](#payment_gateway_resp_msg) | Sanal POS yanıt mesajları | 3 |
| [`BILLING_ACCOUNT`](#billing_account) | Müşterinin açık hesapları | 8 |
| [`BILLING_ACCOUNT_ROLE`](#billing_account_role) | Açık hesap ile ilgili kişiler ve rolleri | 5 |
| [`BILLING_ACCOUNT_TERM`](#billing_account_term) | Açık hesap koşulları | 6 |
| [`BILLING_ACCOUNT_TERM_ATTR`](#billing_account_term_attr) | Açık hesap koşullarının ek özellikleri | 3 |
| [`CREDIT_CARD`](#credit_card) | Kredi kartları | 17 |
| [`CREDIT_CARD_TYPE_GL_ACCOUNT`](#credit_card_type_gl_account) | Kart türünün muhasebe hesabı | 3 |
| [`EFT_ACCOUNT`](#eft_account) | Banka hesapları | 9 |
| [`CHECK_ACCOUNT`](#check_account) | Çek hesapları | 9 |
| [`GIFT_CARD`](#gift_card) | Hediye kartları | 5 |
| [`GIFT_CARD_FULFILLMENT`](#gift_card_fulfillment) | Hediye kartı yüklemeleri | 14 |
| [`PAY_PAL_PAYMENT_METHOD`](#pay_pal_payment_method) | PayPal ödeme yöntemleri | 3 |
| [`DEDUCTION`](#deduction) | Maaş ödemesinden kesintiler | 4 |
| [`DEDUCTION_TYPE`](#deduction_type) | Kesinti türleri | 4 |
| [`FIN_ACCOUNT`](#fin_account) | Banka, hediye çeki ve mağaza kredisi hesapları | 16 |
| [`FIN_ACCOUNT_TYPE_ATTR`](#fin_account_type_attr) | Finans hesabı türünün ek özellikleri | 4 |
| [`FIN_ACCOUNT_TYPE`](#fin_account_type) | Finans hesabı türleri | 5 |
| [`FIN_ACCOUNT_STATUS`](#fin_account_status) | Finans hesabı durum geçmişi | 5 |
| [`FIN_ACCOUNT_ROLE`](#fin_account_role) | Finans hesabı ile ilgili kişiler ve rolleri | 5 |
| [`FIN_ACCOUNT_ATTRIBUTE`](#fin_account_attribute) | Finans hesabı kaydının ek özellikleri | 4 |
| [`FIN_ACCOUNT_TRANS`](#fin_account_trans) | Finans hesabı hareketleri | 15 |
| [`FIN_ACCOUNT_TRANS_TYPE`](#fin_account_trans_type) | Finans hesabı hareketi türleri | 4 |
| [`FIN_ACCOUNT_TRANS_ATTRIBUTE`](#fin_account_trans_attribute) | Finans hesabı hareketinin ek özellikleri | 4 |
| [`FIN_ACCOUNT_TRANS_TYPE_ATTR`](#fin_account_trans_type_attr) | Finans hesabı hareket türünün ek özellikleri | 3 |
| [`FIN_ACCOUNT_AUTH`](#fin_account_auth) | Finans hesabındaki bloke tutarlar | 7 |
| [`FIN_ACCOUNT_TYPE_GL_ACCOUNT`](#fin_account_type_gl_account) | Finans hesabı türünün muhasebe hesabı | 3 |

## PAYMENT

Tahsilat ve ödemeler

**Birincil anahtar:** `PAYMENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PAYMENT_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PAYMENT_TYPE_ID` | varchar | 20 | Ödeme türü |
| `PAYMENT_METHOD_TYPE_ID` | varchar | 20 | Ödeme yöntemi türü |
| `PAYMENT_METHOD_ID` | varchar | 20 | Ödeme yöntemi |
| `PAYMENT_GATEWAY_RESPONSE_ID` | varchar | 20 | Sanal POS yanıtı |
| `PAYMENT_PREFERENCE_ID` | varchar | 20 | Sipariş ödeme seçimi |
| `PARTY_ID_FROM` | varchar | 20 | Ödemeyi yapan taraf |
| `PARTY_ID_TO` | varchar | 20 | Ödemeyi alan taraf |
| `ROLE_TYPE_ID_TO` | varchar | 20 | İkinci tarafın rolü |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `EFFECTIVE_DATE` | timestamptz |  | Geçerlilik tarihi (hareket zamanı) |
| `PAYMENT_REF_NUM` | varchar | 60 | Ödeme referans numarası |
| `AMOUNT` | numeric | 18,2 | Tutar |
| `CURRENCY_UOM_ID` | varchar | 20 | Para birimi |
| `COMMENTS` | varchar | 255 | Yorum |
| `FIN_ACCOUNT_TRANS_ID` | varchar | 20 | Finans hesabı hareketi |
| `OVERRIDE_GL_ACCOUNT_ID` | varchar | 20 | Elle seçilen muhasebe hesabı |
| `ACTUAL_CURRENCY_AMOUNT` | numeric | 18,2 | Gerçekleşen döviz tutarı |
| `ACTUAL_CURRENCY_UOM_ID` | varchar | 20 | Gerçekleşen tutarın para birimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PAYMENT_TYPE_ID` | [`PAYMENT_TYPE`](#payment_type) | PAYMENT_TYPE_ID ile eşleşir |
| `PAYMENT_METHOD_TYPE_ID` | [`PAYMENT_METHOD_TYPE`](#payment_method_type) | PAYMENT_METHOD_TYPE_ID ile eşleşir |
| `PAYMENT_METHOD_ID` | [`PAYMENT_METHOD`](#payment_method) | PAYMENT_METHOD_ID ile eşleşir |
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `ACTUAL_CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `PAYMENT_METHOD_ID` | [`CREDIT_CARD`](#credit_card) | PAYMENT_METHOD_ID ile eşleşir |
| `PAYMENT_METHOD_ID` | [`EFT_ACCOUNT`](#eft_account) | PAYMENT_METHOD_ID ile eşleşir |
| `PAYMENT_METHOD_ID` | [`GIFT_CARD`](#gift_card) | PAYMENT_METHOD_ID ile eşleşir |
| `PAYMENT_PREFERENCE_ID` | [`ORDER_PAYMENT_PREFERENCE`](10-siparis.md#order_payment_preference) | ORDER_PAYMENT_PREFERENCE_ID ile eşleşir |
| `PAYMENT_GATEWAY_RESPONSE_ID` | [`PAYMENT_GATEWAY_RESPONSE`](#payment_gateway_response) | PAYMENT_GATEWAY_RESPONSE_ID ile eşleşir |
| `PARTY_ID_FROM` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `PARTY_ID_TO` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID_TO` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |
| `ROLE_TYPE_ID_TO` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID_TO, ROLE_TYPE_ID_TO birlikte eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `FIN_ACCOUNT_TRANS_ID` | [`FIN_ACCOUNT_TRANS`](#fin_account_trans) | FIN_ACCOUNT_TRANS_ID ile eşleşir |
| `OVERRIDE_GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | GL_ACCOUNT_ID ile eşleşir |

## PAYMENT_TYPE_ATTR

Ödeme türünün ek özellikleri

**Birincil anahtar:** `PAYMENT_TYPE_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PAYMENT_TYPE_ID` | varchar | 20 | Ödeme türü |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PAYMENT_TYPE_ID` | [`PAYMENT_TYPE`](#payment_type) | PAYMENT_TYPE_ID ile eşleşir |

## PAYMENT_TYPE

Ödeme türleri

**Birincil anahtar:** `PAYMENT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PAYMENT_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## PAYMENT_CONTENT_TYPE

Ödeme içeriği türleri

**Birincil anahtar:** `PAYMENT_CONTENT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PAYMENT_CONTENT_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## PAYMENT_CONTENT

Ödeme kaydına bağlı içerikler (belge, görsel, metin)

**Birincil anahtar:** `CONTENT_ID + PAYMENT_ID + PAYMENT_CONTENT_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTENT_ID` | varchar | 20 | İçerik |
| `PAYMENT_ID` | varchar | 20 | Ödeme |
| `PAYMENT_CONTENT_TYPE_ID` | varchar | 20 | Ödeme içeriği türü |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PAYMENT_ID` | [`PAYMENT`](#payment) | PAYMENT_ID ile eşleşir |
| `CONTENT_ID` | [`CONTENT`](22-icerik.md#content) | CONTENT_ID ile eşleşir |
| `PAYMENT_CONTENT_TYPE_ID` | [`PAYMENT_CONTENT_TYPE`](#payment_content_type) | PAYMENT_CONTENT_TYPE_ID ile eşleşir |

## PAYMENT_ATTRIBUTE

Ödeme kaydının ek özellikleri

**Birincil anahtar:** `PAYMENT_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PAYMENT_ID` | varchar | 20 | Ödeme |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |
| `ATTR_DESCRIPTION` | varchar | 255 | Özellik açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PAYMENT_ID` | [`PAYMENT`](#payment) | PAYMENT_ID ile eşleşir |

## PAYMENT_APPLICATION

Ödemenin faturaya uygulanması

**Birincil anahtar:** `PAYMENT_APPLICATION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PAYMENT_APPLICATION_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PAYMENT_ID` | varchar | 20 | Ödeme |
| `INVOICE_ID` | varchar | 20 | Fatura |
| `INVOICE_ITEM_SEQ_ID` | varchar | 20 | Fatura satır numarası |
| `BILLING_ACCOUNT_ID` | varchar | 20 | Açık hesap |
| `OVERRIDE_GL_ACCOUNT_ID` | varchar | 20 | Elle seçilen muhasebe hesabı |
| `TO_PAYMENT_ID` | varchar | 20 | Karşılık gelen ödeme |
| `TAX_AUTH_GEO_ID` | varchar | 20 | Vergi bölgesi |
| `AMOUNT_APPLIED` | numeric | 18,2 | Uygulanan tutar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PAYMENT_ID` | [`PAYMENT`](#payment) | PAYMENT_ID ile eşleşir |
| `INVOICE_ID` | [`INVOICE`](14-fatura.md#invoice) | INVOICE_ID ile eşleşir |
| `INVOICE_ITEM_SEQ_ID` | [`INVOICE_ITEM`](14-fatura.md#invoice_item) | INVOICE_ID, INVOICE_ITEM_SEQ_ID birlikte eşleşir |
| `BILLING_ACCOUNT_ID` | [`BILLING_ACCOUNT`](#billing_account) | BILLING_ACCOUNT_ID ile eşleşir |
| `TO_PAYMENT_ID` | [`PAYMENT`](#payment) | PAYMENT_ID ile eşleşir |
| `TAX_AUTH_GEO_ID` | [`GEO`](23-ortak.md#geo) | GEO_ID ile eşleşir |
| `OVERRIDE_GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | GL_ACCOUNT_ID ile eşleşir |

## PAYMENT_BUDGET_ALLOCATION

Ödemenin bütçeden karşılanan kısmı

**Birincil anahtar:** `BUDGET_ID + BUDGET_ITEM_SEQ_ID + PAYMENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BUDGET_ID` | varchar | 20 | Bütçe |
| `BUDGET_ITEM_SEQ_ID` | varchar | 20 | Bütçe kalemi numarası |
| `PAYMENT_ID` | varchar | 20 | Ödeme |
| `AMOUNT` | numeric | 18,2 | Tutar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BUDGET_ID` | [`BUDGET`](16-muhasebe.md#budget) | BUDGET_ID ile eşleşir |
| `BUDGET_ITEM_SEQ_ID` | [`BUDGET_ITEM`](16-muhasebe.md#budget_item) | BUDGET_ID, BUDGET_ITEM_SEQ_ID birlikte eşleşir |
| `PAYMENT_ID` | [`PAYMENT`](#payment) | PAYMENT_ID ile eşleşir |

## PAYMENT_METHOD

Kişi ve kuruluşların ödeme yöntemleri

**Birincil anahtar:** `PAYMENT_METHOD_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PAYMENT_METHOD_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PAYMENT_METHOD_TYPE_ID` | varchar | 20 | Ödeme yöntemi türü |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `GL_ACCOUNT_ID` | varchar | 20 | Muhasebe hesabı |
| `FIN_ACCOUNT_ID` | varchar | 20 | Finans hesabı |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PAYMENT_METHOD_TYPE_ID` | [`PAYMENT_METHOD_TYPE`](#payment_method_type) | PAYMENT_METHOD_TYPE_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | GL_ACCOUNT_ID ile eşleşir |
| `FIN_ACCOUNT_ID` | [`FIN_ACCOUNT`](#fin_account) | FIN_ACCOUNT_ID ile eşleşir |

## PAYMENT_METHOD_TYPE

Ödeme yöntemi türleri

**Birincil anahtar:** `PAYMENT_METHOD_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PAYMENT_METHOD_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `DEFAULT_GL_ACCOUNT_ID` | varchar | 20 | Varsayılan muhasebe hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DEFAULT_GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | GL_ACCOUNT_ID ile eşleşir |

## PAYMENT_METHOD_TYPE_GL_ACCOUNT

Ödeme yöntemi türünün muhasebe hesabı

**Birincil anahtar:** `PAYMENT_METHOD_TYPE_ID + ORGANIZATION_PARTY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PAYMENT_METHOD_TYPE_ID` | varchar | 20 | Ödeme yöntemi türü |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Şirketin kodu (muhasebesi tutulan kuruluş) |
| `GL_ACCOUNT_ID` | varchar | 20 | Muhasebe hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PAYMENT_METHOD_TYPE_ID` | [`PAYMENT_METHOD_TYPE`](#payment_method_type) | PAYMENT_METHOD_TYPE_ID ile eşleşir |
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | GL_ACCOUNT_ID ile eşleşir |

## PAYMENT_GL_ACCOUNT_TYPE_MAP

Ödeme türüne göre muhasebe hesabı türü

**Birincil anahtar:** `PAYMENT_TYPE_ID + ORGANIZATION_PARTY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PAYMENT_TYPE_ID` | varchar | 20 | Ödeme türü |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Şirketin kodu (muhasebesi tutulan kuruluş) |
| `GL_ACCOUNT_TYPE_ID` | varchar | 20 | Muhasebe hesabı türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PAYMENT_TYPE_ID` | [`PAYMENT_TYPE`](#payment_type) | PAYMENT_TYPE_ID ile eşleşir |
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `GL_ACCOUNT_TYPE_ID` | [`GL_ACCOUNT_TYPE`](16-muhasebe.md#gl_account_type) | GL_ACCOUNT_TYPE_ID ile eşleşir |

## PAYMENT_GROUP

Ödeme grupları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PAYMENT_GROUP_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PAYMENT_GROUP_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PAYMENT_GROUP_TYPE_ID` | varchar | 20 | Ödeme grubu türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PAYMENT_GROUP_TYPE_ID` | [`PAYMENT_GROUP_TYPE`](#payment_group_type) | PAYMENT_GROUP_TYPE_ID ile eşleşir |

## PAYMENT_GROUP_TYPE

Ödeme grubu türleri

**Birincil anahtar:** `PAYMENT_GROUP_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PAYMENT_GROUP_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## PAYMENT_GROUP_MEMBER

Gruptaki ödemeler

**Birincil anahtar:** `PAYMENT_GROUP_ID + PAYMENT_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PAYMENT_GROUP_ID` | varchar | 20 | Ödeme grubu |
| `PAYMENT_ID` | varchar | 20 | Ödeme |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PAYMENT_GROUP_ID` | [`PAYMENT_GROUP`](#payment_group) | PAYMENT_GROUP_ID ile eşleşir |
| `PAYMENT_ID` | [`PAYMENT`](#payment) | PAYMENT_ID ile eşleşir |

## PAYMENT_GATEWAY_CONFIG

Sanal POS ayarları

**Birincil anahtar:** `PAYMENT_GATEWAY_CONFIG_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PAYMENT_GATEWAY_CONFIG_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PAYMENT_GATEWAY_CONFIG_TYPE_ID` | varchar | 20 | Tür kodu |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PAYMENT_GATEWAY_CONFIG_TYPE_ID` | [`PAYMENT_GATEWAY_CONFIG_TYPE`](#payment_gateway_config_type) | PAYMENT_GATEWAY_CONFIG_TYPE_ID ile eşleşir |

## PAYMENT_GATEWAY_CONFIG_TYPE

Sanal POS türleri

**Birincil anahtar:** `PAYMENT_GATEWAY_CONFIG_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PAYMENT_GATEWAY_CONFIG_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## PAYMENT_GATEWAY_RESPONSE

Sanal POS yanıtları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PAYMENT_GATEWAY_RESPONSE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PAYMENT_GATEWAY_RESPONSE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `ORDER_PAYMENT_PREFERENCE_ID` | varchar | 20 | Sipariş ödeme seçimi |
| `PAYMENT_METHOD_TYPE_ID` | varchar | 20 | Ödeme yöntemi türü |
| `PAYMENT_METHOD_ID` | varchar | 20 | Ödeme yöntemi |
| `AMOUNT` | numeric | 18,2 | Tutar |
| `CURRENCY_UOM_ID` | varchar | 20 | Para birimi |
| `REFERENCE_NUM` | varchar | 60 | Referans numarası (çek, dekont) |
| `TRANSACTION_DATE` | timestamptz |  | İşlem tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `ORDER_PAYMENT_PREFERENCE_ID` | [`ORDER_PAYMENT_PREFERENCE`](10-siparis.md#order_payment_preference) | ORDER_PAYMENT_PREFERENCE_ID ile eşleşir |
| `PAYMENT_METHOD_TYPE_ID` | [`PAYMENT_METHOD_TYPE`](#payment_method_type) | PAYMENT_METHOD_TYPE_ID ile eşleşir |
| `PAYMENT_METHOD_ID` | [`PAYMENT_METHOD`](#payment_method) | PAYMENT_METHOD_ID ile eşleşir |

## PAYMENT_GATEWAY_RESP_MSG

Sanal POS yanıt mesajları

**Birincil anahtar:** `PAYMENT_GATEWAY_RESP_MSG_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PAYMENT_GATEWAY_RESP_MSG_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PAYMENT_GATEWAY_RESPONSE_ID` | varchar | 20 | Sanal POS yanıtı |
| `PGR_MESSAGE` | text |  | Yanıt mesajı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PAYMENT_GATEWAY_RESPONSE_ID` | [`PAYMENT_GATEWAY_RESPONSE`](#payment_gateway_response) | PAYMENT_GATEWAY_RESPONSE_ID ile eşleşir |

## BILLING_ACCOUNT

Müşterinin açık hesapları

**Birincil anahtar:** `BILLING_ACCOUNT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BILLING_ACCOUNT_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `ACCOUNT_LIMIT` | numeric | 18,2 | Hesap limiti |
| `ACCOUNT_CURRENCY_UOM_ID` | varchar | 20 | Hesabın para birimi |
| `CONTACT_MECH_ID` | varchar | 20 | İletişim bilgisi |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `EXTERNAL_ACCOUNT_ID` | varchar | 20 | Dış hesap kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | CONTACT_MECH_ID ile eşleşir |
| `ACCOUNT_CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `CONTACT_MECH_ID` | [`POSTAL_ADDRESS`](02-iletisim.md#postal_address) | CONTACT_MECH_ID ile eşleşir |

## BILLING_ACCOUNT_ROLE

Açık hesap ile ilgili kişiler ve rolleri

**Birincil anahtar:** `BILLING_ACCOUNT_ID + PARTY_ID + ROLE_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BILLING_ACCOUNT_ID` | varchar | 20 | Açık hesap |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BILLING_ACCOUNT_ID` | [`BILLING_ACCOUNT`](#billing_account) | BILLING_ACCOUNT_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |

## BILLING_ACCOUNT_TERM

Açık hesap koşulları

**Birincil anahtar:** `BILLING_ACCOUNT_TERM_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BILLING_ACCOUNT_TERM_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `BILLING_ACCOUNT_ID` | varchar | 20 | Açık hesap |
| `TERM_TYPE_ID` | varchar | 20 | Koşul türü |
| `TERM_VALUE` | numeric | 18,2 | Koşulun değeri |
| `TERM_DAYS` | numeric | 20,0 | Koşuldaki gün sayısı |
| `UOM_ID` | varchar | 20 | Ölçü birimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `TERM_TYPE_ID` | [`TERM_TYPE`](03-sozlesme.md#term_type) | TERM_TYPE_ID ile eşleşir |
| `BILLING_ACCOUNT_ID` | [`BILLING_ACCOUNT`](#billing_account) | BILLING_ACCOUNT_ID ile eşleşir |

## BILLING_ACCOUNT_TERM_ATTR

Açık hesap koşullarının ek özellikleri

**Birincil anahtar:** `BILLING_ACCOUNT_TERM_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BILLING_ACCOUNT_TERM_ID` | varchar | 20 | Açık hesap koşulu |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BILLING_ACCOUNT_TERM_ID` | [`BILLING_ACCOUNT_TERM`](#billing_account_term) | BILLING_ACCOUNT_TERM_ID ile eşleşir |

## CREDIT_CARD

Kredi kartları

**Birincil anahtar:** `PAYMENT_METHOD_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PAYMENT_METHOD_ID` | varchar | 20 | Ödeme yöntemi |
| `CARD_TYPE` | varchar | 60 | Kart türü |
| `CARD_NUMBER` | varchar | 255 | Kart numarası (şifreli saklanabilir) |
| `VALID_FROM_DATE` | varchar | 7 | Geçerlilik başlangıcı |
| `EXPIRE_DATE` | varchar | 7 | Son kullanma tarihi (ay/yıl) |
| `ISSUE_NUMBER` | varchar | 7 | Kart sıra numarası |
| `COMPANY_NAME_ON_CARD` | varchar | 100 | Karttaki şirket adı |
| `TITLE_ON_CARD` | varchar | 100 | Karttaki unvan |
| `FIRST_NAME_ON_CARD` | varchar | 100 | Karttaki ad |
| `MIDDLE_NAME_ON_CARD` | varchar | 100 | Karttaki ikinci ad |
| `LAST_NAME_ON_CARD` | varchar | 100 | Karttaki soyadı |
| `SUFFIX_ON_CARD` | varchar | 100 | Karttaki son ek |
| `CONTACT_MECH_ID` | varchar | 20 | İletişim bilgisi |
| `CONSECUTIVE_FAILED_AUTHS` | numeric | 20,0 | Art arda başarısız yetkilendirme sayısı |
| `LAST_FAILED_AUTH_DATE` | timestamptz |  | Son başarısız yetkilendirme tarihi |
| `CONSECUTIVE_FAILED_NSF` | numeric | 20,0 | Art arda yetersiz bakiye sayısı |
| `LAST_FAILED_NSF_DATE` | timestamptz |  | Son yetersiz bakiye tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PAYMENT_METHOD_ID` | [`PAYMENT_METHOD`](#payment_method) | PAYMENT_METHOD_ID ile eşleşir |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | CONTACT_MECH_ID ile eşleşir |
| `CONTACT_MECH_ID` | [`POSTAL_ADDRESS`](02-iletisim.md#postal_address) | CONTACT_MECH_ID ile eşleşir |

## CREDIT_CARD_TYPE_GL_ACCOUNT

Kart türünün muhasebe hesabı

**Birincil anahtar:** `CARD_TYPE + ORGANIZATION_PARTY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CARD_TYPE` | varchar | 60 | Kart türü |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Şirketin kodu (muhasebesi tutulan kuruluş) |
| `GL_ACCOUNT_ID` | varchar | 20 | Muhasebe hesabı |

## EFT_ACCOUNT

Banka hesapları

**Birincil anahtar:** `PAYMENT_METHOD_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PAYMENT_METHOD_ID` | varchar | 20 | Ödeme yöntemi |
| `BANK_NAME` | varchar | 100 | Banka adı |
| `ROUTING_NUMBER` | varchar | 60 | Banka şube (yönlendirme) numarası |
| `ACCOUNT_TYPE` | varchar | 60 | Hesap türü |
| `ACCOUNT_NUMBER` | varchar | 255 | Hesap numarası |
| `NAME_ON_ACCOUNT` | varchar | 100 | Hesap sahibinin adı |
| `COMPANY_NAME_ON_ACCOUNT` | varchar | 100 | Hesaptaki şirket adı |
| `CONTACT_MECH_ID` | varchar | 20 | İletişim bilgisi |
| `YEARS_AT_BANK` | numeric | 20,0 | Bankadaki yıl sayısı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PAYMENT_METHOD_ID` | [`PAYMENT_METHOD`](#payment_method) | PAYMENT_METHOD_ID ile eşleşir |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | CONTACT_MECH_ID ile eşleşir |
| `CONTACT_MECH_ID` | [`POSTAL_ADDRESS`](02-iletisim.md#postal_address) | CONTACT_MECH_ID ile eşleşir |

## CHECK_ACCOUNT

Çek hesapları

**Birincil anahtar:** `PAYMENT_METHOD_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PAYMENT_METHOD_ID` | varchar | 20 | Ödeme yöntemi |
| `BANK_NAME` | varchar | 100 | Banka adı |
| `ROUTING_NUMBER` | varchar | 60 | Banka şube (yönlendirme) numarası |
| `ACCOUNT_TYPE` | varchar | 60 | Hesap türü |
| `ACCOUNT_NUMBER` | varchar | 255 | Hesap numarası |
| `NAME_ON_ACCOUNT` | varchar | 100 | Hesap sahibinin adı |
| `COMPANY_NAME_ON_ACCOUNT` | varchar | 100 | Hesaptaki şirket adı |
| `CONTACT_MECH_ID` | varchar | 20 | İletişim bilgisi |
| `BRANCH_CODE` | varchar | 60 | Şube kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PAYMENT_METHOD_ID` | [`PAYMENT_METHOD`](#payment_method) | PAYMENT_METHOD_ID ile eşleşir |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | CONTACT_MECH_ID ile eşleşir |
| `CONTACT_MECH_ID` | [`POSTAL_ADDRESS`](02-iletisim.md#postal_address) | CONTACT_MECH_ID ile eşleşir |

## GIFT_CARD

Hediye kartları

**Birincil anahtar:** `PAYMENT_METHOD_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PAYMENT_METHOD_ID` | varchar | 20 | Ödeme yöntemi |
| `CARD_NUMBER` | varchar | 255 | Kart numarası (şifreli saklanabilir) |
| `PIN_NUMBER` | varchar | 255 | PIN (şifreli saklanır) |
| `EXPIRE_DATE` | varchar | 7 | Son kullanma tarihi |
| `CONTACT_MECH_ID` | varchar | 20 | İletişim bilgisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PAYMENT_METHOD_ID` | [`PAYMENT_METHOD`](#payment_method) | PAYMENT_METHOD_ID ile eşleşir |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | CONTACT_MECH_ID ile eşleşir |
| `CONTACT_MECH_ID` | [`POSTAL_ADDRESS`](02-iletisim.md#postal_address) | CONTACT_MECH_ID ile eşleşir |

## GIFT_CARD_FULFILLMENT

Hediye kartı yüklemeleri

**Birincil anahtar:** `FULFILLMENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FULFILLMENT_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `TYPE_ENUM_ID` | varchar | 20 | Tür |
| `MERCHANT_ID` | varchar | 255 | İşyeri numarası |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ORDER_ID` | varchar | 20 | Sipariş |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Sipariş satır numarası |
| `SURVEY_RESPONSE_ID` | varchar | 20 | Anket yanıtı |
| `CARD_NUMBER` | varchar | 255 | Kart numarası (şifreli saklanabilir) |
| `PIN_NUMBER` | varchar | 255 | PIN (şifreli saklanır) |
| `AMOUNT` | numeric | 18,2 | Tutar |
| `RESPONSE_CODE` | varchar | 60 | Yanıt kodu |
| `REFERENCE_NUM` | varchar | 60 | Referans numarası (çek, dekont) |
| `AUTH_CODE` | varchar | 60 | Yetki kodu |
| `FULFILLMENT_DATE` | timestamptz |  | Karşılanma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TYPE_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | ENUM_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ORDER_ID` | [`ORDER_HEADER`](10-siparis.md#order_header) | ORDER_ID ile eşleşir |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](10-siparis.md#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID birlikte eşleşir |
| `SURVEY_RESPONSE_ID` | [`SURVEY_RESPONSE`](22-icerik.md#survey_response) | SURVEY_RESPONSE_ID ile eşleşir |

## PAY_PAL_PAYMENT_METHOD

PayPal ödeme yöntemleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PAYMENT_METHOD_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PAYMENT_METHOD_ID` | varchar | 20 | Ödeme yöntemi |
| `CONTACT_MECH_ID` | varchar | 20 | İletişim bilgisi |
| `TRANSACTION_ID` | varchar | 60 | İşlem numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PAYMENT_METHOD_ID` | [`PAYMENT_METHOD`](#payment_method) | PAYMENT_METHOD_ID ile eşleşir |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | CONTACT_MECH_ID ile eşleşir |
| `CONTACT_MECH_ID` | [`POSTAL_ADDRESS`](02-iletisim.md#postal_address) | CONTACT_MECH_ID ile eşleşir |

## DEDUCTION

Maaş ödemesinden kesintiler

**Birincil anahtar:** `DEDUCTION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DEDUCTION_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DEDUCTION_TYPE_ID` | varchar | 20 | Kesinti türü |
| `PAYMENT_ID` | varchar | 20 | Ödeme |
| `AMOUNT` | numeric | 18,2 | Tutar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DEDUCTION_TYPE_ID` | [`DEDUCTION_TYPE`](#deduction_type) | DEDUCTION_TYPE_ID ile eşleşir |
| `PAYMENT_ID` | [`PAYMENT`](#payment) | PAYMENT_ID ile eşleşir |

## DEDUCTION_TYPE

Kesinti türleri

**Birincil anahtar:** `DEDUCTION_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DEDUCTION_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## FIN_ACCOUNT

Banka, hediye çeki ve mağaza kredisi hesapları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `FIN_ACCOUNT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIN_ACCOUNT_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `FIN_ACCOUNT_TYPE_ID` | varchar | 20 | Finans hesabı türü |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `FIN_ACCOUNT_NAME` | varchar | 100 | Hesabın adı |
| `FIN_ACCOUNT_CODE` | varchar | 255 | Hesabın kodu (hediye kartı numarası) |
| `CURRENCY_UOM_ID` | varchar | 20 | Para birimi |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Şirketin kodu (muhasebesi tutulan kuruluş) |
| `OWNER_PARTY_ID` | varchar | 20 | Sahibi olan taraf |
| `POST_TO_GL_ACCOUNT_ID` | varchar | 20 | Bağlı muhasebe hesabı |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `IS_REFUNDABLE` | char | 1 | İade edilebilir mi? (`Y`, `N`) |
| `REPLENISH_PAYMENT_ID` | varchar | 20 | Yükleme için ödeme yöntemi |
| `REPLENISH_LEVEL` | numeric | 18,2 | Yükleme düzeyi |
| `ACTUAL_BALANCE` | numeric | 18,2 | Gerçek bakiye |
| `AVAILABLE_BALANCE` | numeric | 18,2 | Kullanılabilir bakiye |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FIN_ACCOUNT_TYPE_ID` | [`FIN_ACCOUNT_TYPE`](#fin_account_type) | FIN_ACCOUNT_TYPE_ID ile eşleşir |
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `OWNER_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `POST_TO_GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | GL_ACCOUNT_ID ile eşleşir |
| `REPLENISH_PAYMENT_ID` | [`PAYMENT_METHOD`](#payment_method) | PAYMENT_METHOD_ID ile eşleşir |

## FIN_ACCOUNT_TYPE_ATTR

Finans hesabı türünün ek özellikleri

**Birincil anahtar:** `FIN_ACCOUNT_TYPE_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIN_ACCOUNT_TYPE_ID` | varchar | 20 | Finans hesabı türü |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FIN_ACCOUNT_TYPE_ID` | [`FIN_ACCOUNT_TYPE`](#fin_account_type) | FIN_ACCOUNT_TYPE_ID ile eşleşir |

## FIN_ACCOUNT_TYPE

Finans hesabı türleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `FIN_ACCOUNT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIN_ACCOUNT_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `IS_REFUNDABLE` | char | 1 | İade edilebilir mi? (`Y`, `N`) |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## FIN_ACCOUNT_STATUS

Finans hesabı durum geçmişi

**Birincil anahtar:** `FIN_ACCOUNT_ID + STATUS_ID + STATUS_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIN_ACCOUNT_ID` | varchar | 20 | Finans hesabı |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `STATUS_DATE` | timestamptz |  | Durum tarihi |
| `STATUS_END_DATE` | timestamptz |  | Durumun bitiş tarihi |
| `CHANGE_BY_USER_LOGIN_ID` | varchar | 255 | Değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FIN_ACCOUNT_ID` | [`FIN_ACCOUNT`](#fin_account) | FIN_ACCOUNT_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `CHANGE_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |

## FIN_ACCOUNT_ROLE

Finans hesabı ile ilgili kişiler ve rolleri

**Birincil anahtar:** `FIN_ACCOUNT_ID + PARTY_ID + ROLE_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIN_ACCOUNT_ID` | varchar | 20 | Finans hesabı |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FIN_ACCOUNT_ID` | [`FIN_ACCOUNT`](#fin_account) | FIN_ACCOUNT_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |

## FIN_ACCOUNT_ATTRIBUTE

Finans hesabı kaydının ek özellikleri

**Birincil anahtar:** `FIN_ACCOUNT_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIN_ACCOUNT_ID` | varchar | 20 | Finans hesabı |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |
| `ATTR_DESCRIPTION` | varchar | 255 | Özellik açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FIN_ACCOUNT_ID` | [`FIN_ACCOUNT`](#fin_account) | FIN_ACCOUNT_ID ile eşleşir |

## FIN_ACCOUNT_TRANS

Finans hesabı hareketleri

**Birincil anahtar:** `FIN_ACCOUNT_TRANS_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIN_ACCOUNT_TRANS_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `FIN_ACCOUNT_TRANS_TYPE_ID` | varchar | 20 | Finans hesabı hareketi türü |
| `FIN_ACCOUNT_ID` | varchar | 20 | Finans hesabı |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `GL_RECONCILIATION_ID` | varchar | 20 | Mutabakat |
| `TRANSACTION_DATE` | timestamptz |  | İşlem tarihi |
| `ENTRY_DATE` | timestamptz |  | Kayıt tarihi |
| `AMOUNT` | numeric | 18,2 | Tutar |
| `PAYMENT_ID` | varchar | 20 | Ödeme |
| `ORDER_ID` | varchar | 20 | Sipariş |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Sipariş satır numarası |
| `PERFORMED_BY_PARTY_ID` | varchar | 20 | İşlemi yapan |
| `REASON_ENUM_ID` | varchar | 20 | Neden |
| `COMMENTS` | varchar | 255 | Yorum |
| `STATUS_ID` | varchar | 20 | Durum kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FIN_ACCOUNT_TRANS_TYPE_ID` | [`FIN_ACCOUNT_TRANS_TYPE`](#fin_account_trans_type) | FIN_ACCOUNT_TRANS_TYPE_ID ile eşleşir |
| `FIN_ACCOUNT_ID` | [`FIN_ACCOUNT`](#fin_account) | FIN_ACCOUNT_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `PAYMENT_ID` | [`PAYMENT`](#payment) | PAYMENT_ID ile eşleşir |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](10-siparis.md#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID birlikte eşleşir |
| `PERFORMED_BY_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `REASON_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | ENUM_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `GL_RECONCILIATION_ID` | [`GL_RECONCILIATION`](16-muhasebe.md#gl_reconciliation) | GL_RECONCILIATION_ID ile eşleşir |

## FIN_ACCOUNT_TRANS_TYPE

Finans hesabı hareketi türleri

**Birincil anahtar:** `FIN_ACCOUNT_TRANS_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIN_ACCOUNT_TRANS_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## FIN_ACCOUNT_TRANS_ATTRIBUTE

Finans hesabı hareketinin ek özellikleri

**Birincil anahtar:** `FIN_ACCOUNT_TRANS_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIN_ACCOUNT_TRANS_ID` | varchar | 20 | Finans hesabı hareketi |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |
| `ATTR_DESCRIPTION` | varchar | 255 | Özellik açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FIN_ACCOUNT_TRANS_ID` | [`FIN_ACCOUNT_TRANS`](#fin_account_trans) | FIN_ACCOUNT_TRANS_ID ile eşleşir |

## FIN_ACCOUNT_TRANS_TYPE_ATTR

Finans hesabı hareket türünün ek özellikleri

**Birincil anahtar:** `FIN_ACCOUNT_TRANS_TYPE_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIN_ACCOUNT_TRANS_TYPE_ID` | varchar | 20 | Finans hesabı hareketi türü |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FIN_ACCOUNT_TRANS_TYPE_ID` | [`FIN_ACCOUNT_TRANS_TYPE`](#fin_account_trans_type) | FIN_ACCOUNT_TRANS_TYPE_ID ile eşleşir |

## FIN_ACCOUNT_AUTH

Finans hesabındaki bloke tutarlar

**Birincil anahtar:** `FIN_ACCOUNT_AUTH_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIN_ACCOUNT_AUTH_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `FIN_ACCOUNT_ID` | varchar | 20 | Finans hesabı |
| `AMOUNT` | numeric | 18,2 | Tutar |
| `CURRENCY_UOM_ID` | varchar | 20 | Para birimi |
| `AUTHORIZATION_DATE` | timestamptz |  | Bloke tarihi |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FIN_ACCOUNT_ID` | [`FIN_ACCOUNT`](#fin_account) | FIN_ACCOUNT_ID ile eşleşir |

## FIN_ACCOUNT_TYPE_GL_ACCOUNT

Finans hesabı türünün muhasebe hesabı

**Birincil anahtar:** `FIN_ACCOUNT_TYPE_ID + ORGANIZATION_PARTY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `FIN_ACCOUNT_TYPE_ID` | varchar | 20 | Finans hesabı türü |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Şirketin kodu (muhasebesi tutulan kuruluş) |
| `GL_ACCOUNT_ID` | varchar | 20 | Muhasebe hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `FIN_ACCOUNT_TYPE_ID` | [`FIN_ACCOUNT_TYPE`](#fin_account_type) | FIN_ACCOUNT_TYPE_ID ile eşleşir |
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | GL_ACCOUNT_ID ile eşleşir |
