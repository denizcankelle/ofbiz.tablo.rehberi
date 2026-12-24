# Fatura ve Vergi Modülü

[← Ana sayfa](../README.md) · 31 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`INVOICE`](#invoice) | Faturalar (satış ve alış) | 16 |
| [`INVOICE_NOTE`](#invoice_note) | Fatura notları | 2 |
| [`INVOICE_TYPE_ATTR`](#invoice_type_attr) | Fatura türünün ek özellikleri | 3 |
| [`INVOICE_TYPE`](#invoice_type) | Fatura türleri | 4 |
| [`INVOICE_STATUS`](#invoice_status) | Fatura durum geçmişi | 4 |
| [`INVOICE_ROLE`](#invoice_role) | Fatura ile ilgili kişiler ve rolleri | 4 |
| [`INVOICE_CONTENT_TYPE`](#invoice_content_type) | Fatura içeriği türleri | 4 |
| [`INVOICE_CONTENT`](#invoice_content) | Fatura kaydına bağlı içerikler (belge, görsel, metin) | 5 |
| [`INVOICE_ATTRIBUTE`](#invoice_attribute) | Fatura kaydının ek özellikleri | 4 |
| [`INVOICE_ITEM`](#invoice_item) | Fatura satırları | 19 |
| [`INVOICE_ITEM_ASSOC`](#invoice_item_assoc) | Birbirine bağlı fatura satırları | 9 |
| [`INVOICE_ITEM_TYPE_GL_ACCOUNT`](#invoice_item_type_gl_account) | Fatura satırı türünün muhasebe hesabı | 3 |
| [`INVOICE_ITEM_TYPE_MAP`](#invoice_item_type_map) | Fatura türüne göre satır türü eşleştirmesi | 2 |
| [`INVOICE_CONTACT_MECH`](#invoice_contact_mech) | Faturanın adres ve iletişim bilgileri | 3 |
| [`INVOICE_TERM`](#invoice_term) | Fatura koşulları (ödeme vadesi) | 9 |
| [`INVOICE_TERM_ATTRIBUTE`](#invoice_term_attribute) | Fatura koşulu kaydının ek özellikleri | 4 |
| [`TAX_AUTHORITY`](#tax_authority) | Vergi daireleri ve vergi bölgeleri | 3 |
| [`TAX_AUTHORITY_ASSOC`](#tax_authority_assoc) | Vergi daireleri arasındaki ilişkiler | 5 |
| [`TAX_AUTHORITY_CATEGORY`](#tax_authority_category) | Vergi dairesinin vergiye tabi kategorileri | 3 |
| [`TAX_AUTHORITY_GL_ACCOUNT`](#tax_authority_gl_account) | Vergi dairesinin muhasebe hesabı | 4 |
| [`TAX_AUTHORITY_RATE_PRODUCT`](#tax_authority_rate_product) | Vergi oranları | 15 |
| [`TAX_AUTHORITY_RATE_TYPE`](#tax_authority_rate_type) | Vergi oranı türleri | 2 |
| [`PARTY_TAX_AUTH_INFO`](#party_tax_auth_info) | Kişi ve kuruluşların vergi numarası ve muafiyeti | 8 |
| [`RATE_TYPE`](#rate_type) | Ücret türleri (saatlik, günlük) | 2 |
| [`RATE_AMOUNT`](#rate_amount) | Ücret tutarları | 9 |
| [`PARTY_RATE_NEW`](#party_rate_new) | Kişinin ücret türleri | 6 |
| [`INVOICE_ITEM_ASSOC_TYPE`](#invoice_item_assoc_type) | Fatura satırı ilişkisi türleri | 4 |
| [`INVOICE_ITEM_ATTRIBUTE`](#invoice_item_attribute) | Fatura satırının ek özellikleri | 5 |
| [`INVOICE_ITEM_TYPE`](#invoice_item_type) | Fatura satırı türleri | 5 |
| [`INVOICE_ITEM_TYPE_ATTR`](#invoice_item_type_attr) | Fatura satırı türünün ek özellikleri | 3 |
| [`TAX_AUTHORITY_ASSOC_TYPE`](#tax_authority_assoc_type) | Vergi dairesi ilişkisi türleri | 2 |

## INVOICE

Faturalar (satış ve alış)

**Birincil anahtar:** `INVOICE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVOICE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `INVOICE_TYPE_ID` | varchar | 20 | Fatura türü |
| `PARTY_ID_FROM` | varchar | 20 | Faturayı kesen taraf |
| `PARTY_ID` | varchar | 20 | Faturayı alan taraf |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `BILLING_ACCOUNT_ID` | varchar | 20 | Açık hesap |
| `CONTACT_MECH_ID` | varchar | 20 | İletişim bilgisi |
| `INVOICE_DATE` | timestamptz |  | Fatura tarihi |
| `DUE_DATE` | timestamptz |  | Vade tarihi |
| `PAID_DATE` | timestamptz |  | Ödenme tarihi |
| `INVOICE_MESSAGE` | varchar | 255 | Fatura mesajı |
| `REFERENCE_NUMBER` | varchar | 60 | Referans numarası |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `CURRENCY_UOM_ID` | varchar | 20 | Para birimi |
| `RECURRENCE_INFO_ID` | varchar | 20 | Tekrarlama bilgisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVOICE_TYPE_ID` | [`INVOICE_TYPE`](#invoice_type) | INVOICE_TYPE_ID ile eşleşir |
| `PARTY_ID_FROM` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `BILLING_ACCOUNT_ID` | [`BILLING_ACCOUNT`](15-odeme.md#billing_account) | BILLING_ACCOUNT_ID ile eşleşir |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | CONTACT_MECH_ID ile eşleşir |
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `RECURRENCE_INFO_ID` | [`RECURRENCE_INFO`](24-sistem.md#recurrence_info) | RECURRENCE_INFO_ID ile eşleşir |

## INVOICE_NOTE

Fatura notları

**Birincil anahtar:** `INVOICE_ID + NOTE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVOICE_ID` | varchar | 20 | Fatura |
| `NOTE_ID` | varchar | 20 | Not |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVOICE_ID` | [`INVOICE`](#invoice) | INVOICE_ID ile eşleşir |
| `NOTE_ID` | [`NOTE_DATA`](23-ortak.md#note_data) | NOTE_ID ile eşleşir |

## INVOICE_TYPE_ATTR

Fatura türünün ek özellikleri

**Birincil anahtar:** `INVOICE_TYPE_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVOICE_TYPE_ID` | varchar | 20 | Fatura türü |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVOICE_TYPE_ID` | [`INVOICE_TYPE`](#invoice_type) | INVOICE_TYPE_ID ile eşleşir |

## INVOICE_TYPE

Fatura türleri

**Birincil anahtar:** `INVOICE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVOICE_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## INVOICE_STATUS

Fatura durum geçmişi

**Birincil anahtar:** `STATUS_ID + INVOICE_ID + STATUS_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `INVOICE_ID` | varchar | 20 | Fatura |
| `STATUS_DATE` | timestamptz |  | Durum tarihi |
| `CHANGE_BY_USER_LOGIN_ID` | varchar | 255 | Değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `INVOICE_ID` | [`INVOICE`](#invoice) | INVOICE_ID ile eşleşir |
| `CHANGE_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |

## INVOICE_ROLE

Fatura ile ilgili kişiler ve rolleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `INVOICE_ID + PARTY_ID + ROLE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVOICE_ID` | varchar | 20 | Fatura |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `PERCENTAGE` | numeric | 18,6 | Yüzde |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVOICE_ID` | [`INVOICE`](#invoice) | INVOICE_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |

## INVOICE_CONTENT_TYPE

Fatura içeriği türleri

**Birincil anahtar:** `INVOICE_CONTENT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVOICE_CONTENT_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## INVOICE_CONTENT

Fatura kaydına bağlı içerikler (belge, görsel, metin)

**Birincil anahtar:** `CONTENT_ID + INVOICE_ID + INVOICE_CONTENT_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTENT_ID` | varchar | 20 | İçerik |
| `INVOICE_ID` | varchar | 20 | Fatura |
| `INVOICE_CONTENT_TYPE_ID` | varchar | 20 | Fatura içeriği türü |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVOICE_ID` | [`INVOICE`](#invoice) | INVOICE_ID ile eşleşir |
| `CONTENT_ID` | [`CONTENT`](22-icerik.md#content) | CONTENT_ID ile eşleşir |
| `INVOICE_CONTENT_TYPE_ID` | [`INVOICE_CONTENT_TYPE`](#invoice_content_type) | INVOICE_CONTENT_TYPE_ID ile eşleşir |

## INVOICE_ATTRIBUTE

Fatura kaydının ek özellikleri

**Birincil anahtar:** `INVOICE_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVOICE_ID` | varchar | 20 | Fatura |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |
| `ATTR_DESCRIPTION` | varchar | 255 | Özellik açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVOICE_ID` | [`INVOICE`](#invoice) | INVOICE_ID ile eşleşir |

## INVOICE_ITEM

Fatura satırları

**Birincil anahtar:** `INVOICE_ID + INVOICE_ITEM_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVOICE_ID` | varchar | 20 | Fatura |
| `INVOICE_ITEM_SEQ_ID` | varchar | 20 | Fatura satır numarası |
| `INVOICE_ITEM_TYPE_ID` | varchar | 20 | Fatura satırı türü |
| `OVERRIDE_GL_ACCOUNT_ID` | varchar | 20 | Elle seçilen muhasebe hesabı |
| `OVERRIDE_ORG_PARTY_ID` | varchar | 20 | Kampanyayı üstlenen kuruluş |
| `INVENTORY_ITEM_ID` | varchar | 20 | Stok kaydı |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `PRODUCT_FEATURE_ID` | varchar | 20 | Ürün özelliği |
| `PARENT_INVOICE_ID` | varchar | 20 | Bağlı olduğu fatura |
| `PARENT_INVOICE_ITEM_SEQ_ID` | varchar | 20 | Bağlı olduğu fatura satırı |
| `UOM_ID` | varchar | 20 | Ölçü birimi |
| `TAXABLE_FLAG` | char | 1 | Vergiye tabi mi? (`Y`, `N`) |
| `QUANTITY` | numeric | 18,6 | Miktar |
| `AMOUNT` | numeric | 18,3 | Birim tutar (satır tutarı `QUANTITY` ile çarpılır) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `TAX_AUTH_PARTY_ID` | varchar | 20 | Vergi dairesinin kodu |
| `TAX_AUTH_GEO_ID` | varchar | 20 | Vergi bölgesi |
| `TAX_AUTHORITY_RATE_SEQ_ID` | varchar | 20 | Vergi oranı numarası |
| `SALES_OPPORTUNITY_ID` | varchar | 20 | Satış fırsatı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVOICE_ITEM_TYPE_ID` | [`INVOICE_ITEM_TYPE`](#invoice_item_type) | INVOICE_ITEM_TYPE_ID ile eşleşir |
| `INVOICE_ID` | [`INVOICE`](#invoice) | INVOICE_ID ile eşleşir |
| `INVENTORY_ITEM_ID` | [`INVENTORY_ITEM`](08-stok.md#inventory_item) | INVENTORY_ITEM_ID ile eşleşir |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `PRODUCT_FEATURE_ID` | [`PRODUCT_FEATURE`](05-kategori.md#product_feature) | PRODUCT_FEATURE_ID ile eşleşir |
| `UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `OVERRIDE_GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | GL_ACCOUNT_ID ile eşleşir |
| `TAX_AUTH_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `TAX_AUTH_GEO_ID` | [`GEO`](23-ortak.md#geo) | GEO_ID ile eşleşir |
| `TAX_AUTHORITY_RATE_SEQ_ID` | [`TAX_AUTHORITY_RATE_PRODUCT`](#tax_authority_rate_product) | TAX_AUTHORITY_RATE_SEQ_ID ile eşleşir |
| `OVERRIDE_ORG_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `SALES_OPPORTUNITY_ID` | [`SALES_OPPORTUNITY`](21-pazarlama.md#sales_opportunity) | SALES_OPPORTUNITY_ID ile eşleşir |

## INVOICE_ITEM_ASSOC

Birbirine bağlı fatura satırları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `INVOICE_ID_FROM + INVOICE_ITEM_SEQ_ID_FROM + INVOICE_ID_TO + INVOICE_ITEM_SEQ_ID_TO + INVOICE_ITEM_ASSOC_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVOICE_ID_FROM` | varchar | 20 | Kaynak fatura |
| `INVOICE_ID_TO` | varchar | 20 | Hedef fatura |
| `INVOICE_ITEM_ASSOC_TYPE_ID` | varchar | 20 | Tür kodu |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `PARTY_ID_FROM` | varchar | 20 | İlişkinin ilk tarafı |
| `PARTY_ID_TO` | varchar | 20 | İlişkinin ikinci tarafı |
| `QUANTITY` | numeric | 18,6 | Miktar |
| `AMOUNT` | numeric | 18,2 | Tutar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVOICE_ITEM_ASSOC_TYPE_ID` | [`INVOICE_ITEM_ASSOC_TYPE`](#invoice_item_assoc_type) | INVOICE_ITEM_ASSOC_TYPE_ID ile eşleşir |
| `PARTY_ID_FROM` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `PARTY_ID_TO` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |

## INVOICE_ITEM_TYPE_GL_ACCOUNT

Fatura satırı türünün muhasebe hesabı

**Birincil anahtar:** `INVOICE_ITEM_TYPE_ID + ORGANIZATION_PARTY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVOICE_ITEM_TYPE_ID` | varchar | 20 | Fatura satırı türü |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Şirketin kodu (muhasebesi tutulan kuruluş) |
| `GL_ACCOUNT_ID` | varchar | 20 | Muhasebe hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVOICE_ITEM_TYPE_ID` | [`INVOICE_ITEM_TYPE`](#invoice_item_type) | INVOICE_ITEM_TYPE_ID ile eşleşir |
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | GL_ACCOUNT_ID ile eşleşir |

## INVOICE_ITEM_TYPE_MAP

Fatura türüne göre satır türü eşleştirmesi

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `INVOICE_ITEM_MAP_KEY + INVOICE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVOICE_TYPE_ID` | varchar | 20 | Fatura türü |
| `INVOICE_ITEM_TYPE_ID` | varchar | 20 | Fatura satırı türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVOICE_ITEM_TYPE_ID` | [`INVOICE_ITEM_TYPE`](#invoice_item_type) | INVOICE_ITEM_TYPE_ID ile eşleşir |
| `INVOICE_TYPE_ID` | [`INVOICE_TYPE`](#invoice_type) | INVOICE_TYPE_ID ile eşleşir |

## INVOICE_CONTACT_MECH

Faturanın adres ve iletişim bilgileri

**Birincil anahtar:** `INVOICE_ID + CONTACT_MECH_PURPOSE_TYPE_ID + CONTACT_MECH_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVOICE_ID` | varchar | 20 | Fatura |
| `CONTACT_MECH_PURPOSE_TYPE_ID` | varchar | 20 | İletişim amacı |
| `CONTACT_MECH_ID` | varchar | 20 | İletişim bilgisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVOICE_ID` | [`INVOICE`](#invoice) | INVOICE_ID ile eşleşir |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](02-iletisim.md#contact_mech) | CONTACT_MECH_ID ile eşleşir |
| `CONTACT_MECH_PURPOSE_TYPE_ID` | [`CONTACT_MECH_PURPOSE_TYPE`](02-iletisim.md#contact_mech_purpose_type) | CONTACT_MECH_PURPOSE_TYPE_ID ile eşleşir |

## INVOICE_TERM

Fatura koşulları (ödeme vadesi)

**Birincil anahtar:** `INVOICE_TERM_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVOICE_TERM_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `TERM_TYPE_ID` | varchar | 20 | Koşul türü |
| `INVOICE_ID` | varchar | 20 | Fatura |
| `INVOICE_ITEM_SEQ_ID` | varchar | 20 | Fatura satır numarası |
| `TERM_VALUE` | numeric | 18,2 | Koşulun değeri |
| `TERM_DAYS` | numeric | 20,0 | Koşuldaki gün sayısı |
| `TEXT_VALUE` | varchar | 255 | Metin değeri |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `UOM_ID` | varchar | 20 | Ölçü birimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TERM_TYPE_ID` | [`TERM_TYPE`](03-sozlesme.md#term_type) | TERM_TYPE_ID ile eşleşir |
| `INVOICE_ID` | [`INVOICE`](#invoice) | INVOICE_ID ile eşleşir |
| `INVOICE_ITEM_SEQ_ID` | [`INVOICE_ITEM`](#invoice_item) | INVOICE_ID, INVOICE_ITEM_SEQ_ID birlikte eşleşir |

## INVOICE_TERM_ATTRIBUTE

Fatura koşulu kaydının ek özellikleri

**Birincil anahtar:** `INVOICE_TERM_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVOICE_TERM_ID` | varchar | 20 | Fatura koşulu |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |
| `ATTR_DESCRIPTION` | varchar | 255 | Özellik açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVOICE_TERM_ID` | [`INVOICE_TERM`](#invoice_term) | INVOICE_TERM_ID ile eşleşir |

## TAX_AUTHORITY

Vergi daireleri ve vergi bölgeleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `TAX_AUTH_GEO_ID + TAX_AUTH_PARTY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TAX_AUTH_GEO_ID` | varchar | 20 | Vergi bölgesi |
| `TAX_AUTH_PARTY_ID` | varchar | 20 | Vergi dairesinin kodu |
| `INCLUDE_TAX_IN_PRICE` | char | 1 | Fiyata vergi dahil mi? (`Y`, `N`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TAX_AUTH_GEO_ID` | [`GEO`](23-ortak.md#geo) | GEO_ID ile eşleşir |
| `TAX_AUTH_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |

## TAX_AUTHORITY_ASSOC

Vergi daireleri arasındaki ilişkiler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `TAX_AUTH_GEO_ID + TAX_AUTH_PARTY_ID + TO_TAX_AUTH_GEO_ID + TO_TAX_AUTH_PARTY_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TAX_AUTH_GEO_ID` | varchar | 20 | Vergi bölgesi |
| `TAX_AUTH_PARTY_ID` | varchar | 20 | Vergi dairesinin kodu |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `TAX_AUTHORITY_ASSOC_TYPE_ID` | varchar | 20 | Tür kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TAX_AUTH_PARTY_ID` | [`TAX_AUTHORITY`](#tax_authority) | TAX_AUTH_GEO_ID, TAX_AUTH_PARTY_ID birlikte eşleşir |
| `TAX_AUTHORITY_ASSOC_TYPE_ID` | [`TAX_AUTHORITY_ASSOC_TYPE`](#tax_authority_assoc_type) | TAX_AUTHORITY_ASSOC_TYPE_ID ile eşleşir |

## TAX_AUTHORITY_CATEGORY

Vergi dairesinin vergiye tabi kategorileri

**Birincil anahtar:** `TAX_AUTH_GEO_ID + TAX_AUTH_PARTY_ID + PRODUCT_CATEGORY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TAX_AUTH_GEO_ID` | varchar | 20 | Vergi bölgesi |
| `TAX_AUTH_PARTY_ID` | varchar | 20 | Vergi dairesinin kodu |
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Ürün kategorisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TAX_AUTH_PARTY_ID` | [`TAX_AUTHORITY`](#tax_authority) | TAX_AUTH_GEO_ID, TAX_AUTH_PARTY_ID birlikte eşleşir |
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](05-kategori.md#product_category) | PRODUCT_CATEGORY_ID ile eşleşir |

## TAX_AUTHORITY_GL_ACCOUNT

Vergi dairesinin muhasebe hesabı

**Birincil anahtar:** `TAX_AUTH_GEO_ID + TAX_AUTH_PARTY_ID + ORGANIZATION_PARTY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TAX_AUTH_GEO_ID` | varchar | 20 | Vergi bölgesi |
| `TAX_AUTH_PARTY_ID` | varchar | 20 | Vergi dairesinin kodu |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Şirketin kodu (muhasebesi tutulan kuruluş) |
| `GL_ACCOUNT_ID` | varchar | 20 | Muhasebe hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TAX_AUTH_PARTY_ID` | [`TAX_AUTHORITY`](#tax_authority) | TAX_AUTH_GEO_ID, TAX_AUTH_PARTY_ID birlikte eşleşir |
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | GL_ACCOUNT_ID ile eşleşir |

## TAX_AUTHORITY_RATE_PRODUCT

Vergi oranları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `TAX_AUTHORITY_RATE_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TAX_AUTHORITY_RATE_SEQ_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `TAX_AUTH_GEO_ID` | varchar | 20 | Vergi bölgesi |
| `TAX_AUTH_PARTY_ID` | varchar | 20 | Vergi dairesinin kodu |
| `TAX_AUTHORITY_RATE_TYPE_ID` | varchar | 20 | Vergi oranı türü |
| `PRODUCT_STORE_ID` | varchar | 20 | Mağaza |
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Ürün kategorisi |
| `MIN_ITEM_PRICE` | numeric | 18,2 | En az birim fiyat |
| `MIN_PURCHASE` | numeric | 18,2 | En az alışveriş tutarı |
| `TAX_SHIPPING` | char | 1 | Kargo vergilenir mi? (`Y`, `N`) |
| `TAX_PERCENTAGE` | numeric | 18,6 | Vergi yüzdesi |
| `TAX_PROMOTIONS` | char | 1 | Kampanyalar vergiyi etkiler mi? (`Y`, `N`) |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `IS_TAX_IN_SHIPPING_PRICE` | char | 1 | Kargo ücretine vergi dahil mi? (`Y`, `N`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `TAX_AUTH_PARTY_ID` | [`TAX_AUTHORITY`](#tax_authority) | TAX_AUTH_GEO_ID, TAX_AUTH_PARTY_ID birlikte eşleşir |
| `TAX_AUTHORITY_RATE_TYPE_ID` | [`TAX_AUTHORITY_RATE_TYPE`](#tax_authority_rate_type) | TAX_AUTHORITY_RATE_TYPE_ID ile eşleşir |
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](07-magaza.md#product_store) | PRODUCT_STORE_ID ile eşleşir |
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](05-kategori.md#product_category) | PRODUCT_CATEGORY_ID ile eşleşir |

## TAX_AUTHORITY_RATE_TYPE

Vergi oranı türleri

**Birincil anahtar:** `TAX_AUTHORITY_RATE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TAX_AUTHORITY_RATE_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## PARTY_TAX_AUTH_INFO

Kişi ve kuruluşların vergi numarası ve muafiyeti

**Birincil anahtar:** `PARTY_ID + TAX_AUTH_GEO_ID + TAX_AUTH_PARTY_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `TAX_AUTH_GEO_ID` | varchar | 20 | Vergi bölgesi |
| `TAX_AUTH_PARTY_ID` | varchar | 20 | Vergi dairesinin kodu |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `PARTY_TAX_ID` | varchar | 60 | Vergi numarası |
| `IS_EXEMPT` | char | 1 | Vergiden muaf mı? (`Y`, `N`) |
| `IS_NEXUS` | char | 1 | Vergi yükümlülüğü var mı? (`Y`, `N`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `TAX_AUTH_PARTY_ID` | [`TAX_AUTHORITY`](#tax_authority) | TAX_AUTH_GEO_ID, TAX_AUTH_PARTY_ID birlikte eşleşir |

## RATE_TYPE

Ücret türleri (saatlik, günlük)

**Birincil anahtar:** `RATE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RATE_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## RATE_AMOUNT

Ücret tutarları

**Birincil anahtar:** `RATE_TYPE_ID + RATE_CURRENCY_UOM_ID + PERIOD_TYPE_ID + PARTY_ID + WORK_EFFORT_ID + EMPL_POSITION_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `RATE_TYPE_ID` | varchar | 20 | Ücret türü |
| `RATE_CURRENCY_UOM_ID` | varchar | 20 | Ücretin para birimi |
| `PERIOD_TYPE_ID` | varchar | 20 | Dönem türü |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `WORK_EFFORT_ID` | varchar | 20 | İş |
| `EMPL_POSITION_TYPE_ID` | varchar | 20 | Kadro türü |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `RATE_AMOUNT` | numeric | 18,2 | Ücret tutarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `RATE_TYPE_ID` | [`RATE_TYPE`](#rate_type) | RATE_TYPE_ID ile eşleşir |
| `RATE_CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `WORK_EFFORT_ID` | [`WORK_EFFORT`](19-is.md#work_effort) | WORK_EFFORT_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `EMPL_POSITION_TYPE_ID` | [`EMPL_POSITION_TYPE`](20-ik.md#empl_position_type) | EMPL_POSITION_TYPE_ID ile eşleşir |
| `PERIOD_TYPE_ID` | [`PERIOD_TYPE`](23-ortak.md#period_type) | PERIOD_TYPE_ID ile eşleşir |

## PARTY_RATE_NEW

Kişinin ücret türleri

**Birincil anahtar:** `PARTY_ID + RATE_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `RATE_TYPE_ID` | varchar | 20 | Ücret türü |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `DEFAULT_RATE` | char | 1 | Varsayılan ücret mi? (`Y`, `N`) |
| `PERCENTAGE_USED` | float8 |  | Kullanılan yüzde |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `RATE_TYPE_ID` | [`RATE_TYPE`](#rate_type) | RATE_TYPE_ID ile eşleşir |

## INVOICE_ITEM_ASSOC_TYPE

Fatura satırı ilişkisi türleri

**Birincil anahtar:** `INVOICE_ITEM_ASSOC_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVOICE_ITEM_ASSOC_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## INVOICE_ITEM_ATTRIBUTE

Fatura satırının ek özellikleri

**Birincil anahtar:** `INVOICE_ID + INVOICE_ITEM_SEQ_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVOICE_ID` | varchar | 20 | Fatura |
| `INVOICE_ITEM_SEQ_ID` | varchar | 20 | Fatura satır numarası |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |
| `ATTR_DESCRIPTION` | varchar | 255 | Özellik açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVOICE_ITEM_SEQ_ID` | [`INVOICE_ITEM`](#invoice_item) | INVOICE_ID, INVOICE_ITEM_SEQ_ID birlikte eşleşir |

## INVOICE_ITEM_TYPE

Fatura satırı türleri

**Birincil anahtar:** `INVOICE_ITEM_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVOICE_ITEM_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `DEFAULT_GL_ACCOUNT_ID` | varchar | 20 | Varsayılan muhasebe hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DEFAULT_GL_ACCOUNT_ID` | [`GL_ACCOUNT`](16-muhasebe.md#gl_account) | GL_ACCOUNT_ID ile eşleşir |

## INVOICE_ITEM_TYPE_ATTR

Fatura satırı türünün ek özellikleri

**Birincil anahtar:** `INVOICE_ITEM_TYPE_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `INVOICE_ITEM_TYPE_ID` | varchar | 20 | Fatura satırı türü |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `INVOICE_ITEM_TYPE_ID` | [`INVOICE_ITEM_TYPE`](#invoice_item_type) | INVOICE_ITEM_TYPE_ID ile eşleşir |

## TAX_AUTHORITY_ASSOC_TYPE

Vergi dairesi ilişkisi türleri

**Birincil anahtar:** `TAX_AUTHORITY_ASSOC_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TAX_AUTHORITY_ASSOC_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
