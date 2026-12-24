# Adres ve İletişim Modülü

[← Ana sayfa](../README.md) · 23 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`CONTACT_MECH`](#contact_mech) | İletişim bilgilerinin ana kaydı (adres, telefon, e-posta) | 3 |
| [`CONTACT_MECH_TYPE_ATTR`](#contact_mech_type_attr) | İletişim bilgisi türünün ek özellikleri | 3 |
| [`CONTACT_MECH_TYPE`](#contact_mech_type) | İletişim bilgisi türleri | 4 |
| [`CONTACT_MECH_ATTRIBUTE`](#contact_mech_attribute) | İletişim bilgisi kaydının ek özellikleri | 4 |
| [`CONTACT_MECH_LINK`](#contact_mech_link) | Birbirine bağlı iletişim bilgileri | 2 |
| [`CONTACT_MECH_TYPE_PURPOSE`](#contact_mech_type_purpose) | İletişim türünde kullanılabilen amaçlar | 2 |
| [`PARTY_CONTACT_MECH`](#party_contact_mech) | Kişi ve kuruluşların iletişim bilgileri | 9 |
| [`PARTY_CONTACT_MECH_PURPOSE`](#party_contact_mech_purpose) | İletişim bilgisinin kullanım amacı (fatura, sevkiyat) | 5 |
| [`POSTAL_ADDRESS`](#postal_address) | Posta adresleri | 18 |
| [`POSTAL_ADDRESS_BOUNDARY`](#postal_address_boundary) | Adresin bağlı olduğu bölgeler | 2 |
| [`TELECOM_NUMBER`](#telecom_number) | Telefon numaraları | 5 |
| [`FTP_ADDRESS`](#ftp_address) | FTP bağlantı adresleri | 5 |
| [`EMAIL_ADDRESS_VERIFICATION`](#email_address_verification) | E-posta adresi doğrulamaları | 4 |
| [`VALID_CONTACT_MECH_ROLE`](#valid_contact_mech_role) | Rol için geçerli iletişim türleri | 2 |
| [`COMMUNICATION_EVENT`](#communication_event) | Görüşme, e-posta ve mesaj kayıtları | 27 |
| [`COMMUNICATION_EVENT_TYPE`](#communication_event_type) | Görüşme türleri | 5 |
| [`COMMUNICATION_EVENT_ROLE`](#communication_event_role) | Görüşme ile ilgili kişiler ve rolleri | 5 |
| [`COMMUNICATION_EVENT_PRODUCT`](#communication_event_product) | Görüşmede geçen ürünler | 2 |
| [`COMMUNICATION_EVENT_PURPOSE`](#communication_event_purpose) | Görüşmenin amacı | 3 |
| [`COMMUNICATION_EVENT_PRP_TYP`](#communication_event_prp_typ) | Görüşme amacı türleri | 4 |
| [`COMM_EVENT_CONTENT_ASSOC`](#comm_event_content_assoc) | Görüşmeye eklenen dosya ve içerikler | 6 |
| [`COMM_CONTENT_ASSOC_TYPE`](#comm_content_assoc_type) | Görüşme eki ilişki türleri | 2 |
| [`CONTACT_MECH_PURPOSE_TYPE`](#contact_mech_purpose_type) | İletişim bilgisi kullanım amaçları | 4 |

## CONTACT_MECH

İletişim bilgilerinin ana kaydı (adres, telefon, e-posta)

**Birincil anahtar:** `CONTACT_MECH_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTACT_MECH_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `CONTACT_MECH_TYPE_ID` | varchar | 20 | İletişim bilgisi türü |
| `INFO_STRING` | varchar | 255 | Bilgi metni (adres, telefon veya e-posta) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONTACT_MECH_TYPE_ID` | [`CONTACT_MECH_TYPE`](#contact_mech_type) | CONTACT_MECH_TYPE_ID ile eşleşir |

## CONTACT_MECH_TYPE_ATTR

İletişim bilgisi türünün ek özellikleri

**Birincil anahtar:** `CONTACT_MECH_TYPE_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTACT_MECH_TYPE_ID` | varchar | 20 | İletişim bilgisi türü |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONTACT_MECH_TYPE_ID` | [`CONTACT_MECH_TYPE`](#contact_mech_type) | CONTACT_MECH_TYPE_ID ile eşleşir |

## CONTACT_MECH_TYPE

İletişim bilgisi türleri

**Birincil anahtar:** `CONTACT_MECH_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTACT_MECH_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## CONTACT_MECH_ATTRIBUTE

İletişim bilgisi kaydının ek özellikleri

**Birincil anahtar:** `CONTACT_MECH_ID + ATTR_NAME`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTACT_MECH_ID` | varchar | 20 | İletişim bilgisi |
| `ATTR_NAME` | varchar | 60 | Özellik adı |
| `ATTR_VALUE` | varchar | 255 | Özellik değeri |
| `ATTR_DESCRIPTION` | varchar | 255 | Özellik açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](#contact_mech) | CONTACT_MECH_ID ile eşleşir |

## CONTACT_MECH_LINK

Birbirine bağlı iletişim bilgileri

**Birincil anahtar:** `CONTACT_MECH_ID_FROM + CONTACT_MECH_ID_TO`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTACT_MECH_ID_FROM` | varchar | 20 | Gönderenin iletişim bilgisi |
| `CONTACT_MECH_ID_TO` | varchar | 20 | Alıcının iletişim bilgisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONTACT_MECH_ID_FROM` | [`CONTACT_MECH`](#contact_mech) | CONTACT_MECH_ID ile eşleşir |
| `CONTACT_MECH_ID_TO` | [`CONTACT_MECH`](#contact_mech) | CONTACT_MECH_ID ile eşleşir |

## CONTACT_MECH_TYPE_PURPOSE

İletişim türünde kullanılabilen amaçlar

**Birincil anahtar:** `CONTACT_MECH_TYPE_ID + CONTACT_MECH_PURPOSE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTACT_MECH_TYPE_ID` | varchar | 20 | İletişim bilgisi türü |
| `CONTACT_MECH_PURPOSE_TYPE_ID` | varchar | 20 | İletişim amacı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONTACT_MECH_TYPE_ID` | [`CONTACT_MECH_TYPE`](#contact_mech_type) | CONTACT_MECH_TYPE_ID ile eşleşir |
| `CONTACT_MECH_PURPOSE_TYPE_ID` | [`CONTACT_MECH_PURPOSE_TYPE`](#contact_mech_purpose_type) | CONTACT_MECH_PURPOSE_TYPE_ID ile eşleşir |

## PARTY_CONTACT_MECH

Kişi ve kuruluşların iletişim bilgileri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PARTY_ID + CONTACT_MECH_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `CONTACT_MECH_ID` | varchar | 20 | İletişim bilgisi |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `ALLOW_SOLICITATION` | char | 1 | Ticari ileti izni var mı? (`Y`, `N`) |
| `EXTENSION` | varchar | 255 | Uzantı veya dahili numara |
| `VERIFIED` | char | 1 | Doğrulandı mı? (`Y`, `N`) |
| `COMMENTS` | varchar | 255 | Yorum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `PARTY_ID` | [`PERSON`](01-kisi.md#person) | PARTY_ID ile eşleşir |
| `PARTY_ID` | [`PARTY_GROUP`](01-kisi.md#party_group) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](#contact_mech) | CONTACT_MECH_ID ile eşleşir |
| `CONTACT_MECH_ID` | [`TELECOM_NUMBER`](#telecom_number) | CONTACT_MECH_ID ile eşleşir |
| `CONTACT_MECH_ID` | [`POSTAL_ADDRESS`](#postal_address) | CONTACT_MECH_ID ile eşleşir |

## PARTY_CONTACT_MECH_PURPOSE

İletişim bilgisinin kullanım amacı (fatura, sevkiyat)

**Birincil anahtar:** `PARTY_ID + CONTACT_MECH_ID + CONTACT_MECH_PURPOSE_TYPE_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `CONTACT_MECH_ID` | varchar | 20 | İletişim bilgisi |
| `CONTACT_MECH_PURPOSE_TYPE_ID` | varchar | 20 | İletişim amacı |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONTACT_MECH_PURPOSE_TYPE_ID` | [`CONTACT_MECH_PURPOSE_TYPE`](#contact_mech_purpose_type) | CONTACT_MECH_PURPOSE_TYPE_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `PARTY_ID` | [`PERSON`](01-kisi.md#person) | PARTY_ID ile eşleşir |
| `PARTY_ID` | [`PARTY_GROUP`](01-kisi.md#party_group) | PARTY_ID ile eşleşir |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](#contact_mech) | CONTACT_MECH_ID ile eşleşir |
| `CONTACT_MECH_ID` | [`POSTAL_ADDRESS`](#postal_address) | CONTACT_MECH_ID ile eşleşir |
| `CONTACT_MECH_ID` | [`TELECOM_NUMBER`](#telecom_number) | CONTACT_MECH_ID ile eşleşir |

## POSTAL_ADDRESS

Posta adresleri

**Birincil anahtar:** `CONTACT_MECH_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTACT_MECH_ID` | varchar | 20 | İletişim bilgisi |
| `TO_NAME` | varchar | 100 | Alıcı adı |
| `ATTN_NAME` | varchar | 100 | İlgili kişi |
| `ADDRESS1` | varchar | 255 | Adres (birinci satır) |
| `ADDRESS2` | varchar | 255 | Adres (ikinci satır) |
| `HOUSE_NUMBER` | numeric | 20,0 | Bina numarası |
| `HOUSE_NUMBER_EXT` | varchar | 60 | Bina numarası eki |
| `DIRECTIONS` | varchar | 255 | Yol tarifi |
| `CITY` | varchar | 100 | Şehir |
| `CITY_GEO_ID` | varchar | 20 | Şehrin bölge kodu |
| `POSTAL_CODE` | varchar | 60 | Posta kodu |
| `POSTAL_CODE_EXT` | varchar | 60 | Posta kodu eki |
| `COUNTRY_GEO_ID` | varchar | 20 | Ülke |
| `STATE_PROVINCE_GEO_ID` | varchar | 20 | İl veya eyalet |
| `COUNTY_GEO_ID` | varchar | 20 | İlçe |
| `MUNICIPALITY_GEO_ID` | varchar | 20 | Belediye |
| `POSTAL_CODE_GEO_ID` | varchar | 20 | Posta kodunun bölgesi |
| `GEO_POINT_ID` | varchar | 20 | Konum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](#contact_mech) | CONTACT_MECH_ID ile eşleşir |
| `COUNTRY_GEO_ID` | [`GEO`](23-ortak.md#geo) | GEO_ID ile eşleşir |
| `STATE_PROVINCE_GEO_ID` | [`GEO`](23-ortak.md#geo) | GEO_ID ile eşleşir |
| `COUNTY_GEO_ID` | [`GEO`](23-ortak.md#geo) | GEO_ID ile eşleşir |
| `MUNICIPALITY_GEO_ID` | [`GEO`](23-ortak.md#geo) | GEO_ID ile eşleşir |
| `CITY_GEO_ID` | [`GEO`](23-ortak.md#geo) | GEO_ID ile eşleşir |
| `POSTAL_CODE_GEO_ID` | [`GEO`](23-ortak.md#geo) | GEO_ID ile eşleşir |
| `GEO_POINT_ID` | [`GEO_POINT`](23-ortak.md#geo_point) | GEO_POINT_ID ile eşleşir |

## POSTAL_ADDRESS_BOUNDARY

Adresin bağlı olduğu bölgeler

**Birincil anahtar:** `CONTACT_MECH_ID + GEO_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTACT_MECH_ID` | varchar | 20 | İletişim bilgisi |
| `GEO_ID` | varchar | 20 | Bölge |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONTACT_MECH_ID` | [`POSTAL_ADDRESS`](#postal_address) | CONTACT_MECH_ID ile eşleşir |
| `GEO_ID` | [`GEO`](23-ortak.md#geo) | GEO_ID ile eşleşir |

## TELECOM_NUMBER

Telefon numaraları

**Birincil anahtar:** `CONTACT_MECH_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTACT_MECH_ID` | varchar | 20 | İletişim bilgisi |
| `COUNTRY_CODE` | varchar | 10 | Ülke kodu |
| `AREA_CODE` | varchar | 10 | Alan kodu |
| `CONTACT_NUMBER` | varchar | 60 | Telefon numarası |
| `ASK_FOR_NAME` | varchar | 100 | Aranacak kişi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](#contact_mech) | CONTACT_MECH_ID ile eşleşir |

## FTP_ADDRESS

FTP bağlantı adresleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `CONTACT_MECH_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTACT_MECH_ID` | varchar | 20 | İletişim bilgisi |
| `HOSTNAME` | varchar | 255 | Sunucu adresi |
| `PORT` | numeric | 20,0 | Bağlantı noktası |
| `USERNAME` | varchar | 255 | Kullanıcı adı |
| `FILE_PATH` | varchar | 255 | Dosya yolu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](#contact_mech) | CONTACT_MECH_ID ile eşleşir |

## EMAIL_ADDRESS_VERIFICATION

E-posta adresi doğrulamaları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PARTY_ID + CONTACT_MECH_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `CONTACT_MECH_ID` | varchar | 20 | İletişim bilgisi |
| `EMAIL_ADDRESS` | varchar | 255 | E-posta adresi |
| `EXPIRE_DATE` | timestamptz |  | Son kullanma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](#contact_mech) | CONTACT_MECH_ID ile eşleşir |

## VALID_CONTACT_MECH_ROLE

Rol için geçerli iletişim türleri

**Birincil anahtar:** `ROLE_TYPE_ID + CONTACT_MECH_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `CONTACT_MECH_TYPE_ID` | varchar | 20 | İletişim bilgisi türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |
| `CONTACT_MECH_TYPE_ID` | [`CONTACT_MECH_TYPE`](#contact_mech_type) | CONTACT_MECH_TYPE_ID ile eşleşir |

## COMMUNICATION_EVENT

Görüşme, e-posta ve mesaj kayıtları

**Birincil anahtar:** `COMMUNICATION_EVENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `COMMUNICATION_EVENT_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `COMMUNICATION_EVENT_TYPE_ID` | varchar | 20 | Görüşme türü |
| `ORIG_COMM_EVENT_ID` | varchar | 20 | İlk görüşme |
| `PARENT_COMM_EVENT_ID` | varchar | 20 | Yanıtlanan görüşme |
| `STATUS_ID` | varchar | 20 | Durum kodu |
| `CONTACT_MECH_TYPE_ID` | varchar | 20 | İletişim bilgisi türü |
| `CONTACT_MECH_ID_FROM` | varchar | 20 | Gönderenin iletişim bilgisi |
| `CONTACT_MECH_ID_TO` | varchar | 20 | Alıcının iletişim bilgisi |
| `ROLE_TYPE_ID_FROM` | varchar | 20 | İlk tarafın rolü |
| `ROLE_TYPE_ID_TO` | varchar | 20 | İkinci tarafın rolü |
| `PARTY_ID_FROM` | varchar | 20 | İlişkinin ilk tarafı |
| `PARTY_ID_TO` | varchar | 20 | İlişkinin ikinci tarafı |
| `ENTRY_DATE` | timestamptz |  | Kayıt tarihi |
| `DATETIME_STARTED` | timestamptz |  | Başlama zamanı |
| `DATETIME_ENDED` | timestamptz |  | Bitiş zamanı |
| `SUBJECT` | varchar | 255 | Konu |
| `CONTENT_MIME_TYPE_ID` | varchar | 255 | İçeriğin dosya türü |
| `CONTENT` | text |  | İçerik metni |
| `NOTE` | varchar | 255 | Not |
| `REASON_ENUM_ID` | varchar | 20 | Neden |
| `CONTACT_LIST_ID` | varchar | 20 | İletişim listesi |
| `HEADER_STRING` | text |  | E-posta başlıkları |
| `FROM_STRING` | text |  | Gönderen |
| `TO_STRING` | text |  | Alıcı |
| `CC_STRING` | text |  | Bilgi (CC) |
| `BCC_STRING` | text |  | Gizli (BCC) |
| `MESSAGE_ID` | varchar | 255 | E-posta ileti kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `COMMUNICATION_EVENT_TYPE_ID` | [`COMMUNICATION_EVENT_TYPE`](#communication_event_type) | COMMUNICATION_EVENT_TYPE_ID ile eşleşir |
| `PARTY_ID_TO` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID_TO` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |
| `ROLE_TYPE_ID_TO` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID_TO, ROLE_TYPE_ID_TO birlikte eşleşir |
| `PARTY_ID_FROM` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID_FROM` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |
| `ROLE_TYPE_ID_FROM` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID_FROM, ROLE_TYPE_ID_FROM birlikte eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |
| `CONTACT_MECH_TYPE_ID` | [`CONTACT_MECH_TYPE`](#contact_mech_type) | CONTACT_MECH_TYPE_ID ile eşleşir |
| `CONTACT_MECH_ID_FROM` | [`CONTACT_MECH`](#contact_mech) | CONTACT_MECH_ID ile eşleşir |
| `CONTACT_MECH_ID_TO` | [`CONTACT_MECH`](#contact_mech) | CONTACT_MECH_ID ile eşleşir |
| `CONTACT_LIST_ID` | [`CONTACT_LIST`](21-pazarlama.md#contact_list) | CONTACT_LIST_ID ile eşleşir |
| `CONTENT_MIME_TYPE_ID` | [`MIME_TYPE`](22-icerik.md#mime_type) | MIME_TYPE_ID ile eşleşir |
| `REASON_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | ENUM_ID ile eşleşir |

## COMMUNICATION_EVENT_TYPE

Görüşme türleri

**Birincil anahtar:** `COMMUNICATION_EVENT_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `COMMUNICATION_EVENT_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `CONTACT_MECH_TYPE_ID` | varchar | 20 | İletişim bilgisi türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONTACT_MECH_TYPE_ID` | [`CONTACT_MECH_TYPE`](#contact_mech_type) | CONTACT_MECH_TYPE_ID ile eşleşir |

## COMMUNICATION_EVENT_ROLE

Görüşme ile ilgili kişiler ve rolleri

**Birincil anahtar:** `COMMUNICATION_EVENT_ID + PARTY_ID + ROLE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `COMMUNICATION_EVENT_ID` | varchar | 20 | Görüşme |
| `PARTY_ID` | varchar | 20 | Kişi veya kuruluş |
| `ROLE_TYPE_ID` | varchar | 20 | Rol türü |
| `CONTACT_MECH_ID` | varchar | 20 | İletişim bilgisi |
| `STATUS_ID` | varchar | 20 | Durum kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `COMMUNICATION_EVENT_ID` | [`COMMUNICATION_EVENT`](#communication_event) | COMMUNICATION_EVENT_ID ile eşleşir |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | PARTY_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | ROLE_TYPE_ID ile eşleşir |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID birlikte eşleşir |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](#contact_mech) | CONTACT_MECH_ID ile eşleşir |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | STATUS_ID ile eşleşir |

## COMMUNICATION_EVENT_PRODUCT

Görüşmede geçen ürünler

**Birincil anahtar:** `PRODUCT_ID + COMMUNICATION_EVENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Ürün |
| `COMMUNICATION_EVENT_ID` | varchar | 20 | Görüşme |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | PRODUCT_ID ile eşleşir |
| `COMMUNICATION_EVENT_ID` | [`COMMUNICATION_EVENT`](#communication_event) | COMMUNICATION_EVENT_ID ile eşleşir |

## COMMUNICATION_EVENT_PURPOSE

Görüşmenin amacı

**Birincil anahtar:** `COMMUNICATION_EVENT_PRP_TYP_ID + COMMUNICATION_EVENT_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `COMMUNICATION_EVENT_PRP_TYP_ID` | varchar | 20 | Görüşme amacı |
| `COMMUNICATION_EVENT_ID` | varchar | 20 | Görüşme |
| `DESCRIPTION` | varchar | 255 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `COMMUNICATION_EVENT_ID` | [`COMMUNICATION_EVENT`](#communication_event) | COMMUNICATION_EVENT_ID ile eşleşir |
| `COMMUNICATION_EVENT_PRP_TYP_ID` | [`COMMUNICATION_EVENT_PRP_TYP`](#communication_event_prp_typ) | COMMUNICATION_EVENT_PRP_TYP_ID ile eşleşir |

## COMMUNICATION_EVENT_PRP_TYP

Görüşme amacı türleri

**Birincil anahtar:** `COMMUNICATION_EVENT_PRP_TYP_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `COMMUNICATION_EVENT_PRP_TYP_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## COMM_EVENT_CONTENT_ASSOC

Görüşmeye eklenen dosya ve içerikler

**Birincil anahtar:** `CONTENT_ID + COMMUNICATION_EVENT_ID + FROM_DATE`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTENT_ID` | varchar | 20 | İçerik |
| `COMMUNICATION_EVENT_ID` | varchar | 20 | Görüşme |
| `FROM_DATE` | timestamptz |  | Başlangıç tarihi |
| `COMM_CONTENT_ASSOC_TYPE_ID` | varchar | 20 | Tür kodu |
| `THRU_DATE` | timestamptz |  | Bitiş tarihi |
| `SEQUENCE_NUM` | numeric | 20,0 | Sıra numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CONTENT_ID` | [`CONTENT`](22-icerik.md#content) | CONTENT_ID ile eşleşir |
| `COMMUNICATION_EVENT_ID` | [`COMMUNICATION_EVENT`](#communication_event) | COMMUNICATION_EVENT_ID ile eşleşir |
| `COMM_CONTENT_ASSOC_TYPE_ID` | [`COMM_CONTENT_ASSOC_TYPE`](#comm_content_assoc_type) | COMM_CONTENT_ASSOC_TYPE_ID ile eşleşir |

## COMM_CONTENT_ASSOC_TYPE

Görüşme eki ilişki türleri

**Birincil anahtar:** `COMM_CONTENT_ASSOC_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `COMM_CONTENT_ASSOC_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `DESCRIPTION` | varchar | 255 | Açıklama |

## CONTACT_MECH_PURPOSE_TYPE

İletişim bilgisi kullanım amaçları

**Birincil anahtar:** `CONTACT_MECH_PURPOSE_TYPE_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CONTACT_MECH_PURPOSE_TYPE_ID` | varchar | 20 | Kaydın kodu (birincil anahtar) |
| `PARENT_TYPE_ID` | varchar | 20 | Üst tür |
| `HAS_TABLE` | char | 1 | Ayrı tablosu var mı? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Açıklama |
