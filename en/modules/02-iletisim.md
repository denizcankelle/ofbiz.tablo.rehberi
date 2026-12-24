# Addresses and Communication

[← Home](../README.md) · [Türkçe](../../moduller/02-iletisim.md) · 23 tables

| Table | Description |
|---|---|
| [`CONTACT_MECH`](#contact_mech) | Main record of contact details (address, phone, e-mail) |
| [`CONTACT_MECH_TYPE_ATTR`](#contact_mech_type_attr) | Attributes of contact detail types |
| [`CONTACT_MECH_TYPE`](#contact_mech_type) | Contact detail types |
| [`CONTACT_MECH_ATTRIBUTE`](#contact_mech_attribute) | Attributes of contact detail records |
| [`CONTACT_MECH_LINK`](#contact_mech_link) | Linked contact details |
| [`CONTACT_MECH_TYPE_PURPOSE`](#contact_mech_type_purpose) | Purposes allowed for each contact type |
| [`PARTY_CONTACT_MECH`](#party_contact_mech) | Contact details of parties |
| [`PARTY_CONTACT_MECH_PURPOSE`](#party_contact_mech_purpose) | Purpose of a contact detail (billing, shipping) |
| [`POSTAL_ADDRESS`](#postal_address) | Postal addresses |
| [`POSTAL_ADDRESS_BOUNDARY`](#postal_address_boundary) | Regions an address belongs to |
| [`TELECOM_NUMBER`](#telecom_number) | Telephone numbers |
| [`FTP_ADDRESS`](#ftp_address) | FTP connection addresses |
| [`EMAIL_ADDRESS_VERIFICATION`](#email_address_verification) | E-mail address verifications |
| [`VALID_CONTACT_MECH_ROLE`](#valid_contact_mech_role) | Contact types valid for a role |
| [`COMMUNICATION_EVENT`](#communication_event) | Records of calls, e-mails and messages |
| [`COMMUNICATION_EVENT_TYPE`](#communication_event_type) | Communication event types |
| [`COMMUNICATION_EVENT_ROLE`](#communication_event_role) | Parties of communication event records and their roles |
| [`COMMUNICATION_EVENT_PRODUCT`](#communication_event_product) | Products discussed in a communication |
| [`COMMUNICATION_EVENT_PURPOSE`](#communication_event_purpose) | Purpose of a communication |
| [`COMMUNICATION_EVENT_PRP_TYP`](#communication_event_prp_typ) | Communication purpose types |
| [`COMM_EVENT_CONTENT_ASSOC`](#comm_event_content_assoc) | Files and content attached to a communication |
| [`COMM_CONTENT_ASSOC_TYPE`](#comm_content_assoc_type) | Communication content association types |
| [`CONTACT_MECH_PURPOSE_TYPE`](#contact_mech_purpose_type) | Contact purposes |

## CONTACT_MECH

Main record of contact details (address, phone, e-mail)

**Primary key:** `CONTACT_MECH_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTACT_MECH_ID` | varchar | 20 | Record ID (primary key) |
| `CONTACT_MECH_TYPE_ID` | varchar | 20 | Contact detail type |
| `INFO_STRING` | varchar | 255 | Contact text (address, phone or e-mail) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONTACT_MECH_TYPE_ID` | [`CONTACT_MECH_TYPE`](#contact_mech_type) | matches CONTACT_MECH_TYPE_ID |

## CONTACT_MECH_TYPE_ATTR

Attributes of contact detail types

**Primary key:** `CONTACT_MECH_TYPE_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTACT_MECH_TYPE_ID` | varchar | 20 | Contact detail type |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONTACT_MECH_TYPE_ID` | [`CONTACT_MECH_TYPE`](#contact_mech_type) | matches CONTACT_MECH_TYPE_ID |

## CONTACT_MECH_TYPE

Contact detail types

**Primary key:** `CONTACT_MECH_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTACT_MECH_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## CONTACT_MECH_ATTRIBUTE

Attributes of contact detail records

**Primary key:** `CONTACT_MECH_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTACT_MECH_ID` | varchar | 20 | Contact detail |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |
| `ATTR_DESCRIPTION` | varchar | 255 | Attribute description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](#contact_mech) | matches CONTACT_MECH_ID |

## CONTACT_MECH_LINK

Linked contact details

**Primary key:** `CONTACT_MECH_ID_FROM + CONTACT_MECH_ID_TO`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTACT_MECH_ID_FROM` | varchar | 20 | Contact detail of the sender |
| `CONTACT_MECH_ID_TO` | varchar | 20 | Contact detail of the recipient |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONTACT_MECH_ID_FROM` | [`CONTACT_MECH`](#contact_mech) | matches CONTACT_MECH_ID |
| `CONTACT_MECH_ID_TO` | [`CONTACT_MECH`](#contact_mech) | matches CONTACT_MECH_ID |

## CONTACT_MECH_TYPE_PURPOSE

Purposes allowed for each contact type

**Primary key:** `CONTACT_MECH_TYPE_ID + CONTACT_MECH_PURPOSE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTACT_MECH_TYPE_ID` | varchar | 20 | Contact detail type |
| `CONTACT_MECH_PURPOSE_TYPE_ID` | varchar | 20 | Contact detail purpose type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONTACT_MECH_TYPE_ID` | [`CONTACT_MECH_TYPE`](#contact_mech_type) | matches CONTACT_MECH_TYPE_ID |
| `CONTACT_MECH_PURPOSE_TYPE_ID` | [`CONTACT_MECH_PURPOSE_TYPE`](#contact_mech_purpose_type) | matches CONTACT_MECH_PURPOSE_TYPE_ID |

## PARTY_CONTACT_MECH

Contact details of parties

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PARTY_ID + CONTACT_MECH_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Party |
| `CONTACT_MECH_ID` | varchar | 20 | Contact detail |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `ALLOW_SOLICITATION` | char | 1 | Solicitation allowed? (`Y`, `N`) |
| `EXTENSION` | varchar | 255 | Extension |
| `VERIFIED` | char | 1 | Verified? (`Y`, `N`) |
| `COMMENTS` | varchar | 255 | Comments |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `PARTY_ID` | [`PERSON`](01-kisi.md#person) | matches PARTY_ID |
| `PARTY_ID` | [`PARTY_GROUP`](01-kisi.md#party_group) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](#contact_mech) | matches CONTACT_MECH_ID |
| `CONTACT_MECH_ID` | [`TELECOM_NUMBER`](#telecom_number) | matches CONTACT_MECH_ID |
| `CONTACT_MECH_ID` | [`POSTAL_ADDRESS`](#postal_address) | matches CONTACT_MECH_ID |

## PARTY_CONTACT_MECH_PURPOSE

Purpose of a contact detail (billing, shipping)

**Primary key:** `PARTY_ID + CONTACT_MECH_ID + CONTACT_MECH_PURPOSE_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Party |
| `CONTACT_MECH_ID` | varchar | 20 | Contact detail |
| `CONTACT_MECH_PURPOSE_TYPE_ID` | varchar | 20 | Contact detail purpose type |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONTACT_MECH_PURPOSE_TYPE_ID` | [`CONTACT_MECH_PURPOSE_TYPE`](#contact_mech_purpose_type) | matches CONTACT_MECH_PURPOSE_TYPE_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `PARTY_ID` | [`PERSON`](01-kisi.md#person) | matches PARTY_ID |
| `PARTY_ID` | [`PARTY_GROUP`](01-kisi.md#party_group) | matches PARTY_ID |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](#contact_mech) | matches CONTACT_MECH_ID |
| `CONTACT_MECH_ID` | [`POSTAL_ADDRESS`](#postal_address) | matches CONTACT_MECH_ID |
| `CONTACT_MECH_ID` | [`TELECOM_NUMBER`](#telecom_number) | matches CONTACT_MECH_ID |

## POSTAL_ADDRESS

Postal addresses

**Primary key:** `CONTACT_MECH_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTACT_MECH_ID` | varchar | 20 | Contact detail |
| `TO_NAME` | varchar | 100 | Recipient name |
| `ATTN_NAME` | varchar | 100 | Attention name |
| `ADDRESS1` | varchar | 255 | Address line 1 |
| `ADDRESS2` | varchar | 255 | Address line 2 |
| `HOUSE_NUMBER` | numeric | 20,0 | House number |
| `HOUSE_NUMBER_EXT` | varchar | 60 | House number extension |
| `DIRECTIONS` | varchar | 255 | Directions |
| `CITY` | varchar | 100 | City |
| `CITY_GEO_ID` | varchar | 20 | City region |
| `POSTAL_CODE` | varchar | 60 | Postal code |
| `POSTAL_CODE_EXT` | varchar | 60 | Postal code extension |
| `COUNTRY_GEO_ID` | varchar | 20 | Country |
| `STATE_PROVINCE_GEO_ID` | varchar | 20 | State or province |
| `COUNTY_GEO_ID` | varchar | 20 | County |
| `MUNICIPALITY_GEO_ID` | varchar | 20 | Municipality |
| `POSTAL_CODE_GEO_ID` | varchar | 20 | Postal code region |
| `GEO_POINT_ID` | varchar | 20 | Geographic point |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](#contact_mech) | matches CONTACT_MECH_ID |
| `COUNTRY_GEO_ID` | [`GEO`](23-ortak.md#geo) | matches GEO_ID |
| `STATE_PROVINCE_GEO_ID` | [`GEO`](23-ortak.md#geo) | matches GEO_ID |
| `COUNTY_GEO_ID` | [`GEO`](23-ortak.md#geo) | matches GEO_ID |
| `MUNICIPALITY_GEO_ID` | [`GEO`](23-ortak.md#geo) | matches GEO_ID |
| `CITY_GEO_ID` | [`GEO`](23-ortak.md#geo) | matches GEO_ID |
| `POSTAL_CODE_GEO_ID` | [`GEO`](23-ortak.md#geo) | matches GEO_ID |
| `GEO_POINT_ID` | [`GEO_POINT`](23-ortak.md#geo_point) | matches GEO_POINT_ID |

## POSTAL_ADDRESS_BOUNDARY

Regions an address belongs to

**Primary key:** `CONTACT_MECH_ID + GEO_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTACT_MECH_ID` | varchar | 20 | Contact detail |
| `GEO_ID` | varchar | 20 | Region |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONTACT_MECH_ID` | [`POSTAL_ADDRESS`](#postal_address) | matches CONTACT_MECH_ID |
| `GEO_ID` | [`GEO`](23-ortak.md#geo) | matches GEO_ID |

## TELECOM_NUMBER

Telephone numbers

**Primary key:** `CONTACT_MECH_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTACT_MECH_ID` | varchar | 20 | Contact detail |
| `COUNTRY_CODE` | varchar | 10 | Country code |
| `AREA_CODE` | varchar | 10 | Area code |
| `CONTACT_NUMBER` | varchar | 60 | Phone number |
| `ASK_FOR_NAME` | varchar | 100 | Name to ask for |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](#contact_mech) | matches CONTACT_MECH_ID |

## FTP_ADDRESS

FTP connection addresses

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `CONTACT_MECH_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTACT_MECH_ID` | varchar | 20 | Contact detail |
| `HOSTNAME` | varchar | 255 | Host name |
| `PORT` | numeric | 20,0 | Port |
| `USERNAME` | varchar | 255 | User name |
| `FILE_PATH` | varchar | 255 | File path |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](#contact_mech) | matches CONTACT_MECH_ID |

## EMAIL_ADDRESS_VERIFICATION

E-mail address verifications

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PARTY_ID + CONTACT_MECH_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Party |
| `CONTACT_MECH_ID` | varchar | 20 | Contact detail |
| `EMAIL_ADDRESS` | varchar | 255 | E-mail address |
| `EXPIRE_DATE` | timestamptz |  | Expiry date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](#contact_mech) | matches CONTACT_MECH_ID |

## VALID_CONTACT_MECH_ROLE

Contact types valid for a role

**Primary key:** `ROLE_TYPE_ID + CONTACT_MECH_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `CONTACT_MECH_TYPE_ID` | varchar | 20 | Contact detail type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `CONTACT_MECH_TYPE_ID` | [`CONTACT_MECH_TYPE`](#contact_mech_type) | matches CONTACT_MECH_TYPE_ID |

## COMMUNICATION_EVENT

Records of calls, e-mails and messages

**Primary key:** `COMMUNICATION_EVENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `COMMUNICATION_EVENT_ID` | varchar | 20 | Record ID (primary key) |
| `COMMUNICATION_EVENT_TYPE_ID` | varchar | 20 | Communication event type |
| `ORIG_COMM_EVENT_ID` | varchar | 20 | Original communication |
| `PARENT_COMM_EVENT_ID` | varchar | 20 | Parent communication |
| `STATUS_ID` | varchar | 20 | Status code |
| `CONTACT_MECH_TYPE_ID` | varchar | 20 | Contact detail type |
| `CONTACT_MECH_ID_FROM` | varchar | 20 | Contact detail of the sender |
| `CONTACT_MECH_ID_TO` | varchar | 20 | Contact detail of the recipient |
| `ROLE_TYPE_ID_FROM` | varchar | 20 | Role of the first party |
| `ROLE_TYPE_ID_TO` | varchar | 20 | Role of the second party |
| `PARTY_ID_FROM` | varchar | 20 | First party of the relationship |
| `PARTY_ID_TO` | varchar | 20 | Second party of the relationship |
| `ENTRY_DATE` | timestamptz |  | Entry date |
| `DATETIME_STARTED` | timestamptz |  | Start date and time |
| `DATETIME_ENDED` | timestamptz |  | End date and time |
| `SUBJECT` | varchar | 255 | Subject |
| `CONTENT_MIME_TYPE_ID` | varchar | 255 | MIME type of the content |
| `CONTENT` | text |  | Content text |
| `NOTE` | varchar | 255 | Note data |
| `REASON_ENUM_ID` | varchar | 20 | Reason |
| `CONTACT_LIST_ID` | varchar | 20 | Contact list |
| `HEADER_STRING` | text |  | E-mail headers |
| `FROM_STRING` | text |  | From |
| `TO_STRING` | text |  | To |
| `CC_STRING` | text |  | CC |
| `BCC_STRING` | text |  | BCC |
| `MESSAGE_ID` | varchar | 255 | Message ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `COMMUNICATION_EVENT_TYPE_ID` | [`COMMUNICATION_EVENT_TYPE`](#communication_event_type) | matches COMMUNICATION_EVENT_TYPE_ID |
| `PARTY_ID_TO` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID_TO` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `ROLE_TYPE_ID_TO` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID_TO, ROLE_TYPE_ID_TO match together |
| `PARTY_ID_FROM` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID_FROM` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `ROLE_TYPE_ID_FROM` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID_FROM, ROLE_TYPE_ID_FROM match together |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `CONTACT_MECH_TYPE_ID` | [`CONTACT_MECH_TYPE`](#contact_mech_type) | matches CONTACT_MECH_TYPE_ID |
| `CONTACT_MECH_ID_FROM` | [`CONTACT_MECH`](#contact_mech) | matches CONTACT_MECH_ID |
| `CONTACT_MECH_ID_TO` | [`CONTACT_MECH`](#contact_mech) | matches CONTACT_MECH_ID |
| `CONTACT_LIST_ID` | [`CONTACT_LIST`](21-pazarlama.md#contact_list) | matches CONTACT_LIST_ID |
| `CONTENT_MIME_TYPE_ID` | [`MIME_TYPE`](22-icerik.md#mime_type) | matches MIME_TYPE_ID |
| `REASON_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | matches ENUM_ID |

## COMMUNICATION_EVENT_TYPE

Communication event types

**Primary key:** `COMMUNICATION_EVENT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `COMMUNICATION_EVENT_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |
| `CONTACT_MECH_TYPE_ID` | varchar | 20 | Contact detail type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONTACT_MECH_TYPE_ID` | [`CONTACT_MECH_TYPE`](#contact_mech_type) | matches CONTACT_MECH_TYPE_ID |

## COMMUNICATION_EVENT_ROLE

Parties of communication event records and their roles

**Primary key:** `COMMUNICATION_EVENT_ID + PARTY_ID + ROLE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `COMMUNICATION_EVENT_ID` | varchar | 20 | Communication event |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `CONTACT_MECH_ID` | varchar | 20 | Contact detail |
| `STATUS_ID` | varchar | 20 | Status code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `COMMUNICATION_EVENT_ID` | [`COMMUNICATION_EVENT`](#communication_event) | matches COMMUNICATION_EVENT_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |
| `CONTACT_MECH_ID` | [`CONTACT_MECH`](#contact_mech) | matches CONTACT_MECH_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |

## COMMUNICATION_EVENT_PRODUCT

Products discussed in a communication

**Primary key:** `PRODUCT_ID + COMMUNICATION_EVENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Product |
| `COMMUNICATION_EVENT_ID` | varchar | 20 | Communication event |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `COMMUNICATION_EVENT_ID` | [`COMMUNICATION_EVENT`](#communication_event) | matches COMMUNICATION_EVENT_ID |

## COMMUNICATION_EVENT_PURPOSE

Purpose of a communication

**Primary key:** `COMMUNICATION_EVENT_PRP_TYP_ID + COMMUNICATION_EVENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `COMMUNICATION_EVENT_PRP_TYP_ID` | varchar | 20 | Communication event prp typ |
| `COMMUNICATION_EVENT_ID` | varchar | 20 | Communication event |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `COMMUNICATION_EVENT_ID` | [`COMMUNICATION_EVENT`](#communication_event) | matches COMMUNICATION_EVENT_ID |
| `COMMUNICATION_EVENT_PRP_TYP_ID` | [`COMMUNICATION_EVENT_PRP_TYP`](#communication_event_prp_typ) | matches COMMUNICATION_EVENT_PRP_TYP_ID |

## COMMUNICATION_EVENT_PRP_TYP

Communication purpose types

**Primary key:** `COMMUNICATION_EVENT_PRP_TYP_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `COMMUNICATION_EVENT_PRP_TYP_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## COMM_EVENT_CONTENT_ASSOC

Files and content attached to a communication

**Primary key:** `CONTENT_ID + COMMUNICATION_EVENT_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTENT_ID` | varchar | 20 | Content |
| `COMMUNICATION_EVENT_ID` | varchar | 20 | Communication event |
| `FROM_DATE` | timestamptz |  | Start date |
| `COMM_CONTENT_ASSOC_TYPE_ID` | varchar | 20 | Type code |
| `THRU_DATE` | timestamptz |  | End date |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONTENT_ID` | [`CONTENT`](22-icerik.md#content) | matches CONTENT_ID |
| `COMMUNICATION_EVENT_ID` | [`COMMUNICATION_EVENT`](#communication_event) | matches COMMUNICATION_EVENT_ID |
| `COMM_CONTENT_ASSOC_TYPE_ID` | [`COMM_CONTENT_ASSOC_TYPE`](#comm_content_assoc_type) | matches COMM_CONTENT_ASSOC_TYPE_ID |

## COMM_CONTENT_ASSOC_TYPE

Communication content association types

**Primary key:** `COMM_CONTENT_ASSOC_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `COMM_CONTENT_ASSOC_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## CONTACT_MECH_PURPOSE_TYPE

Contact purposes

**Primary key:** `CONTACT_MECH_PURPOSE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTACT_MECH_PURPOSE_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |
