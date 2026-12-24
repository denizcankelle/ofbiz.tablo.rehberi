# Parties

[← Home](../README.md) · [Türkçe](../../moduller/01-kisi.md) · 37 tables

| Table | Description |
|---|---|
| [`PARTY`](#party) | Main record of people and organizations (customers, suppliers, employees, companies) |
| [`PARTY_TYPE_ATTR`](#party_type_attr) | Attributes of party types |
| [`PARTY_TYPE`](#party_type) | Party types |
| [`PARTY_NOTE`](#party_note) | Party notes |
| [`PARTY_CONTENT_TYPE`](#party_content_type) | Party content types |
| [`PARTY_CONTENT`](#party_content) | Content linked to party records (documents, images, text) |
| [`PARTY_ATTRIBUTE`](#party_attribute) | Attributes of party records |
| [`PERSON`](#person) | Names, birth dates and personal details of people |
| [`PARTY_GROUP`](#party_group) | Names and details of organizations |
| [`PARTY_ROLE`](#party_role) | Roles of parties (customer, supplier, sales representative) |
| [`ROLE_TYPE`](#role_type) | Role types |
| [`ROLE_TYPE_ATTR`](#role_type_attr) | Attributes of role types |
| [`PARTY_RELATIONSHIP`](#party_relationship) | Relationships between parties |
| [`PARTY_RELATIONSHIP_TYPE`](#party_relationship_type) | Party relationship types |
| [`PARTY_IDENTIFICATION`](#party_identification) | Identification numbers such as tax numbers |
| [`PARTY_IDENTIFICATION_TYPE`](#party_identification_type) | Party identification types |
| [`PARTY_STATUS`](#party_status) | Status history of parties |
| [`PARTY_CLASSIFICATION`](#party_classification) | Classifications assigned to parties |
| [`PARTY_CLASSIFICATION_GROUP`](#party_classification_group) | Classification groups |
| [`PARTY_CLASSIFICATION_TYPE`](#party_classification_type) | Classification types |
| [`PARTY_CARRIER_ACCOUNT`](#party_carrier_account) | Accounts held with carriers |
| [`PARTY_DATA_SOURCE`](#party_data_source) | Data sources the party record came from |
| [`PARTY_NAME_HISTORY`](#party_name_history) | History of name changes |
| [`PARTY_PROFILE_DEFAULT`](#party_profile_default) | Default address, payment and shipping choices by store |
| [`PARTY_ICS_AVS_OVERRIDE`](#party_ics_avs_override) | Address verification override for card payments |
| [`PARTY_INVITATION`](#party_invitation) | Invitations |
| [`PARTY_INVITATION_GROUP_ASSOC`](#party_invitation_group_assoc) | Organizations linked to an invitation |
| [`PARTY_INVITATION_ROLE_ASSOC`](#party_invitation_role_assoc) | Roles given by an invitation |
| [`PARTY_NEED`](#party_need) | Needs expressed by parties |
| [`VENDOR`](#vendor) | Details of vendors selling in the marketplace |
| [`AFFILIATE`](#affiliate) | Affiliates |
| [`ADDRESS_MATCH_MAP`](#address_match_map) | Abbreviations used when matching addresses |
| [`MARITAL_STATUS`](#marital_status) | Marital status records |
| [`NEED_TYPE`](#need_type) | Need types |
| [`PARTY_GEO_POINT`](#party_geo_point) | Geographic points of parties |
| [`PRIORITY_TYPE`](#priority_type) | Priority types |
| [`MARITAL_STATUS_TYPE`](#marital_status_type) | Marital status types |

## PARTY

Main record of people and organizations (customers, suppliers, employees, companies)

**Primary key:** `PARTY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Record ID (primary key) |
| `PARTY_TYPE_ID` | varchar | 20 | Party type |
| `EXTERNAL_ID` | varchar | 20 | ID in an external system |
| `PREFERRED_CURRENCY_UOM_ID` | varchar | 20 | Preferred currency |
| `DESCRIPTION` | text |  | Description |
| `STATUS_ID` | varchar | 20 | Status code |
| `CREATED_DATE` | timestamptz |  | Creation date |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Created by user |
| `LAST_MODIFIED_DATE` | timestamptz |  | Last modified date |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Last modified by user |
| `DATA_SOURCE_ID` | varchar | 20 | Data source |
| `IS_UNREAD` | char | 1 | Unread? (`Y`, `N`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_TYPE_ID` | [`PARTY_TYPE`](#party_type) | matches PARTY_TYPE_ID |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |
| `LAST_MODIFIED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |
| `PREFERRED_CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `DATA_SOURCE_ID` | [`DATA_SOURCE`](23-ortak.md#data_source) | matches DATA_SOURCE_ID |

## PARTY_TYPE_ATTR

Attributes of party types

**Primary key:** `PARTY_TYPE_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_TYPE_ID` | varchar | 20 | Party type |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_TYPE_ID` | [`PARTY_TYPE`](#party_type) | matches PARTY_TYPE_ID |

## PARTY_TYPE

Party types

**Primary key:** `PARTY_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## PARTY_NOTE

Party notes

**Primary key:** `PARTY_ID + NOTE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Party |
| `NOTE_ID` | varchar | 20 | Note data |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`PARTY`](#party) | matches PARTY_ID |
| `NOTE_ID` | [`NOTE_DATA`](23-ortak.md#note_data) | matches NOTE_ID |

## PARTY_CONTENT_TYPE

Party content types

**Primary key:** `PARTY_CONTENT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_CONTENT_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `DESCRIPTION` | varchar | 255 | Description |

## PARTY_CONTENT

Content linked to party records (documents, images, text)

**Primary key:** `PARTY_ID + CONTENT_ID + PARTY_CONTENT_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Party |
| `CONTENT_ID` | varchar | 20 | Content |
| `PARTY_CONTENT_TYPE_ID` | varchar | 20 | Party content type |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`PARTY`](#party) | matches PARTY_ID |
| `CONTENT_ID` | [`CONTENT`](22-icerik.md#content) | matches CONTENT_ID |
| `PARTY_CONTENT_TYPE_ID` | [`PARTY_CONTENT_TYPE`](#party_content_type) | matches PARTY_CONTENT_TYPE_ID |

## PARTY_ATTRIBUTE

Attributes of party records

**Primary key:** `PARTY_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Party |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |
| `ATTR_DESCRIPTION` | varchar | 255 | Attribute description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`PARTY`](#party) | matches PARTY_ID |

## PERSON

Names, birth dates and personal details of people

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PARTY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Party |
| `SALUTATION` | varchar | 100 | Salutation |
| `FIRST_NAME` | varchar | 100 | First name |
| `MIDDLE_NAME` | varchar | 100 | Middle name |
| `LAST_NAME` | varchar | 100 | Last name |
| `PERSONAL_TITLE` | varchar | 100 | Personal title |
| `SUFFIX` | varchar | 100 | Suffix |
| `NICKNAME` | varchar | 100 | Nickname |
| `FIRST_NAME_LOCAL` | varchar | 100 | First name in the local script |
| `MIDDLE_NAME_LOCAL` | varchar | 100 | Middle name in the local script |
| `LAST_NAME_LOCAL` | varchar | 100 | Last name in the local script |
| `MEMBER_ID` | varchar | 20 | Member number |
| `GENDER` | char | 1 | Gender |
| `BIRTH_DATE` | date |  | Birth date |
| `DECEASED_DATE` | date |  | Date of death |
| `HEIGHT` | float8 |  | Height |
| `WEIGHT` | float8 |  | Weight |
| `MOTHERS_MAIDEN_NAME` | varchar | 255 | Mother's maiden name |
| `MARITAL_STATUS_TYPE_ID` | varchar | 20 | Type code |
| `SOCIAL_SECURITY_NUMBER` | varchar | 255 | Social security number |
| `PASSPORT_NUMBER` | varchar | 255 | Passport number |
| `PASSPORT_EXPIRE_DATE` | date |  | Passport expiry date |
| `COMMENTS` | varchar | 255 | Comments |
| `OCCUPATION` | varchar | 100 | Occupation |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`PARTY`](#party) | matches PARTY_ID |
| `MARITAL_STATUS_TYPE_ID` | [`MARITAL_STATUS_TYPE`](#marital_status_type) | matches MARITAL_STATUS_TYPE_ID |

## PARTY_GROUP

Names and details of organizations

**Primary key:** `PARTY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Party |
| `GROUP_NAME` | varchar | 100 | Group name |
| `GROUP_NAME_LOCAL` | varchar | 100 | Group name in the local language |
| `OFFICE_SITE_NAME` | varchar | 100 | Office or site name |
| `ANNUAL_REVENUE` | numeric | 18,2 | Annual revenue |
| `NUM_EMPLOYEES` | numeric | 20,0 | Number of employees |
| `TICKER_SYMBOL` | varchar | 10 | Ticker symbol |
| `COMMENTS` | varchar | 255 | Comments |
| `LOGO_IMAGE_URL` | varchar | 2000 | Logo image |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`PARTY`](#party) | matches PARTY_ID |

## PARTY_ROLE

Roles of parties (customer, supplier, sales representative)

**Primary key:** `PARTY_ID + ROLE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`PARTY`](#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](#role_type) | matches ROLE_TYPE_ID |

## ROLE_TYPE

Role types

**Primary key:** `ROLE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ROLE_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## ROLE_TYPE_ATTR

Attributes of role types

**Primary key:** `ROLE_TYPE_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](#role_type) | matches ROLE_TYPE_ID |

## PARTY_RELATIONSHIP

Relationships between parties

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PARTY_ID_FROM + PARTY_ID_TO + ROLE_TYPE_ID_FROM + ROLE_TYPE_ID_TO + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_ID_FROM` | varchar | 20 | First party of the relationship |
| `PARTY_ID_TO` | varchar | 20 | Second party of the relationship |
| `ROLE_TYPE_ID_FROM` | varchar | 20 | Role of the first party |
| `ROLE_TYPE_ID_TO` | varchar | 20 | Role of the second party |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `STATUS_ID` | varchar | 20 | Status code |
| `RELATIONSHIP_NAME` | varchar | 100 | Name of the relationship |
| `SECURITY_GROUP_ID` | varchar | 20 | Security group |
| `PRIORITY_TYPE_ID` | varchar | 20 | Priority type |
| `PARTY_RELATIONSHIP_TYPE_ID` | varchar | 20 | Party relationship type |
| `POSITION_TITLE` | varchar | 100 | Position title |
| `COMMENTS` | varchar | 255 | Comments |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID_FROM` | [`PARTY`](#party) | matches PARTY_ID |
| `PARTY_ID_TO` | [`PARTY`](#party) | matches PARTY_ID |
| `ROLE_TYPE_ID_FROM` | [`ROLE_TYPE`](#role_type) | matches ROLE_TYPE_ID |
| `ROLE_TYPE_ID_TO` | [`ROLE_TYPE`](#role_type) | matches ROLE_TYPE_ID |
| `ROLE_TYPE_ID_FROM` | [`PARTY_ROLE`](#party_role) | PARTY_ID_FROM, ROLE_TYPE_ID_FROM match together |
| `ROLE_TYPE_ID_TO` | [`PARTY_ROLE`](#party_role) | PARTY_ID_TO, ROLE_TYPE_ID_TO match together |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `PRIORITY_TYPE_ID` | [`PRIORITY_TYPE`](#priority_type) | matches PRIORITY_TYPE_ID |
| `PARTY_RELATIONSHIP_TYPE_ID` | [`PARTY_RELATIONSHIP_TYPE`](#party_relationship_type) | matches PARTY_RELATIONSHIP_TYPE_ID |
| `SECURITY_GROUP_ID` | [`SECURITY_GROUP`](24-sistem.md#security_group) | matches GROUP_ID |

## PARTY_RELATIONSHIP_TYPE

Party relationship types

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PARTY_RELATIONSHIP_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_RELATIONSHIP_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `PARTY_RELATIONSHIP_NAME` | varchar | 100 | Name of the relationship |
| `DESCRIPTION` | varchar | 255 | Description |

## PARTY_IDENTIFICATION

Identification numbers such as tax numbers

**Primary key:** `PARTY_ID + PARTY_IDENTIFICATION_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Party |
| `PARTY_IDENTIFICATION_TYPE_ID` | varchar | 20 | Party identification type |
| `ID_VALUE` | varchar | 60 | Value of the identification |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_IDENTIFICATION_TYPE_ID` | [`PARTY_IDENTIFICATION_TYPE`](#party_identification_type) | matches PARTY_IDENTIFICATION_TYPE_ID |
| `PARTY_ID` | [`PARTY`](#party) | matches PARTY_ID |

## PARTY_IDENTIFICATION_TYPE

Party identification types

**Primary key:** `PARTY_IDENTIFICATION_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_IDENTIFICATION_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## PARTY_STATUS

Status history of parties

**Primary key:** `STATUS_ID + PARTY_ID + STATUS_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `STATUS_ID` | varchar | 20 | Status code |
| `PARTY_ID` | varchar | 20 | Party |
| `STATUS_DATE` | timestamptz |  | Status date |
| `CHANGE_BY_USER_LOGIN_ID` | varchar | 255 | Changed by user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `PARTY_ID` | [`PARTY`](#party) | matches PARTY_ID |
| `CHANGE_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |

## PARTY_CLASSIFICATION

Classifications assigned to parties

**Primary key:** `PARTY_ID + PARTY_CLASSIFICATION_GROUP_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Party |
| `PARTY_CLASSIFICATION_GROUP_ID` | varchar | 20 | Party classification group |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`PARTY`](#party) | matches PARTY_ID |
| `PARTY_CLASSIFICATION_GROUP_ID` | [`PARTY_CLASSIFICATION_GROUP`](#party_classification_group) | matches PARTY_CLASSIFICATION_GROUP_ID |

## PARTY_CLASSIFICATION_GROUP

Classification groups

**Primary key:** `PARTY_CLASSIFICATION_GROUP_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_CLASSIFICATION_GROUP_ID` | varchar | 20 | Record ID (primary key) |
| `PARTY_CLASSIFICATION_TYPE_ID` | varchar | 20 | Party classification type |
| `PARENT_GROUP_ID` | varchar | 20 | Parent group |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_CLASSIFICATION_TYPE_ID` | [`PARTY_CLASSIFICATION_TYPE`](#party_classification_type) | matches PARTY_CLASSIFICATION_TYPE_ID |

## PARTY_CLASSIFICATION_TYPE

Classification types

**Primary key:** `PARTY_CLASSIFICATION_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_CLASSIFICATION_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## PARTY_CARRIER_ACCOUNT

Accounts held with carriers

**Primary key:** `PARTY_ID + CARRIER_PARTY_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Party |
| `CARRIER_PARTY_ID` | varchar | 20 | Carrier |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `ACCOUNT_NUMBER` | varchar | 20 | Account number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`PARTY`](#party) | matches PARTY_ID |
| `CARRIER_PARTY_ID` | [`PARTY`](#party) | matches PARTY_ID |

## PARTY_DATA_SOURCE

Data sources the party record came from

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PARTY_ID + DATA_SOURCE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Party |
| `DATA_SOURCE_ID` | varchar | 20 | Data source |
| `FROM_DATE` | timestamptz |  | Start date |
| `VISIT_ID` | varchar | 20 | Visit |
| `COMMENTS` | varchar | 255 | Comments |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`PARTY`](#party) | matches PARTY_ID |
| `DATA_SOURCE_ID` | [`DATA_SOURCE`](23-ortak.md#data_source) | matches DATA_SOURCE_ID |

## PARTY_NAME_HISTORY

History of name changes

**Primary key:** `PARTY_ID + CHANGE_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Party |
| `CHANGE_DATE` | timestamptz |  | Change date |
| `GROUP_NAME` | varchar | 100 | Group name |
| `FIRST_NAME` | varchar | 100 | First name |
| `MIDDLE_NAME` | varchar | 100 | Middle name |
| `LAST_NAME` | varchar | 100 | Last name |
| `PERSONAL_TITLE` | varchar | 100 | Personal title |
| `SUFFIX` | varchar | 100 | Suffix |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`PARTY`](#party) | matches PARTY_ID |

## PARTY_PROFILE_DEFAULT

Default address, payment and shipping choices by store

**Primary key:** `PARTY_ID + PRODUCT_STORE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Party |
| `PRODUCT_STORE_ID` | varchar | 20 | Product store |
| `DEFAULT_SHIP_ADDR` | varchar | 20 | Default shipping address |
| `DEFAULT_BILL_ADDR` | varchar | 20 | Default billing address |
| `DEFAULT_PAY_METH` | varchar | 20 | Default payment method |
| `DEFAULT_SHIP_METH` | varchar | 20 | Default shipment method |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`PARTY`](#party) | matches PARTY_ID |
| `PRODUCT_STORE_ID` | [`PRODUCT_STORE`](07-magaza.md#product_store) | matches PRODUCT_STORE_ID |

## PARTY_ICS_AVS_OVERRIDE

Address verification override for card payments

**Primary key:** `PARTY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Party |
| `AVS_DECLINE_STRING` | varchar | 255 | Address verification codes to decline |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`PARTY`](#party) | matches PARTY_ID |

## PARTY_INVITATION

Invitations

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PARTY_INVITATION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_INVITATION_ID` | varchar | 20 | Record ID (primary key) |
| `PARTY_ID_FROM` | varchar | 20 | First party of the relationship |
| `PARTY_ID` | varchar | 20 | Party |
| `TO_NAME` | varchar | 100 | Recipient name |
| `EMAIL_ADDRESS` | varchar | 255 | E-mail address |
| `STATUS_ID` | varchar | 20 | Status code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID_FROM` | [`PARTY`](#party) | matches PARTY_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |

## PARTY_INVITATION_GROUP_ASSOC

Organizations linked to an invitation

**Primary key:** `PARTY_INVITATION_ID + PARTY_ID_TO`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_INVITATION_ID` | varchar | 20 | Party invitation |
| `PARTY_ID_TO` | varchar | 20 | Second party of the relationship |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID_TO` | [`PARTY_GROUP`](#party_group) | matches PARTY_ID |
| `PARTY_ID_TO` | [`PARTY`](#party) | matches PARTY_ID |
| `PARTY_INVITATION_ID` | [`PARTY_INVITATION`](#party_invitation) | matches PARTY_INVITATION_ID |

## PARTY_INVITATION_ROLE_ASSOC

Roles given by an invitation

**Primary key:** `PARTY_INVITATION_ID + ROLE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_INVITATION_ID` | varchar | 20 | Party invitation |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](#role_type) | matches ROLE_TYPE_ID |
| `PARTY_INVITATION_ID` | [`PARTY_INVITATION`](#party_invitation) | matches PARTY_INVITATION_ID |

## PARTY_NEED

Needs expressed by parties

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PARTY_NEED_ID + PARTY_ID + ROLE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_NEED_ID` | varchar | 20 | Need number |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `PARTY_TYPE_ID` | varchar | 20 | Party type |
| `NEED_TYPE_ID` | varchar | 20 | Need type |
| `COMMUNICATION_EVENT_ID` | varchar | 20 | Communication event |
| `PRODUCT_ID` | varchar | 20 | Product |
| `PRODUCT_CATEGORY_ID` | varchar | 20 | Product category |
| `VISIT_ID` | varchar | 20 | Visit |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `NEED_TYPE_ID` | [`NEED_TYPE`](#need_type) | matches NEED_TYPE_ID |
| `PARTY_ID` | [`PARTY`](#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](#role_type) | matches ROLE_TYPE_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](#party_role) | PARTY_ID, ROLE_TYPE_ID match together |
| `PARTY_TYPE_ID` | [`PARTY_TYPE`](#party_type) | matches PARTY_TYPE_ID |
| `COMMUNICATION_EVENT_ID` | [`COMMUNICATION_EVENT`](02-iletisim.md#communication_event) | matches COMMUNICATION_EVENT_ID |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `PRODUCT_CATEGORY_ID` | [`PRODUCT_CATEGORY`](05-kategori.md#product_category) | matches PRODUCT_CATEGORY_ID |

## VENDOR

Details of vendors selling in the marketplace

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PARTY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Party |
| `MANIFEST_COMPANY_NAME` | varchar | 100 | Company name shown on documents |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`PARTY`](#party) | matches PARTY_ID |

## AFFILIATE

Affiliates

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PARTY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Party |
| `AFFILIATE_NAME` | varchar | 100 | Affiliate name |
| `AFFILIATE_DESCRIPTION` | varchar | 255 | Affiliate description |
| `YEAR_ESTABLISHED` | varchar | 10 | Year established |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`PARTY`](#party) | matches PARTY_ID |
| `PARTY_ID` | [`PARTY_GROUP`](#party_group) | matches PARTY_ID |

## ADDRESS_MATCH_MAP

Abbreviations used when matching addresses

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `MAP_KEY + MAP_VALUE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `MAP_KEY` | varchar | 255 | Map key |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |

## MARITAL_STATUS

Marital status records

**Primary key:** `PARTY_ID + MARITAL_STATUS_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Party |
| `MARITAL_STATUS_TYPE_ID` | varchar | 20 | Type code |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`PARTY`](#party) | matches PARTY_ID |
| `MARITAL_STATUS_TYPE_ID` | [`MARITAL_STATUS_TYPE`](#marital_status_type) | matches MARITAL_STATUS_TYPE_ID |

## NEED_TYPE

Need types

**Primary key:** `NEED_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `NEED_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## PARTY_GEO_POINT

Geographic points of parties

**Primary key:** `PARTY_ID + GEO_POINT_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Party |
| `GEO_POINT_ID` | varchar | 20 | Geographic point |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`PARTY`](#party) | matches PARTY_ID |
| `GEO_POINT_ID` | [`GEO_POINT`](23-ortak.md#geo_point) | matches GEO_POINT_ID |

## PRIORITY_TYPE

Priority types

**Primary key:** `PRIORITY_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRIORITY_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## MARITAL_STATUS_TYPE

Marital status types

**Primary key:** `MARITAL_STATUS_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `MARITAL_STATUS_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |
