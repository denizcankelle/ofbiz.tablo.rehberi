# Common Definitions

[← Home](../README.md) · [Türkçe](../../moduller/23-ortak.md) · 48 tables

| Table | Description |
|---|---|
| [`ENUMERATION`](#enumeration) | Enumerations |
| [`ENUMERATION_TYPE`](#enumeration_type) | Enumeration types |
| [`STATUS_ITEM`](#status_item) | Status codes |
| [`STATUS_TYPE`](#status_type) | Status types (which document they belong to) |
| [`STATUS_VALID_CHANGE`](#status_valid_change) | Allowed status changes |
| [`UOM`](#uom) | Units of measure and currencies |
| [`UOM_CONVERSION`](#uom_conversion) | Unit conversions |
| [`UOM_CONVERSION_DATED`](#uom_conversion_dated) | Dated unit conversions and exchange rates |
| [`UOM_GROUP`](#uom_group) | Unit groups |
| [`UOM_TYPE`](#uom_type) | Unit types |
| [`GEO`](#geo) | Countries, states and regions |
| [`GEO_TYPE`](#geo_type) | Region types |
| [`GEO_ASSOC`](#geo_assoc) | Associations between regions |
| [`GEO_POINT`](#geo_point) | Geographic points (latitude, longitude) |
| [`COUNTRY_CAPITAL`](#country_capital) | Capitals of countries |
| [`COUNTRY_CODE`](#country_code) | Country codes |
| [`COUNTRY_TELE_CODE`](#country_tele_code) | Country calling codes |
| [`COUNTRY_ADDRESS_FORMAT`](#country_address_format) | Address formats of countries |
| [`CUSTOM_TIME_PERIOD`](#custom_time_period) | Fiscal periods (year, quarter, month) |
| [`PERIOD_TYPE`](#period_type) | Period types |
| [`CUSTOM_METHOD`](#custom_method) | Custom calculation methods |
| [`CUSTOM_METHOD_TYPE`](#custom_method_type) | Custom method types |
| [`NOTE_DATA`](#note_data) | Notes |
| [`DATA_SOURCE`](#data_source) | Data sources |
| [`DATA_SOURCE_TYPE`](#data_source_type) | Data source types |
| [`KEYWORD_THESAURUS`](#keyword_thesaurus) | Synonyms used in searches |
| [`STANDARD_LANGUAGE`](#standard_language) | Languages |
| [`EMAIL_TEMPLATE_SETTING`](#email_template_setting) | E-mail templates |
| [`MAIL_SMTP_CONFIG`](#mail_smtp_config) | Outgoing mail (SMTP) settings |
| [`MAIL_DKIM_CONFIG`](#mail_dkim_config) | Mail signing (DKIM) settings |
| [`USER_PREFERENCE`](#user_preference) | User preferences |
| [`USER_PREF_GROUP_TYPE`](#user_pref_group_type) | User preference groups |
| [`CUSTOM_SCREEN`](#custom_screen) | Custom screens |
| [`CUSTOM_SCREEN_TYPE`](#custom_screen_type) | Custom screen types |
| [`VISUAL_THEME`](#visual_theme) | Visual themes |
| [`VISUAL_THEME_SET`](#visual_theme_set) | Theme sets |
| [`VISUAL_THEME_RESOURCE`](#visual_theme_resource) | Resources of a theme |
| [`PORTAL_PORTLET`](#portal_portlet) | Portlets |
| [`PORTLET_CATEGORY`](#portlet_category) | Portlet categories |
| [`PORTLET_PORTLET_CATEGORY`](#portlet_portlet_category) | Portlets in a category |
| [`PORTLET_ATTRIBUTE`](#portlet_attribute) | Settings of a portlet |
| [`PORTAL_PAGE`](#portal_page) | Portal pages |
| [`PORTAL_PAGE_COLUMN`](#portal_page_column) | Columns of a portal page |
| [`PORTAL_PAGE_PORTLET`](#portal_page_portlet) | Portlets on a page |
| [`SYSTEM_PROPERTY`](#system_property) | System properties |
| [`TELECOM_METHOD_TYPE`](#telecom_method_type) | Messaging method types |
| [`TELECOM_GATEWAY_CONFIG`](#telecom_gateway_config) | Messaging gateway settings |
| [`GEO_ASSOC_TYPE`](#geo_assoc_type) | Region association types |

## ENUMERATION

Enumerations

**Primary key:** `ENUM_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ENUM_ID` | varchar | 20 | Record ID (primary key) |
| `ENUM_TYPE_ID` | varchar | 20 | Enumeration type |
| `ENUM_CODE` | varchar | 60 | Short code of the option |
| `SEQUENCE_ID` | varchar | 20 | Sequence number |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ENUM_TYPE_ID` | [`ENUMERATION_TYPE`](#enumeration_type) | matches ENUM_TYPE_ID |

## ENUMERATION_TYPE

Enumeration types

**Primary key:** `ENUM_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ENUM_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## STATUS_ITEM

Status codes

**Primary key:** `STATUS_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `STATUS_ID` | varchar | 20 | Record ID (primary key) |
| `STATUS_TYPE_ID` | varchar | 20 | Status type |
| `STATUS_CODE` | varchar | 60 | Short code of the status |
| `SEQUENCE_ID` | varchar | 20 | Sequence number |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STATUS_TYPE_ID` | [`STATUS_TYPE`](#status_type) | matches STATUS_TYPE_ID |

## STATUS_TYPE

Status types (which document they belong to)

**Primary key:** `STATUS_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `STATUS_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## STATUS_VALID_CHANGE

Allowed status changes

**Primary key:** `STATUS_ID + STATUS_ID_TO`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `STATUS_ID` | varchar | 20 | Status code |
| `STATUS_ID_TO` | varchar | 20 | New status |
| `CONDITION_EXPRESSION` | varchar | 255 | Condition expression |
| `TRANSITION_NAME` | varchar | 100 | Name of the transition |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STATUS_ID` | [`STATUS_ITEM`](#status_item) | matches STATUS_ID |
| `STATUS_ID_TO` | [`STATUS_ITEM`](#status_item) | matches STATUS_ID |

## UOM

Units of measure and currencies

**Primary key:** `UOM_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `UOM_ID` | varchar | 20 | Record ID (primary key) |
| `UOM_TYPE_ID` | varchar | 20 | Unit type |
| `ABBREVIATION` | varchar | 60 | Abbreviation |
| `NUMERIC_CODE` | numeric | 20,0 | Numeric code |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `UOM_TYPE_ID` | [`UOM_TYPE`](#uom_type) | matches UOM_TYPE_ID |

## UOM_CONVERSION

Unit conversions

**Primary key:** `UOM_ID + UOM_ID_TO`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `UOM_ID` | varchar | 20 | Unit of measure |
| `UOM_ID_TO` | varchar | 20 | Target unit |
| `CONVERSION_FACTOR` | float8 |  | Conversion factor (rate) |
| `CUSTOM_METHOD_ID` | varchar | 20 | Custom method |
| `DECIMAL_SCALE` | numeric | 20,0 | Decimal scale |
| `ROUNDING_MODE` | varchar | 20 | Rounding mode |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `UOM_ID` | [`UOM`](#uom) | matches UOM_ID |
| `UOM_ID_TO` | [`UOM`](#uom) | matches UOM_ID |
| `CUSTOM_METHOD_ID` | [`CUSTOM_METHOD`](#custom_method) | matches CUSTOM_METHOD_ID |

## UOM_CONVERSION_DATED

Dated unit conversions and exchange rates

**Primary key:** `UOM_ID + UOM_ID_TO + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `UOM_ID` | varchar | 20 | Unit of measure |
| `UOM_ID_TO` | varchar | 20 | Target unit |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `CONVERSION_FACTOR` | float8 |  | Conversion factor (rate) |
| `CUSTOM_METHOD_ID` | varchar | 20 | Custom method |
| `DECIMAL_SCALE` | numeric | 20,0 | Decimal scale |
| `ROUNDING_MODE` | varchar | 20 | Rounding mode |
| `PURPOSE_ENUM_ID` | varchar | 20 | Purpose |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `UOM_ID` | [`UOM`](#uom) | matches UOM_ID |
| `UOM_ID_TO` | [`UOM`](#uom) | matches UOM_ID |
| `CUSTOM_METHOD_ID` | [`CUSTOM_METHOD`](#custom_method) | matches CUSTOM_METHOD_ID |
| `PURPOSE_ENUM_ID` | [`ENUMERATION`](#enumeration) | matches ENUM_ID |

## UOM_GROUP

Unit groups

**Primary key:** `UOM_GROUP_ID + UOM_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `UOM_GROUP_ID` | varchar | 20 | Unit group |
| `UOM_ID` | varchar | 20 | Unit of measure |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `UOM_ID` | [`UOM`](#uom) | matches UOM_ID |

## UOM_TYPE

Unit types

**Primary key:** `UOM_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `UOM_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## GEO

Countries, states and regions

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `GEO_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GEO_ID` | varchar | 20 | Record ID (primary key) |
| `GEO_TYPE_ID` | varchar | 20 | Region type |
| `GEO_NAME` | varchar | 100 | Region name |
| `GEO_CODE` | varchar | 60 | Region code |
| `GEO_SEC_CODE` | varchar | 60 | Secondary region code |
| `ABBREVIATION` | varchar | 60 | Abbreviation |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `GEO_TYPE_ID` | [`GEO_TYPE`](#geo_type) | matches GEO_TYPE_ID |

## GEO_TYPE

Region types

**Primary key:** `GEO_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GEO_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## GEO_ASSOC

Associations between regions

**Primary key:** `GEO_ID + GEO_ID_TO`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GEO_ID` | varchar | 20 | Region |
| `GEO_ID_TO` | varchar | 20 | Second region |
| `GEO_ASSOC_TYPE_ID` | varchar | 20 | Region assoc type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `GEO_ID` | [`GEO`](#geo) | matches GEO_ID |
| `GEO_ID_TO` | [`GEO`](#geo) | matches GEO_ID |
| `GEO_ASSOC_TYPE_ID` | [`GEO_ASSOC_TYPE`](#geo_assoc_type) | matches GEO_ASSOC_TYPE_ID |

## GEO_POINT

Geographic points (latitude, longitude)

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `GEO_POINT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GEO_POINT_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |
| `DATA_SOURCE_ID` | varchar | 20 | Data source |
| `LATITUDE` | numeric | 18,6 | Latitude |
| `LONGITUDE` | numeric | 18,6 | Longitude |
| `ELEVATION` | numeric | 18,6 | Elevation |
| `ELEVATION_UOM_ID` | varchar | 20 | Elevation unit |
| `INFORMATION` | varchar | 255 | Information |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DATA_SOURCE_ID` | [`DATA_SOURCE`](#data_source) | matches DATA_SOURCE_ID |
| `ELEVATION_UOM_ID` | [`UOM`](#uom) | matches UOM_ID |

## COUNTRY_CAPITAL

Capitals of countries

**Primary key:** `COUNTRY_CODE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `COUNTRY_CODE` | varchar | 20 | Country code |
| `COUNTRY_CAPITAL` | varchar | 255 | Country capital |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `COUNTRY_CODE` | [`COUNTRY_CODE`](#country_code) | matches COUNTRY_CODE |

## COUNTRY_CODE

Country codes

**Primary key:** `COUNTRY_CODE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `COUNTRY_CODE` | varchar | 20 | Record ID (primary key) |
| `COUNTRY_ABBR` | varchar | 60 | Three-letter country code |
| `COUNTRY_NUMBER` | varchar | 60 | Country number |
| `COUNTRY_NAME` | varchar | 255 | Country name |

## COUNTRY_TELE_CODE

Country calling codes

**Primary key:** `COUNTRY_CODE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `COUNTRY_CODE` | varchar | 20 | Country code |
| `TELE_CODE` | varchar | 60 | Calling code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `COUNTRY_CODE` | [`COUNTRY_CODE`](#country_code) | matches COUNTRY_CODE |

## COUNTRY_ADDRESS_FORMAT

Address formats of countries

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `GEO_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GEO_ID` | varchar | 20 | Region |
| `GEO_ASSOC_TYPE_ID` | varchar | 20 | Region assoc type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `GEO_ID` | [`GEO`](#geo) | matches GEO_ID |
| `GEO_ASSOC_TYPE_ID` | [`GEO_ASSOC_TYPE`](#geo_assoc_type) | matches GEO_ASSOC_TYPE_ID |

## CUSTOM_TIME_PERIOD

Fiscal periods (year, quarter, month)

**Primary key:** `CUSTOM_TIME_PERIOD_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CUSTOM_TIME_PERIOD_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_PERIOD_ID` | varchar | 20 | Parent period |
| `PERIOD_TYPE_ID` | varchar | 20 | Period type |
| `PERIOD_NUM` | numeric | 20,0 | Period number |
| `PERIOD_NAME` | varchar | 100 | Period name |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `IS_CLOSED` | char | 1 | Closed? (`Y`, `N`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PERIOD_TYPE_ID` | [`PERIOD_TYPE`](#period_type) | matches PERIOD_TYPE_ID |

## PERIOD_TYPE

Period types

**Primary key:** `PERIOD_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PERIOD_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |
| `PERIOD_LENGTH` | numeric | 20,0 | Period length |
| `UOM_ID` | varchar | 20 | Unit of measure |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `UOM_ID` | [`UOM`](#uom) | matches UOM_ID |

## CUSTOM_METHOD

Custom calculation methods

**Primary key:** `CUSTOM_METHOD_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CUSTOM_METHOD_ID` | varchar | 20 | Record ID (primary key) |
| `CUSTOM_METHOD_TYPE_ID` | varchar | 20 | Custom method type |
| `CUSTOM_METHOD_NAME` | varchar | 255 | Service that calculates the method |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CUSTOM_METHOD_TYPE_ID` | [`CUSTOM_METHOD_TYPE`](#custom_method_type) | matches CUSTOM_METHOD_TYPE_ID |

## CUSTOM_METHOD_TYPE

Custom method types

**Primary key:** `CUSTOM_METHOD_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CUSTOM_METHOD_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## NOTE_DATA

Notes

**Primary key:** `NOTE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `NOTE_ID` | varchar | 20 | Record ID (primary key) |
| `NOTE_NAME` | varchar | 100 | Note title |
| `NOTE_INFO` | text |  | Note text |
| `NOTE_DATE_TIME` | timestamptz |  | Note date |

## DATA_SOURCE

Data sources

**Primary key:** `DATA_SOURCE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DATA_SOURCE_ID` | varchar | 20 | Record ID (primary key) |
| `DATA_SOURCE_TYPE_ID` | varchar | 20 | Data source type |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DATA_SOURCE_TYPE_ID` | [`DATA_SOURCE_TYPE`](#data_source_type) | matches DATA_SOURCE_TYPE_ID |

## DATA_SOURCE_TYPE

Data source types

**Primary key:** `DATA_SOURCE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DATA_SOURCE_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## KEYWORD_THESAURUS

Synonyms used in searches

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `ENTERED_KEYWORD + ALTERNATE_KEYWORD`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ENTERED_KEYWORD` | varchar | 255 | Entered keyword |
| `ALTERNATE_KEYWORD` | varchar | 255 | Alternative keyword |

## STANDARD_LANGUAGE

Languages

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `STANDARD_LANGUAGE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `STANDARD_LANGUAGE_ID` | varchar | 20 | Record ID (primary key) |
| `LANG_CODE3T` | varchar | 10 | Three-letter language code (T) |
| `LANG_CODE3B` | varchar | 10 | Three-letter language code (B) |
| `LANG_CODE2` | varchar | 10 | Two-letter language code |
| `LANG_NAME` | varchar | 60 | Name of the language |

## EMAIL_TEMPLATE_SETTING

E-mail templates

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `EMAIL_TEMPLATE_SETTING_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `EMAIL_TEMPLATE_SETTING_ID` | varchar | 20 | Record ID (primary key) |
| `EMAIL_TYPE` | varchar | 20 | E-mail type |
| `DESCRIPTION` | varchar | 255 | Description |
| `FROM_ADDRESS` | varchar | 320 | From address |
| `CC_ADDRESS` | varchar | 320 | CC address |
| `BCC_ADDRESS` | varchar | 320 | BCC address |
| `SUBJECT` | varchar | 255 | Subject |
| `CONTENT_TYPE` | varchar | 255 | Content type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `EMAIL_TYPE` | [`ENUMERATION`](#enumeration) | matches ENUM_ID |

## MAIL_SMTP_CONFIG

Outgoing mail (SMTP) settings

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `MAIL_SMTP_CONFIG_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `MAIL_SMTP_CONFIG_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |
| `RELAY_HOST` | varchar | 255 | Mail server |
| `PORT` | varchar | 255 | Port |

## MAIL_DKIM_CONFIG

Mail signing (DKIM) settings

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `MAIL_DKIM_CONFIG_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `MAIL_DKIM_CONFIG_ID` | varchar | 20 | Record ID (primary key) |
| `SIGNING_DOMAIN` | varchar | 255 | Signing domain |
| `SELECTOR` | varchar | 255 | DKIM selector |
| `PRIVATE_KEY` | text |  | Private key |
| `ENABLED` | char | 1 | Active? (`Y`, `N`) |

## USER_PREFERENCE

User preferences

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `USER_LOGIN_ID + USER_PREF_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `USER_LOGIN_ID` | varchar | 255 | User login |
| `USER_PREF_TYPE_ID` | varchar | 60 | Preference |
| `USER_PREF_GROUP_TYPE_ID` | varchar | 60 | Type code |
| `USER_PREF_VALUE` | varchar | 255 | Web preference value |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |
| `USER_PREF_GROUP_TYPE_ID` | [`USER_PREF_GROUP_TYPE`](#user_pref_group_type) | matches USER_PREF_GROUP_TYPE_ID |

## USER_PREF_GROUP_TYPE

User preference groups

**Primary key:** `USER_PREF_GROUP_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `USER_PREF_GROUP_TYPE_ID` | varchar | 60 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## CUSTOM_SCREEN

Custom screens

**Primary key:** `CUSTOM_SCREEN_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CUSTOM_SCREEN_ID` | varchar | 20 | Record ID (primary key) |
| `CUSTOM_SCREEN_TYPE_ID` | varchar | 20 | Custom screen type |
| `CUSTOM_SCREEN_NAME` | varchar | 255 | Screen name |
| `CUSTOM_SCREEN_LOCATION` | varchar | 255 | Screen location |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CUSTOM_SCREEN_TYPE_ID` | [`CUSTOM_SCREEN_TYPE`](#custom_screen_type) | matches CUSTOM_SCREEN_TYPE_ID |

## CUSTOM_SCREEN_TYPE

Custom screen types

**Primary key:** `CUSTOM_SCREEN_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CUSTOM_SCREEN_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## VISUAL_THEME

Visual themes

**Primary key:** `VISUAL_THEME_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `VISUAL_THEME_ID` | varchar | 20 | Record ID (primary key) |
| `VISUAL_THEME_SET_ID` | varchar | 20 | Theme set |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VISUAL_THEME_SET_ID` | [`VISUAL_THEME_SET`](#visual_theme_set) | matches VISUAL_THEME_SET_ID |

## VISUAL_THEME_SET

Theme sets

**Primary key:** `VISUAL_THEME_SET_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `VISUAL_THEME_SET_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## VISUAL_THEME_RESOURCE

Resources of a theme

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `VISUAL_THEME_ID + RESOURCE_TYPE_ENUM_ID + SEQUENCE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `VISUAL_THEME_ID` | varchar | 20 | Visual theme |
| `SEQUENCE_ID` | varchar | 20 | Sequence number |
| `RESOURCE_VALUE` | varchar | 255 | Resource value |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VISUAL_THEME_ID` | [`VISUAL_THEME`](#visual_theme) | matches VISUAL_THEME_ID |

## PORTAL_PORTLET

Portlets

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PORTAL_PORTLET_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PORTAL_PORTLET_ID` | varchar | 20 | Record ID (primary key) |
| `PORTLET_NAME` | varchar | 100 | Portlet name |
| `SCREEN_NAME` | varchar | 255 | Screen name |
| `SCREEN_LOCATION` | varchar | 255 | Screen location |
| `DESCRIPTION` | varchar | 255 | Description |

## PORTLET_CATEGORY

Portlet categories

**Primary key:** `PORTLET_CATEGORY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PORTLET_CATEGORY_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## PORTLET_PORTLET_CATEGORY

Portlets in a category

**Primary key:** `PORTAL_PORTLET_ID + PORTLET_CATEGORY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PORTAL_PORTLET_ID` | varchar | 20 | Portal portlet |
| `PORTLET_CATEGORY_ID` | varchar | 20 | Portlet category |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PORTAL_PORTLET_ID` | [`PORTAL_PORTLET`](#portal_portlet) | matches PORTAL_PORTLET_ID |
| `PORTLET_CATEGORY_ID` | [`PORTLET_CATEGORY`](#portlet_category) | matches PORTLET_CATEGORY_ID |

## PORTLET_ATTRIBUTE

Settings of a portlet

**Primary key:** `PORTAL_PAGE_ID + PORTAL_PORTLET_ID + PORTLET_SEQ_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PORTAL_PAGE_ID` | varchar | 20 | Portal page |
| `PORTAL_PORTLET_ID` | varchar | 20 | Portal portlet |
| `PORTLET_SEQ_ID` | varchar | 20 | Portlet number |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |
| `ATTR_DESCRIPTION` | varchar | 255 | Attribute description |
| `ATTR_TYPE` | varchar | 255 | Attribute type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PORTAL_PORTLET_ID` | [`PORTAL_PORTLET`](#portal_portlet) | matches PORTAL_PORTLET_ID |

## PORTAL_PAGE

Portal pages

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PORTAL_PAGE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PORTAL_PAGE_ID` | varchar | 20 | Record ID (primary key) |
| `PORTAL_PAGE_NAME` | varchar | 100 | Name of the portal page |
| `DESCRIPTION` | varchar | 255 | Description |
| `OWNER_USER_LOGIN_ID` | varchar | 255 | Owner user |
| `PARENT_PORTAL_PAGE_ID` | varchar | 20 | Parent portal page |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |
| `SECURITY_GROUP_ID` | varchar | 20 | Security group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SECURITY_GROUP_ID` | [`SECURITY_GROUP`](24-sistem.md#security_group) | matches GROUP_ID |

## PORTAL_PAGE_COLUMN

Columns of a portal page

**Primary key:** `PORTAL_PAGE_ID + COLUMN_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PORTAL_PAGE_ID` | varchar | 20 | Portal page |
| `COLUMN_SEQ_ID` | varchar | 20 | Column number |
| `COLUMN_WIDTH_PIXELS` | numeric | 20,0 | Column width in pixels |
| `COLUMN_WIDTH_PERCENTAGE` | numeric | 20,0 | Column width in percent |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PORTAL_PAGE_ID` | [`PORTAL_PAGE`](#portal_page) | matches PORTAL_PAGE_ID |

## PORTAL_PAGE_PORTLET

Portlets on a page

**Primary key:** `PORTAL_PAGE_ID + PORTAL_PORTLET_ID + PORTLET_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PORTAL_PAGE_ID` | varchar | 20 | Portal page |
| `PORTAL_PORTLET_ID` | varchar | 20 | Portal portlet |
| `PORTLET_SEQ_ID` | varchar | 20 | Portlet number |
| `COLUMN_SEQ_ID` | varchar | 20 | Column number |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PORTAL_PAGE_ID` | [`PORTAL_PAGE`](#portal_page) | matches PORTAL_PAGE_ID |
| `PORTAL_PORTLET_ID` | [`PORTAL_PORTLET`](#portal_portlet) | matches PORTAL_PORTLET_ID |
| `COLUMN_SEQ_ID` | [`PORTAL_PAGE_COLUMN`](#portal_page_column) | PORTAL_PAGE_ID, COLUMN_SEQ_ID match together |

## SYSTEM_PROPERTY

System properties

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `SYSTEM_RESOURCE_ID + SYSTEM_PROPERTY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SYSTEM_RESOURCE_ID` | varchar | 60 | Settings resource |
| `SYSTEM_PROPERTY_ID` | varchar | 60 | Property name |
| `SYSTEM_PROPERTY_VALUE` | varchar | 255 | Property value |
| `DESCRIPTION` | varchar | 255 | Description |

## TELECOM_METHOD_TYPE

Messaging method types

**Primary key:** `TELECOM_METHOD_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TELECOM_METHOD_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## TELECOM_GATEWAY_CONFIG

Messaging gateway settings

**Primary key:** `TELECOM_GATEWAY_CONFIG_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TELECOM_GATEWAY_CONFIG_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## GEO_ASSOC_TYPE

Region association types

**Primary key:** `GEO_ASSOC_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GEO_ASSOC_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |
