# Muhasebe ve Bütçe Modülü

[← Ana sayfa](../README.md) · 50 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`ACCTG_TRANS`](#acctg_trans) | Muhasebe fişleri | 28 |
| [`ACCTG_TRANS_TYPE`](#acctg_trans_type) | Muhasebe fişi türleri | 4 |
| [`ACCTG_TRANS_ENTRY`](#acctg_trans_entry) | Muhasebe fişi satırları (borç, alacak) | 25 |
| [`ACCTG_TRANS_ENTRY_TYPE`](#acctg_trans_entry_type) | Muhasebe satırı türleri | 4 |
| [`ACCTG_TRANS_ATTRIBUTE`](#acctg_trans_attribute) | Muhasebe fişinin ek özellikleri | 4 |
| [`ACCTG_TRANS_TYPE_ATTR`](#acctg_trans_type_attr) | Fiş türünün ek özellikleri | 3 |
| [`GL_ACCOUNT`](#gl_account) | Hesap planı | 11 |
| [`GL_ACCOUNT_TYPE`](#gl_account_type) | Muhasebe hesabı türleri | 4 |
| [`GL_ACCOUNT_ROLE`](#gl_account_role) | Muhasebe hesabı ile ilgili kişiler ve rolleri | 5 |
| [`GL_ACCOUNT_CLASS`](#gl_account_class) | Hesap sınıfları (varlık, borç, gelir, gider) | 5 |
| [`GL_ACCOUNT_ORGANIZATION`](#gl_account_organization) | Şirketin kullandığı hesaplar | 5 |
| [`GL_ACCOUNT_HISTORY`](#gl_account_history) | Hesapların dönem toplamları | 7 |
| [`GL_ACCOUNT_GROUP`](#gl_account_group) | Hesap grupları | 3 |
| [`GL_ACCOUNT_GROUP_TYPE`](#gl_account_group_type) | Hesap grubu türleri | 2 |
| [`GL_ACCOUNT_GROUP_MEMBER`](#gl_account_group_member) | Gruptaki hesaplar | 3 |
| [`GL_ACCOUNT_TYPE_DEFAULT`](#gl_account_type_default) | Hesap türünün varsayılan hesabı | 3 |
| [`GL_ACCOUNT_CATEGORY`](#gl_account_category) | Hesap kategorileri (maliyet merkezi) | 3 |
| [`GL_ACCOUNT_CATEGORY_TYPE`](#gl_account_category_type) | Hesap kategorisi türleri | 2 |
| [`GL_ACCOUNT_CATEGORY_MEMBER`](#gl_account_category_member) | Kategorideki hesaplar ve payları | 5 |
| [`GL_BUDGET_XREF`](#gl_budget_xref) | Muhasebe hesabı ile bütçe kalemi eşleştirmesi | 5 |
| [`GL_FISCAL_TYPE`](#gl_fiscal_type) | Mali kayıt türleri (gerçekleşen, bütçe) | 2 |
| [`GL_JOURNAL`](#gl_journal) | Muhasebe defterleri | 5 |
| [`GL_RECONCILIATION`](#gl_reconciliation) | Hesap mutabakatları | 13 |
| [`GL_RECONCILIATION_ENTRY`](#gl_reconciliation_entry) | Mutabakattaki muhasebe satırları | 4 |
| [`GL_RESOURCE_TYPE`](#gl_resource_type) | Hesap kaynak türleri | 2 |
| [`GL_XBRL_CLASS`](#gl_xbrl_class) | XBRL sınıfları | 2 |
| [`PARTY_ACCTG_PREFERENCE`](#party_acctg_preference) | Şirketin muhasebe ayarları | 14 |
| [`PARTY_PREF_DOC_TYPE_TPL`](#party_pref_doc_type_tpl) | Şirketin belge şablonları | 8 |
| [`PARTY_GL_ACCOUNT`](#party_gl_account) | Kişi ve kuruluşların muhasebe hesapları | 5 |
| [`PRODUCT_AVERAGE_COST`](#product_average_cost) | Ürünün ortalama maliyeti | 7 |
| [`SETTLEMENT_TERM`](#settlement_term) | Kapanış koşulları | 4 |
| [`VARIANCE_REASON_GL_ACCOUNT`](#variance_reason_gl_account) | Sayım farkı nedeninin muhasebe hesabı | 3 |
| [`BUDGET`](#budget) | Bütçeler | 4 |
| [`BUDGET_TYPE_ATTR`](#budget_type_attr) | Bütçe türünün ek özellikleri | 3 |
| [`BUDGET_TYPE`](#budget_type) | Bütçe türleri | 4 |
| [`BUDGET_STATUS`](#budget_status) | Bütçe durum geçmişi | 5 |
| [`BUDGET_ROLE`](#budget_role) | Bütçe ile ilgili kişiler ve rolleri | 3 |
| [`BUDGET_ATTRIBUTE`](#budget_attribute) | Bütçe kaydının ek özellikleri | 4 |
| [`BUDGET_ITEM`](#budget_item) | Bütçe kalemleri | 6 |
| [`BUDGET_ITEM_TYPE_ATTR`](#budget_item_type_attr) | Bütçe kalemi türünün ek özellikleri | 3 |
| [`BUDGET_ITEM_TYPE`](#budget_item_type) | Bütçe kalemi türleri | 4 |
| [`BUDGET_ITEM_ATTRIBUTE`](#budget_item_attribute) | Bütçe kalemi kaydının ek özellikleri | 5 |
| [`BUDGET_REVIEW`](#budget_review) | Bütçe incelemeleri | 4 |
| [`BUDGET_REVISION`](#budget_revision) | Bütçe revizyonları | 3 |
| [`BUDGET_REVISION_IMPACT`](#budget_revision_impact) | Revizyonun bütçe kalemlerine etkisi | 5 |
| [`BUDGET_SCENARIO`](#budget_scenario) | Bütçe senaryoları | 2 |
| [`BUDGET_SCENARIO_APPLICATION`](#budget_scenario_application) | Bütçeye uygulanan senaryolar | 5 |
| [`BUDGET_SCENARIO_RULE`](#budget_scenario_rule) | Senaryo kuralları | 4 |
| [`BUDGET_REVIEW_RESULT_TYPE`](#budget_review_result_type) | Bütçe incelemesi sonuç türleri | 3 |
| [`PRODUCT_AVERAGE_COST_TYPE`](#product_average_cost_type) | Ortalama maliyet türleri | 4 |

## ACCTG_TRANS

Muhasebe fişleri

**Birincil anahtar:** `ACCTG_TRANS_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ACCTG_TRANS_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `ACCTG_TRANS_TYPE_ID` | varchar | 20 | Muhasebe fişi türü |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `TRANSACTION_DATE` | timestamptz |  | İşlem tarihi |
| `IS_POSTED` | char | 1 | Deftere işlendi mi? (`Y`, `N`) |
| `POSTED_DATE` | timestamptz |  | Deftere işlenme tarihi |
| `SCHEDULED_POSTING_DATE` | timestamptz |  | Planlanan işlenme tarihi |
| `GL_JOURNAL_ID` | varchar | 20 | Muhasebe defteri |
| `GL_FISCAL_TYPE_ID` | varchar | 20 | Mali kayıt türü |
| `VOUCHER_REF` | varchar | 60 | Belge numarası |
| `VOUCHER_DATE` | timestamptz |  | Belge tarihi |
| `GROUP_STATUS_ID` | varchar | 20 | Fiş durumu |
| `FIXED_ASSET_ID` | varchar | 20 | Duran varlık |
| `INVENTORY_ITEM_ID` | varchar | 20 | Stok kaydı |
| `PHYSICAL_INVENTORY_ID` | varchar | 20 | Stok sayımı |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `INVOICE_ID` | varchar | 20 | Fatura |
| `PAYMENT_ID` | varchar | 20 | Ödeme |
| `FIN_ACCOUNT_TRANS_ID` | varchar | 20 | Finans hesabı hareketi |
| `SHIPMENT_ID` | varchar | 20 | Sevkiyat |
| `RECEIPT_ID` | varchar | 20 | Mal kabul numarası |
| `WORK_EFFORT_ID` | varchar | 20 | İş |
| `THEIR_ACCTG_TRANS_ID` | varchar | 60 | Karşı tarafın fiş numarası |
| `CREATED_DATE` | timestamptz |  | Oluşturma tarihi |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Oluşturan kullanıcı |
| `LAST_MODIFIED_DATE` | timestamptz |  | Son değişiklik tarihi |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ACCTG_TRANS_TYPE_ID` | [`ACCTG_TRANS_TYPE`](#acctg_trans_type) | ACCTG_TRANS_TYPE_ID ile eşleşir |
| `GL_JOURNAL_ID` | [`GL_JOURNAL`](#gl_journal) | GL_JOURNAL_ID ile eşleşir |
| `GL_FISCAL_TYPE_ID` | [`GL_FISCAL_TYPE`](#gl_fiscal_type) | GL_FISCAL_TYPE_ID ile eşleşir |
| `GROUP_STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](17-varlik.md#fixed_asset) | FIXED_ASSET_ID ile eşleşir |
| `PHYSICAL_INVENTORY_ID` | [`PHYSICAL_INVENTORY`](08-stok.md#physical_inventory) | PHYSICAL_INVENTORY_ID ile eşleşir |
| `INVENTORY_ITEM_ID` | [`INVENTORY_ITEM`](08-stok.md#inventory_item) | INVENTORY_ITEM_ID ile eşleşir |
| `PHYSICAL_INVENTORY_ID` | [`INVENTORY_ITEM_VARIANCE`](08-stok.md#inventory_item_variance) | INVENTORY_ITEM_ID, PHYSICAL_INVENTORY_ID birlikte eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |
| `INVOICE_ID` | [`INVOICE`](14-fatura.md#invoice) | INVOICE_ID ile eşleşir |
| `PAYMENT_ID` | [`PAYMENT`](15-odeme.md#payment) | PAYMENT_ID ile eşleşir |
| `FIN_ACCOUNT_TRANS_ID` | [`FIN_ACCOUNT_TRANS`](15-odeme.md#fin_account_trans) | FIN_ACCOUNT_TRANS_ID ile eşleşir |
| `SHIPMENT_ID` | [`SHIPMENT`](13-sevkiyat.md#shipment) | SHIPMENT_ID ile eşleşir |
| `RECEIPT_ID` | [`SHIPMENT_RECEIPT`](13-sevkiyat.md#shipment_receipt) | RECEIPT_ID ile eşleşir |
| `WORK_EFFORT_ID` | [`WORK_EFFORT`](19-is.md#work_effort) | WORK_EFFORT_ID ile eşleşir |

## ACCTG_TRANS_TYPE

Muhasebe fişi türleri

**Birincil anahtar:** `ACCTG_TRANS_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ACCTG_TRANS_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## ACCTG_TRANS_ENTRY

Muhasebe fişi satırları (borç, alacak)

**Birincil anahtar:** `ACCTG_TRANS_ID + ACCTG_TRANS_ENTRY_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ACCTG_TRANS_ID` | varchar | 20 | Muhasebe fişi |
| `ACCTG_TRANS_ENTRY_SEQ_ID` | varchar | 20 | Fiş satır numarası |
| `ACCTG_TRANS_ENTRY_TYPE_ID` | varchar | 20 | Muhasebe satırı türü |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `VOUCHER_REF` | varchar | 60 | Belge numarası |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `THEIR_PARTY_ID` | varchar | 20 | Karşı tarafın kodu |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `THEIR_PRODUCT_ID` | varchar | 20 | Karşı tarafın ürün kodu |
| `INVENTORY_ITEM_ID` | varchar | 20 | Stok kaydı |
| `GL_ACCOUNT_TYPE_ID` | varchar | 20 | Muhasebe hesabı türü |
| `GL_ACCOUNT_ID` | varchar | 20 | Muhasebe hesabı |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Şirketin kodu (muhasebesi tutulan kuruluş) |
| `AMOUNT` | numeric | 18,2 | Tutar (muhasebe para birimi) |
| `CURRENCY_UOM_ID` | varchar | 20 | Para birimi |
| `ORIG_AMOUNT` | numeric | 18,2 | İşlemin para birimindeki tutar |
| `ORIG_CURRENCY_UOM_ID` | varchar | 20 | İşlemin para birimi |
| `DEBIT_CREDIT_FLAG` | char | 1 | Borç veya alacak (`D` borç, `C` alacak) |
| `DUE_DATE` | date |  | Vade tarihi |
| `GROUP_ID` | varchar | 20 | Grup kodu |
| `TAX_ID` | varchar | 20 | Vergi kodu |
| `RECONCILE_STATUS_ID` | varchar | 20 | Mutabakat durumu |
| `SETTLEMENT_TERM_ID` | varchar | 20 | Kapanış koşulu |
| `IS_SUMMARY` | char | 1 | Özet kayıt mı? (`Y`, `N`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ACCTG_TRANS_ENTRY_TYPE_ID` | [`ACCTG_TRANS_ENTRY_TYPE`](#acctg_trans_entry_type) | ACCTG_TRANS_ENTRY_TYPE_ID ile eşleşir |
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `ORIG_CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `ACCTG_TRANS_ID` | [`ACCTG_TRANS`](#acctg_trans) | ACCTG_TRANS_ID ile eşleşir |
| `INVENTORY_ITEM_ID` | [`INVENTORY_ITEM`](08-stok.md#inventory_item) | INVENTORY_ITEM_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |
| `GL_ACCOUNT_TYPE_ID` | [`GL_ACCOUNT_TYPE`](#gl_account_type) | GL_ACCOUNT_TYPE_ID ile eşleşir |
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](#gl_account) | GL_ACCOUNT_ID ile eşleşir |
| `ORGANIZATION_PARTY_ID` | [`GL_ACCOUNT_ORGANIZATION`](#gl_account_organization) | GL_ACCOUNT_ID, ORGANIZATION_PARTY_ID birlikte eşleşir |
| `RECONCILE_STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `SETTLEMENT_TERM_ID` | [`SETTLEMENT_TERM`](#settlement_term) | SETTLEMENT_TERM_ID ile eşleşir |

## ACCTG_TRANS_ENTRY_TYPE

Muhasebe satırı türleri

**Birincil anahtar:** `ACCTG_TRANS_ENTRY_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ACCTG_TRANS_ENTRY_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## ACCTG_TRANS_ATTRIBUTE

Muhasebe fişinin ek özellikleri

**Birincil anahtar:** `ACCTG_TRANS_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ACCTG_TRANS_ID` | varchar | 20 | Muhasebe fişi |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |
| `ATTR_DESCRIPTION` | varchar | 255 | Özellik açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ACCTG_TRANS_ID` | [`ACCTG_TRANS`](#acctg_trans) | ACCTG_TRANS_ID ile eşleşir |

## ACCTG_TRANS_TYPE_ATTR

Fiş türünün ek özellikleri

**Birincil anahtar:** `ACCTG_TRANS_TYPE_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ACCTG_TRANS_TYPE_ID` | varchar | 20 | Muhasebe fişi türü |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ACCTG_TRANS_TYPE_ID` | [`ACCTG_TRANS_TYPE`](#acctg_trans_type) | ACCTG_TRANS_TYPE_ID ile eşleşir |

## GL_ACCOUNT

Hesap planı

**Birincil anahtar:** `GL_ACCOUNT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GL_ACCOUNT_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `GL_ACCOUNT_TYPE_ID` | varchar | 20 | Muhasebe hesabı türü |
| `GL_ACCOUNT_CLASS_ID` | varchar | 20 | Hesap sınıfı |
| `GL_RESOURCE_TYPE_ID` | varchar | 20 | Hesap kaynak türü |
| `GL_XBRL_CLASS_ID` | varchar | 20 | XBRL sınıfı |
| `PARENT_GL_ACCOUNT_ID` | varchar | 20 | Üst hesap |
| `ACCOUNT_CODE` | varchar | 100 | Hesap kodu |
| `ACCOUNT_NAME` | varchar | 100 | Hesap adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `EXTERNAL_ID` | varchar | 20 | Dış sistemdeki kod |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `GL_ACCOUNT_TYPE_ID` | [`GL_ACCOUNT_TYPE`](#gl_account_type) | GL_ACCOUNT_TYPE_ID ile eşleşir |
| `GL_ACCOUNT_CLASS_ID` | [`GL_ACCOUNT_CLASS`](#gl_account_class) | GL_ACCOUNT_CLASS_ID ile eşleşir |
| `GL_RESOURCE_TYPE_ID` | [`GL_RESOURCE_TYPE`](#gl_resource_type) | GL_RESOURCE_TYPE_ID ile eşleşir |
| `GL_XBRL_CLASS_ID` | [`GL_XBRL_CLASS`](#gl_xbrl_class) | GL_XBRL_CLASS_ID ile eşleşir |

## GL_ACCOUNT_TYPE

Muhasebe hesabı türleri

**Birincil anahtar:** `GL_ACCOUNT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GL_ACCOUNT_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## GL_ACCOUNT_ROLE

Muhasebe hesabı ile ilgili kişiler ve rolleri

**Birincil anahtar:** `GL_ACCOUNT_ID + PARTY_ID + ROLE_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GL_ACCOUNT_ID` | varchar | 20 | Muhasebe hesabı |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](#gl_account) | GL_ACCOUNT_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |

## GL_ACCOUNT_CLASS

Hesap sınıfları (varlık, borç, gelir, gider)

**Birincil anahtar:** `GL_ACCOUNT_CLASS_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GL_ACCOUNT_CLASS_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_CLASS_ID` | varchar | 20 | Üst sınıf |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `IS_ASSET_CLASS` | char | 1 | Varlık sınıfı mı? (`Y`, `N`) |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |

## GL_ACCOUNT_ORGANIZATION

Şirketin kullandığı hesaplar

**Birincil anahtar:** `GL_ACCOUNT_ID + ORGANIZATION_PARTY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GL_ACCOUNT_ID` | varchar | 20 | Muhasebe hesabı |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Şirketin kodu (muhasebesi tutulan kuruluş) |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](#gl_account) | GL_ACCOUNT_ID ile eşleşir |
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | ORGANIZATION_PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |

## GL_ACCOUNT_HISTORY

Hesapların dönem toplamları

**Birincil anahtar:** `GL_ACCOUNT_ID + ORGANIZATION_PARTY_ID + CUSTOM_TIME_PERIOD_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GL_ACCOUNT_ID` | varchar | 20 | Muhasebe hesabı |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Şirketin kodu (muhasebesi tutulan kuruluş) |
| `CUSTOM_TIME_PERIOD_ID` | varchar | 20 | Mali dönem |
| `OPENING_BALANCE` | numeric | 18,2 | Açılış bakiyesi |
| `POSTED_DEBITS` | numeric | 18,2 | Borç toplamı |
| `POSTED_CREDITS` | numeric | 18,2 | Alacak toplamı |
| `ENDING_BALANCE` | numeric | 18,2 | Kapanış bakiyesi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](#gl_account) | GL_ACCOUNT_ID ile eşleşir |
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `CUSTOM_TIME_PERIOD_ID` | [`CUSTOM_TIME_PERIOD`](23-ortak.md#custom_time_period) | CUSTOM_TIME_PERIOD_ID ile eşleşir |

## GL_ACCOUNT_GROUP

Hesap grupları

**Birincil anahtar:** `GL_ACCOUNT_GROUP_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GL_ACCOUNT_GROUP_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `GL_ACCOUNT_GROUP_TYPE_ID` | varchar | 20 | Hesap grubu türü |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `GL_ACCOUNT_GROUP_TYPE_ID` | [`GL_ACCOUNT_GROUP_TYPE`](#gl_account_group_type) | GL_ACCOUNT_GROUP_TYPE_ID ile eşleşir |

## GL_ACCOUNT_GROUP_TYPE

Hesap grubu türleri

**Birincil anahtar:** `GL_ACCOUNT_GROUP_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GL_ACCOUNT_GROUP_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## GL_ACCOUNT_GROUP_MEMBER

Gruptaki hesaplar

**Birincil anahtar:** `GL_ACCOUNT_ID + GL_ACCOUNT_GROUP_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GL_ACCOUNT_ID` | varchar | 20 | Muhasebe hesabı |
| `GL_ACCOUNT_GROUP_TYPE_ID` | varchar | 20 | Hesap grubu türü |
| `GL_ACCOUNT_GROUP_ID` | varchar | 20 | Hesap grubu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](#gl_account) | GL_ACCOUNT_ID ile eşleşir |
| `GL_ACCOUNT_GROUP_ID` | [`GL_ACCOUNT_GROUP`](#gl_account_group) | GL_ACCOUNT_GROUP_ID ile eşleşir |
| `GL_ACCOUNT_GROUP_TYPE_ID` | [`GL_ACCOUNT_GROUP_TYPE`](#gl_account_group_type) | GL_ACCOUNT_GROUP_TYPE_ID ile eşleşir |

## GL_ACCOUNT_TYPE_DEFAULT

Hesap türünün varsayılan hesabı

**Birincil anahtar:** `GL_ACCOUNT_TYPE_ID + ORGANIZATION_PARTY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GL_ACCOUNT_TYPE_ID` | varchar | 20 | Muhasebe hesabı türü |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Şirketin kodu (muhasebesi tutulan kuruluş) |
| `GL_ACCOUNT_ID` | varchar | 20 | Muhasebe hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `GL_ACCOUNT_TYPE_ID` | [`GL_ACCOUNT_TYPE`](#gl_account_type) | GL_ACCOUNT_TYPE_ID ile eşleşir |
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](#gl_account) | GL_ACCOUNT_ID ile eşleşir |

## GL_ACCOUNT_CATEGORY

Hesap kategorileri (maliyet merkezi)

**Birincil anahtar:** `GL_ACCOUNT_CATEGORY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GL_ACCOUNT_CATEGORY_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `GL_ACCOUNT_CATEGORY_TYPE_ID` | varchar | 20 | Hesap kategorisi türü |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `GL_ACCOUNT_CATEGORY_TYPE_ID` | [`GL_ACCOUNT_CATEGORY_TYPE`](#gl_account_category_type) | GL_ACCOUNT_CATEGORY_TYPE_ID ile eşleşir |

## GL_ACCOUNT_CATEGORY_TYPE

Hesap kategorisi türleri

**Birincil anahtar:** `GL_ACCOUNT_CATEGORY_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GL_ACCOUNT_CATEGORY_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## GL_ACCOUNT_CATEGORY_MEMBER

Kategorideki hesaplar ve payları

**Birincil anahtar:** `GL_ACCOUNT_ID + GL_ACCOUNT_CATEGORY_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GL_ACCOUNT_ID` | varchar | 20 | Muhasebe hesabı |
| `GL_ACCOUNT_CATEGORY_ID` | varchar | 20 | Hesap kategorisi |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `AMOUNT_PERCENTAGE` | numeric | 18,6 | Pay yüzdesi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](#gl_account) | GL_ACCOUNT_ID ile eşleşir |
| `GL_ACCOUNT_CATEGORY_ID` | [`GL_ACCOUNT_CATEGORY`](#gl_account_category) | GL_ACCOUNT_CATEGORY_ID ile eşleşir |

## GL_BUDGET_XREF

Muhasebe hesabı ile bütçe kalemi eşleştirmesi

**Birincil anahtar:** `GL_ACCOUNT_ID + BUDGET_ITEM_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GL_ACCOUNT_ID` | varchar | 20 | Muhasebe hesabı |
| `BUDGET_ITEM_TYPE_ID` | varchar | 20 | Bütçe kalemi türü |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `ALLOCATION_PERCENTAGE` | numeric | 18,6 | Dağıtım yüzdesi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](#gl_account) | GL_ACCOUNT_ID ile eşleşir |
| `BUDGET_ITEM_TYPE_ID` | [`BUDGET_ITEM_TYPE`](#budget_item_type) | BUDGET_ITEM_TYPE_ID ile eşleşir |

## GL_FISCAL_TYPE

Mali kayıt türleri (gerçekleşen, bütçe)

**Birincil anahtar:** `GL_FISCAL_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GL_FISCAL_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## GL_JOURNAL

Muhasebe defterleri

**Birincil anahtar:** `GL_JOURNAL_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GL_JOURNAL_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `GL_JOURNAL_NAME` | varchar | 100 | Defter adı |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Şirketin kodu (muhasebesi tutulan kuruluş) |
| `IS_POSTED` | char | 1 | Deftere işlendi mi? (`Y`, `N`) |
| `POSTED_DATE` | timestamptz |  | Deftere işlenme tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |

## GL_RECONCILIATION

Hesap mutabakatları

**Birincil anahtar:** `GL_RECONCILIATION_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GL_RECONCILIATION_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `GL_RECONCILIATION_NAME` | varchar | 100 | Mutabakat adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `CREATED_DATE` | timestamptz |  | Oluşturma tarihi |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Oluşturan kullanıcı |
| `LAST_MODIFIED_DATE` | timestamptz |  | Son değişiklik tarihi |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Son değiştiren kullanıcı |
| `GL_ACCOUNT_ID` | varchar | 20 | Muhasebe hesabı |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Şirketin kodu (muhasebesi tutulan kuruluş) |
| `RECONCILED_BALANCE` | numeric | 18,2 | Mutabık bakiye |
| `OPENING_BALANCE` | numeric | 18,2 | Açılış bakiyesi |
| `RECONCILED_DATE` | timestamptz |  | Mutabakat tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](#gl_account) | GL_ACCOUNT_ID ile eşleşir |
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |

## GL_RECONCILIATION_ENTRY

Mutabakattaki muhasebe satırları

**Birincil anahtar:** `GL_RECONCILIATION_ID + ACCTG_TRANS_ID + ACCTG_TRANS_ENTRY_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GL_RECONCILIATION_ID` | varchar | 20 | Mutabakat |
| `ACCTG_TRANS_ID` | varchar | 20 | Muhasebe fişi |
| `ACCTG_TRANS_ENTRY_SEQ_ID` | varchar | 20 | Fiş satır numarası |
| `RECONCILED_AMOUNT` | numeric | 18,2 | Mutabık tutar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `GL_RECONCILIATION_ID` | [`GL_RECONCILIATION`](#gl_reconciliation) | GL_RECONCILIATION_ID ile eşleşir |
| `ACCTG_TRANS_ENTRY_SEQ_ID` | [`ACCTG_TRANS_ENTRY`](#acctg_trans_entry) | ACCTG_TRANS_ID, ACCTG_TRANS_ENTRY_SEQ_ID birlikte eşleşir |
| `ACCTG_TRANS_ID` | [`ACCTG_TRANS`](#acctg_trans) | ACCTG_TRANS_ID ile eşleşir |

## GL_RESOURCE_TYPE

Hesap kaynak türleri

**Birincil anahtar:** `GL_RESOURCE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GL_RESOURCE_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## GL_XBRL_CLASS

XBRL sınıfları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `GL_XBRL_CLASS_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GL_XBRL_CLASS_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## PARTY_ACCTG_PREFERENCE

Şirketin muhasebe ayarları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PARTY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `FISCAL_YEAR_START_MONTH` | numeric | 20,0 | Mali yılın başladığı ay |
| `FISCAL_YEAR_START_DAY` | numeric | 20,0 | Mali yılın başladığı gün |
| `COGS_METHOD_ID` | varchar | 20 | Satılan malın maliyet yöntemi |
| `BASE_CURRENCY_UOM_ID` | varchar | 20 | Muhasebe para birimi |
| `INVOICE_ID_PREFIX` | varchar | 10 | Fatura numarası ön eki |
| `LAST_INVOICE_NUMBER` | numeric | 20,0 | Son fatura numarası |
| `QUOTE_ID_PREFIX` | varchar | 10 | Teklif numarası ön eki |
| `LAST_QUOTE_NUMBER` | numeric | 20,0 | Son teklif numarası |
| `ORDER_ID_PREFIX` | varchar | 10 | Sipariş numarası ön eki |
| `LAST_ORDER_NUMBER` | numeric | 20,0 | Son sipariş numarası |
| `REFUND_PAYMENT_METHOD_ID` | varchar | 20 | Geri ödeme yöntemi |
| `ERROR_GL_JOURNAL_ID` | varchar | 20 | Hatalı fişlerin defteri |
| `ENABLE_ACCOUNTING` | char | 1 | Muhasebe açık mı? (`Y`, `N`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `COGS_METHOD_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | ENUM_ID ile eşleşir |
| `BASE_CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | UOM_ID ile eşleşir |
| `REFUND_PAYMENT_METHOD_ID` | [`PAYMENT_METHOD`](15-odeme.md#payment_method) | PAYMENT_METHOD_ID ile eşleşir |
| `ERROR_GL_JOURNAL_ID` | [`GL_JOURNAL`](#gl_journal) | GL_JOURNAL_ID ile eşleşir |

## PARTY_PREF_DOC_TYPE_TPL

Şirketin belge şablonları

**Birincil anahtar:** `PARTY_PREF_DOC_TYPE_TPL_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_PREF_DOC_TYPE_TPL_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `INVOICE_TYPE_ID` | varchar | 20 | Fatura türü |
| `ORDER_TYPE_ID` | varchar | 20 | Sipariş türü |
| `QUOTE_TYPE_ID` | varchar | 20 | Teklif türü |
| `CUSTOM_SCREEN_ID` | varchar | 20 | Özel ekran |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `PARTY_ID` | [`PARTY_ACCTG_PREFERENCE`](#party_acctg_preference) | PARTY_ID ile eşleşir |
| `INVOICE_TYPE_ID` | [`INVOICE_TYPE`](14-fatura.md#invoice_type) | INVOICE_TYPE_ID ile eşleşir |
| `QUOTE_TYPE_ID` | [`QUOTE_TYPE`](11-teklif.md#quote_type) | QUOTE_TYPE_ID ile eşleşir |
| `ORDER_TYPE_ID` | [`ORDER_TYPE`](10-siparis.md#order_type) | ORDER_TYPE_ID ile eşleşir |

## PARTY_GL_ACCOUNT

Kişi ve kuruluşların muhasebe hesapları

**Birincil anahtar:** `ORGANIZATION_PARTY_ID + PARTY_ID + ROLE_TYPE_ID + GL_ACCOUNT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Şirketin kodu (muhasebesi tutulan kuruluş) |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `GL_ACCOUNT_TYPE_ID` | varchar | 20 | Muhasebe hesabı türü |
| `GL_ACCOUNT_ID` | varchar | 20 | Muhasebe hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |
| `GL_ACCOUNT_TYPE_ID` | [`GL_ACCOUNT_TYPE`](#gl_account_type) | GL_ACCOUNT_TYPE_ID ile eşleşir |
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](#gl_account) | GL_ACCOUNT_ID ile eşleşir |

## PRODUCT_AVERAGE_COST

Ürünün ortalama maliyeti

**Birincil anahtar:** `PRODUCT_AVERAGE_COST_TYPE_ID + ORGANIZATION_PARTY_ID + PRODUCT_ID + FACILITY_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_AVERAGE_COST_TYPE_ID` | varchar | 20 | Tür kodu |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Şirketin kodu (muhasebesi tutulan kuruluş) |
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `FACILITY_ID` | varchar | 20 | Tesis |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `AVERAGE_COST` | numeric | 18,6 | Ortalama maliyet |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_AVERAGE_COST_TYPE_ID` | [`PRODUCT_AVERAGE_COST_TYPE`](#product_average_cost_type) | PRODUCT_AVERAGE_COST_TYPE_ID ile eşleşir |
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | FACILITY_ID ile eşleşir |

## SETTLEMENT_TERM

Kapanış koşulları

**Birincil anahtar:** `SETTLEMENT_TERM_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SETTLEMENT_TERM_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `TERM_NAME` | varchar | 100 | Koşul adı |
| `TERM_VALUE` | numeric | 20,0 | Koşulun değeri |
| `UOM_ID` | varchar | 20 | Ölçü birimi |

## VARIANCE_REASON_GL_ACCOUNT

Sayım farkı nedeninin muhasebe hesabı

**Birincil anahtar:** `VARIANCE_REASON_ID + ORGANIZATION_PARTY_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `VARIANCE_REASON_ID` | varchar | 20 | Fark nedeni |
| `ORGANIZATION_PARTY_ID` | varchar | 20 | Şirketin kodu (muhasebesi tutulan kuruluş) |
| `GL_ACCOUNT_ID` | varchar | 20 | Muhasebe hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `VARIANCE_REASON_ID` | [`VARIANCE_REASON`](08-stok.md#variance_reason) | VARIANCE_REASON_ID ile eşleşir |
| `ORGANIZATION_PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `GL_ACCOUNT_ID` | [`GL_ACCOUNT`](#gl_account) | GL_ACCOUNT_ID ile eşleşir |

## BUDGET

Bütçeler

**Birincil anahtar:** `BUDGET_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BUDGET_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `BUDGET_TYPE_ID` | varchar | 20 | Bütçe türü |
| `CUSTOM_TIME_PERIOD_ID` | varchar | 20 | Mali dönem |
| `COMMENTS` | varchar | 255 | Yorum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BUDGET_TYPE_ID` | [`BUDGET_TYPE`](#budget_type) | BUDGET_TYPE_ID ile eşleşir |
| `CUSTOM_TIME_PERIOD_ID` | [`CUSTOM_TIME_PERIOD`](23-ortak.md#custom_time_period) | CUSTOM_TIME_PERIOD_ID ile eşleşir |

## BUDGET_TYPE_ATTR

Bütçe türünün ek özellikleri

**Birincil anahtar:** `BUDGET_TYPE_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BUDGET_TYPE_ID` | varchar | 20 | Bütçe türü |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BUDGET_TYPE_ID` | [`BUDGET_TYPE`](#budget_type) | BUDGET_TYPE_ID ile eşleşir |

## BUDGET_TYPE

Bütçe türleri

**Birincil anahtar:** `BUDGET_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BUDGET_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## BUDGET_STATUS

Bütçe durum geçmişi

**Birincil anahtar:** `BUDGET_ID + STATUS_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BUDGET_ID` | varchar | 20 | Bütçe |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `STATUS_DATE` | timestamptz |  | Durum tarihi |
| `COMMENTS` | varchar | 255 | Yorum |
| `CHANGE_BY_USER_LOGIN_ID` | varchar | 255 | Değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BUDGET_ID` | [`BUDGET`](#budget) | BUDGET_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `CHANGE_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | USER_LOGIN_ID ile eşleşir |

## BUDGET_ROLE

Bütçe ile ilgili kişiler ve rolleri

**Birincil anahtar:** `BUDGET_ID + PARTY_ID + ROLE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BUDGET_ID` | varchar | 20 | Bütçe |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BUDGET_ID` | [`BUDGET`](#budget) | BUDGET_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |

## BUDGET_ATTRIBUTE

Bütçe kaydının ek özellikleri

**Birincil anahtar:** `BUDGET_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BUDGET_ID` | varchar | 20 | Bütçe |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |
| `ATTR_DESCRIPTION` | varchar | 255 | Özellik açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BUDGET_ID` | [`BUDGET`](#budget) | BUDGET_ID ile eşleşir |

## BUDGET_ITEM

Bütçe kalemleri

**Birincil anahtar:** `BUDGET_ID + BUDGET_ITEM_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BUDGET_ID` | varchar | 20 | Bütçe |
| `BUDGET_ITEM_SEQ_ID` | varchar | 20 | Bütçe kalemi numarası |
| `BUDGET_ITEM_TYPE_ID` | varchar | 20 | Bütçe kalemi türü |
| `AMOUNT` | numeric | 18,2 | Tutar |
| `PURPOSE` | varchar | 255 | Amaç |
| `JUSTIFICATION` | varchar | 255 | Gerekçe |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BUDGET_ID` | [`BUDGET`](#budget) | BUDGET_ID ile eşleşir |
| `BUDGET_ITEM_TYPE_ID` | [`BUDGET_ITEM_TYPE`](#budget_item_type) | BUDGET_ITEM_TYPE_ID ile eşleşir |

## BUDGET_ITEM_TYPE_ATTR

Bütçe kalemi türünün ek özellikleri

**Birincil anahtar:** `BUDGET_ITEM_TYPE_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BUDGET_ITEM_TYPE_ID` | varchar | 20 | Bütçe kalemi türü |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BUDGET_ITEM_TYPE_ID` | [`BUDGET_ITEM_TYPE`](#budget_item_type) | BUDGET_ITEM_TYPE_ID ile eşleşir |

## BUDGET_ITEM_TYPE

Bütçe kalemi türleri

**Birincil anahtar:** `BUDGET_ITEM_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BUDGET_ITEM_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## BUDGET_ITEM_ATTRIBUTE

Bütçe kalemi kaydının ek özellikleri

**Birincil anahtar:** `BUDGET_ID + BUDGET_ITEM_SEQ_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BUDGET_ID` | varchar | 20 | Bütçe |
| `BUDGET_ITEM_SEQ_ID` | varchar | 20 | Bütçe kalemi numarası |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |
| `ATTR_DESCRIPTION` | varchar | 255 | Özellik açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BUDGET_ITEM_SEQ_ID` | [`BUDGET_ITEM`](#budget_item) | BUDGET_ID, BUDGET_ITEM_SEQ_ID birlikte eşleşir |

## BUDGET_REVIEW

Bütçe incelemeleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BUDGET_ID + BUDGET_REVIEW_ID + PARTY_ID + BUDGET_REVIEW_RESULT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BUDGET_ID` | varchar | 20 | Bütçe |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `BUDGET_REVIEW_RESULT_TYPE_ID` | varchar | 20 | Tür kodu |
| `REVIEW_DATE` | timestamptz |  | İnceleme tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BUDGET_ID` | [`BUDGET`](#budget) | BUDGET_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `BUDGET_REVIEW_RESULT_TYPE_ID` | [`BUDGET_REVIEW_RESULT_TYPE`](#budget_review_result_type) | BUDGET_REVIEW_RESULT_TYPE_ID ile eşleşir |

## BUDGET_REVISION

Bütçe revizyonları

**Birincil anahtar:** `BUDGET_ID + REVISION_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BUDGET_ID` | varchar | 20 | Bütçe |
| `REVISION_SEQ_ID` | varchar | 20 | Revizyon numarası |
| `DATE_REVISED` | timestamptz |  | Revizyon tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BUDGET_ID` | [`BUDGET`](#budget) | BUDGET_ID ile eşleşir |

## BUDGET_REVISION_IMPACT

Revizyonun bütçe kalemlerine etkisi

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BUDGET_ID + BUDGET_ITEM_SEQ_ID + REVISION_SEQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BUDGET_ID` | varchar | 20 | Bütçe |
| `BUDGET_ITEM_SEQ_ID` | varchar | 20 | Bütçe kalemi numarası |
| `REVISION_SEQ_ID` | varchar | 20 | Revizyon numarası |
| `REVISED_AMOUNT` | numeric | 18,2 | Değişen tutar |
| `REVISION_REASON` | varchar | 255 | Revizyon nedeni |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BUDGET_ID` | [`BUDGET`](#budget) | BUDGET_ID ile eşleşir |
| `BUDGET_ITEM_SEQ_ID` | [`BUDGET_ITEM`](#budget_item) | BUDGET_ID, BUDGET_ITEM_SEQ_ID birlikte eşleşir |
| `REVISION_SEQ_ID` | [`BUDGET_REVISION`](#budget_revision) | BUDGET_ID, REVISION_SEQ_ID birlikte eşleşir |

## BUDGET_SCENARIO

Bütçe senaryoları

**Birincil anahtar:** `BUDGET_SCENARIO_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BUDGET_SCENARIO_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## BUDGET_SCENARIO_APPLICATION

Bütçeye uygulanan senaryolar

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BUDGET_SCENARIO_APPLIC_ID + BUDGET_SCENARIO_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BUDGET_SCENARIO_ID` | varchar | 20 | Bütçe senaryosu |
| `BUDGET_ID` | varchar | 20 | Bütçe |
| `BUDGET_ITEM_SEQ_ID` | varchar | 20 | Bütçe kalemi numarası |
| `AMOUNT_CHANGE` | numeric | 18,2 | Tutar değişikliği |
| `PERCENTAGE_CHANGE` | numeric | 18,6 | Yüzde değişikliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BUDGET_SCENARIO_ID` | [`BUDGET_SCENARIO`](#budget_scenario) | BUDGET_SCENARIO_ID ile eşleşir |
| `BUDGET_ID` | [`BUDGET`](#budget) | BUDGET_ID ile eşleşir |
| `BUDGET_ITEM_SEQ_ID` | [`BUDGET_ITEM`](#budget_item) | BUDGET_ID, BUDGET_ITEM_SEQ_ID birlikte eşleşir |

## BUDGET_SCENARIO_RULE

Senaryo kuralları

**Birincil anahtar:** `BUDGET_SCENARIO_ID + BUDGET_ITEM_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BUDGET_SCENARIO_ID` | varchar | 20 | Bütçe senaryosu |
| `BUDGET_ITEM_TYPE_ID` | varchar | 20 | Bütçe kalemi türü |
| `AMOUNT_CHANGE` | numeric | 18,2 | Tutar değişikliği |
| `PERCENTAGE_CHANGE` | numeric | 18,6 | Yüzde değişikliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BUDGET_SCENARIO_ID` | [`BUDGET_SCENARIO`](#budget_scenario) | BUDGET_SCENARIO_ID ile eşleşir |
| `BUDGET_ITEM_TYPE_ID` | [`BUDGET_ITEM_TYPE`](#budget_item_type) | BUDGET_ITEM_TYPE_ID ile eşleşir |

## BUDGET_REVIEW_RESULT_TYPE

Bütçe incelemesi sonuç türleri

**Birincil anahtar:** `BUDGET_REVIEW_RESULT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BUDGET_REVIEW_RESULT_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `COMMENTS` | varchar | 255 | Yorum |

## PRODUCT_AVERAGE_COST_TYPE

Ortalama maliyet türleri

**Birincil anahtar:** `PRODUCT_AVERAGE_COST_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_AVERAGE_COST_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
