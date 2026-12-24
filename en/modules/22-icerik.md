# Content, Websites and Surveys

[← Home](../README.md) · [Türkçe](../../moduller/22-icerik.md) · 63 tables

| Table | Description |
|---|---|
| [`CONTENT`](#content) | Content records (pages, documents, images) |
| [`CONTENT_KEYWORD`](#content_keyword) | Keywords used to search content records |
| [`CONTENT_TYPE_ATTR`](#content_type_attr) | Attributes of content types |
| [`CONTENT_TYPE`](#content_type) | Content types |
| [`CONTENT_ROLE`](#content_role) | Parties of content records and their roles |
| [`CONTENT_ATTRIBUTE`](#content_attribute) | Attributes of content records |
| [`CONTENT_APPROVAL`](#content_approval) | Content approvals |
| [`CONTENT_ASSOC`](#content_assoc) | Associations between contents |
| [`CONTENT_ASSOC_PREDICATE`](#content_assoc_predicate) | Predicates of content associations |
| [`CONTENT_META_DATA`](#content_meta_data) | Metadata of content |
| [`CONTENT_OPERATION`](#content_operation) | Content operations |
| [`CONTENT_PURPOSE`](#content_purpose) | Purpose of content |
| [`CONTENT_PURPOSE_TYPE`](#content_purpose_type) | Content purpose types |
| [`CONTENT_PURPOSE_OPERATION`](#content_purpose_operation) | Operations allowed by content purpose |
| [`CONTENT_REVISION`](#content_revision) | Content revisions |
| [`CONTENT_REVISION_ITEM`](#content_revision_item) | Contents changed in a revision |
| [`CONTENT_SEARCH_CONSTRAINT`](#content_search_constraint) | Filters used in content searches |
| [`CONTENT_SEARCH_RESULT`](#content_search_result) | Content searches made |
| [`DATA_RESOURCE`](#data_resource) | Data behind content (text, file, link) |
| [`DATA_RESOURCE_TYPE_ATTR`](#data_resource_type_attr) | Attributes of data resource types |
| [`DATA_RESOURCE_TYPE`](#data_resource_type) | Data resource types |
| [`DATA_RESOURCE_ROLE`](#data_resource_role) | Parties of data resource records and their roles |
| [`DATA_RESOURCE_ATTRIBUTE`](#data_resource_attribute) | Attributes of data resource records |
| [`AUDIO_DATA_RESOURCE`](#audio_data_resource) | Audio data |
| [`IMAGE_DATA_RESOURCE`](#image_data_resource) | Image data |
| [`VIDEO_DATA_RESOURCE`](#video_data_resource) | Video data |
| [`OTHER_DATA_RESOURCE`](#other_data_resource) | Other binary data |
| [`ELECTRONIC_TEXT`](#electronic_text) | Text data |
| [`DATA_RESOURCE_META_DATA`](#data_resource_meta_data) | Metadata of data resources |
| [`DATA_RESOURCE_PURPOSE`](#data_resource_purpose) | Purpose of data resources |
| [`DATA_CATEGORY`](#data_category) | Data categories |
| [`DATA_TEMPLATE_TYPE`](#data_template_type) | Data template types |
| [`CHARACTER_SET`](#character_set) | Character sets |
| [`FILE_EXTENSION`](#file_extension) | File extensions |
| [`MIME_TYPE`](#mime_type) | MIME types |
| [`MIME_TYPE_HTML_TEMPLATE`](#mime_type_html_template) | HTML template of a MIME type |
| [`META_DATA_PREDICATE`](#meta_data_predicate) | Metadata predicates |
| [`DOCUMENT`](#document) | Documents |
| [`DOCUMENT_TYPE_ATTR`](#document_type_attr) | Attributes of document types |
| [`DOCUMENT_TYPE`](#document_type) | Document types |
| [`DOCUMENT_ATTRIBUTE`](#document_attribute) | Attributes of document records |
| [`WEB_PREFERENCE_TYPE`](#web_preference_type) | Web preference types |
| [`WEB_USER_PREFERENCE`](#web_user_preference) | Web preferences of visitors |
| [`SURVEY`](#survey) | Surveys |
| [`SURVEY_APPL_TYPE`](#survey_appl_type) | Survey application types |
| [`SURVEY_MULTI_RESP`](#survey_multi_resp) | Multi-response groups |
| [`SURVEY_MULTI_RESP_COLUMN`](#survey_multi_resp_column) | Multi-response columns |
| [`SURVEY_PAGE`](#survey_page) | Survey pages |
| [`SURVEY_QUESTION`](#survey_question) | Survey questions |
| [`SURVEY_QUESTION_TYPE`](#survey_question_type) | Survey question types |
| [`SURVEY_QUESTION_APPL`](#survey_question_appl) | Questions used in a survey |
| [`SURVEY_QUESTION_CATEGORY`](#survey_question_category) | Question categories |
| [`SURVEY_QUESTION_OPTION`](#survey_question_option) | Question options |
| [`SURVEY_RESPONSE`](#survey_response) | Survey responses |
| [`SURVEY_RESPONSE_ANSWER`](#survey_response_answer) | Answers to questions |
| [`SURVEY_TRIGGER`](#survey_trigger) | When a survey is shown |
| [`WEB_SITE_CONTENT`](#web_site_content) | Content of a website |
| [`WEB_SITE_PATH_ALIAS`](#web_site_path_alias) | Path aliases of a website |
| [`WEB_SITE_PUBLISH_POINT`](#web_site_publish_point) | Publishing details of a website |
| [`WEB_ANALYTICS_CONFIG`](#web_analytics_config) | Web analytics settings |
| [`WEB_ANALYTICS_TYPE`](#web_analytics_type) | Web analytics types |
| [`WEB_SITE_ROLE`](#web_site_role) | People responsible for a website and their roles |
| [`CONTENT_ASSOC_TYPE`](#content_assoc_type) | Content association types |

## CONTENT

Content records (pages, documents, images)

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `CONTENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTENT_ID` | varchar | 20 | Record ID (primary key) |
| `CONTENT_TYPE_ID` | varchar | 20 | Content type |
| `OWNER_CONTENT_ID` | varchar | 20 | Owner content |
| `DATA_RESOURCE_ID` | varchar | 20 | Data resource |
| `DATA_SOURCE_ID` | varchar | 20 | Data source |
| `STATUS_ID` | varchar | 20 | Status code |
| `SERVICE_NAME` | varchar | 255 | Service name |
| `CUSTOM_METHOD_ID` | varchar | 20 | Custom method |
| `CONTENT_NAME` | varchar | 255 | Content name |
| `DESCRIPTION` | varchar | 255 | Description |
| `LOCALE_STRING` | varchar | 10 | Locale |
| `MIME_TYPE_ID` | varchar | 255 | Mime type |
| `CHARACTER_SET_ID` | varchar | 60 | Character set |
| `CREATED_DATE` | timestamptz |  | Creation date |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Created by user |
| `LAST_MODIFIED_DATE` | timestamptz |  | Last modified date |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Last modified by user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONTENT_TYPE_ID` | [`CONTENT_TYPE`](#content_type) | matches CONTENT_TYPE_ID |
| `DATA_RESOURCE_ID` | [`DATA_RESOURCE`](#data_resource) | matches DATA_RESOURCE_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `CUSTOM_METHOD_ID` | [`CUSTOM_METHOD`](23-ortak.md#custom_method) | matches CUSTOM_METHOD_ID |
| `MIME_TYPE_ID` | [`MIME_TYPE`](#mime_type) | matches MIME_TYPE_ID |
| `CHARACTER_SET_ID` | [`CHARACTER_SET`](#character_set) | matches CHARACTER_SET_ID |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |
| `LAST_MODIFIED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |
| `DATA_SOURCE_ID` | [`DATA_SOURCE`](23-ortak.md#data_source) | matches DATA_SOURCE_ID |

## CONTENT_KEYWORD

Keywords used to search content records

**Primary key:** `CONTENT_ID + KEYWORD`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTENT_ID` | varchar | 20 | Content |
| `KEYWORD` | varchar | 60 | Keyword |
| `RELEVANCY_WEIGHT` | numeric | 20,0 | Relevancy weight |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONTENT_ID` | [`CONTENT`](#content) | matches CONTENT_ID |

## CONTENT_TYPE_ATTR

Attributes of content types

**Primary key:** `CONTENT_TYPE_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTENT_TYPE_ID` | varchar | 20 | Content type |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONTENT_TYPE_ID` | [`CONTENT_TYPE`](#content_type) | matches CONTENT_TYPE_ID |

## CONTENT_TYPE

Content types

**Primary key:** `CONTENT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTENT_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## CONTENT_ROLE

Parties of content records and their roles

**Primary key:** `CONTENT_ID + PARTY_ID + ROLE_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTENT_ID` | varchar | 20 | Content |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONTENT_ID` | [`CONTENT`](#content) | matches CONTENT_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |

## CONTENT_ATTRIBUTE

Attributes of content records

**Primary key:** `CONTENT_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTENT_ID` | varchar | 20 | Content |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |
| `ATTR_DESCRIPTION` | varchar | 255 | Attribute description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONTENT_ID` | [`CONTENT`](#content) | matches CONTENT_ID |

## CONTENT_APPROVAL

Content approvals

**Primary key:** `CONTENT_APPROVAL_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTENT_APPROVAL_ID` | varchar | 20 | Record ID (primary key) |
| `CONTENT_ID` | varchar | 20 | Content |
| `CONTENT_REVISION_SEQ_ID` | varchar | 20 | Revision number |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `APPROVAL_STATUS_ID` | varchar | 20 | Approval status |
| `APPROVAL_DATE` | timestamptz |  | Approval date |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |
| `COMMENTS` | varchar | 255 | Comments |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONTENT_ID` | [`CONTENT`](#content) | matches CONTENT_ID |
| `CONTENT_REVISION_SEQ_ID` | [`CONTENT_REVISION`](#content_revision) | CONTENT_ID, CONTENT_REVISION_SEQ_ID match together |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `APPROVAL_STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |

## CONTENT_ASSOC

Associations between contents

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `CONTENT_ID + CONTENT_ID_TO + CONTENT_ASSOC_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTENT_ID` | varchar | 20 | Content |
| `CONTENT_ID_TO` | varchar | 20 | Associated content |
| `CONTENT_ASSOC_TYPE_ID` | varchar | 20 | Content assoc type |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `DATA_SOURCE_ID` | varchar | 20 | Data source |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |
| `MAP_KEY` | varchar | 100 | Map key |
| `CREATED_DATE` | timestamptz |  | Creation date |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Created by user |
| `LAST_MODIFIED_DATE` | timestamptz |  | Last modified date |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Last modified by user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONTENT_ID` | [`CONTENT`](#content) | matches CONTENT_ID |
| `CONTENT_ID_TO` | [`CONTENT`](#content) | matches CONTENT_ID |
| `CONTENT_ASSOC_TYPE_ID` | [`CONTENT_ASSOC_TYPE`](#content_assoc_type) | matches CONTENT_ASSOC_TYPE_ID |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |
| `LAST_MODIFIED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |
| `DATA_SOURCE_ID` | [`DATA_SOURCE`](23-ortak.md#data_source) | matches DATA_SOURCE_ID |

## CONTENT_ASSOC_PREDICATE

Predicates of content associations

**Primary key:** `CONTENT_ASSOC_PREDICATE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTENT_ASSOC_PREDICATE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## CONTENT_META_DATA

Metadata of content

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `CONTENT_ID + META_DATA_PREDICATE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTENT_ID` | varchar | 20 | Content |
| `META_DATA_VALUE` | varchar | 255 | Meta data value |
| `DATA_SOURCE_ID` | varchar | 20 | Data source |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONTENT_ID` | [`CONTENT`](#content) | matches CONTENT_ID |
| `DATA_SOURCE_ID` | [`DATA_SOURCE`](23-ortak.md#data_source) | matches DATA_SOURCE_ID |

## CONTENT_OPERATION

Content operations

**Primary key:** `CONTENT_OPERATION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTENT_OPERATION_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## CONTENT_PURPOSE

Purpose of content

**Primary key:** `CONTENT_ID + CONTENT_PURPOSE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTENT_ID` | varchar | 20 | Content |
| `CONTENT_PURPOSE_TYPE_ID` | varchar | 20 | Content purpose type |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONTENT_ID` | [`CONTENT`](#content) | matches CONTENT_ID |
| `CONTENT_PURPOSE_TYPE_ID` | [`CONTENT_PURPOSE_TYPE`](#content_purpose_type) | matches CONTENT_PURPOSE_TYPE_ID |

## CONTENT_PURPOSE_TYPE

Content purpose types

**Primary key:** `CONTENT_PURPOSE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTENT_PURPOSE_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## CONTENT_PURPOSE_OPERATION

Operations allowed by content purpose

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `CONTENT_PURPOSE_TYPE_ID + CONTENT_OPERATION_ID + ROLE_TYPE_ID + STATUS_ID + PRIVILEGE_ENUM_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTENT_PURPOSE_TYPE_ID` | varchar | 20 | Content purpose type |
| `CONTENT_OPERATION_ID` | varchar | 20 | Content operation |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `STATUS_ID` | varchar | 20 | Status code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONTENT_PURPOSE_TYPE_ID` | [`CONTENT_PURPOSE_TYPE`](#content_purpose_type) | matches CONTENT_PURPOSE_TYPE_ID |
| `CONTENT_OPERATION_ID` | [`CONTENT_OPERATION`](#content_operation) | matches CONTENT_OPERATION_ID |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |

## CONTENT_REVISION

Content revisions

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `CONTENT_ID + CONTENT_REVISION_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTENT_ID` | varchar | 20 | Content |
| `CONTENT_REVISION_SEQ_ID` | varchar | 20 | Revision number |
| `COMMENTS` | varchar | 255 | Comments |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONTENT_ID` | [`CONTENT`](#content) | matches CONTENT_ID |

## CONTENT_REVISION_ITEM

Contents changed in a revision

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `CONTENT_ID + CONTENT_REVISION_SEQ_ID + ITEM_CONTENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTENT_ID` | varchar | 20 | Content |
| `CONTENT_REVISION_SEQ_ID` | varchar | 20 | Revision number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONTENT_REVISION_SEQ_ID` | [`CONTENT_REVISION`](#content_revision) | CONTENT_ID, CONTENT_REVISION_SEQ_ID match together |

## CONTENT_SEARCH_CONSTRAINT

Filters used in content searches

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `CONTENT_SEARCH_RESULT_ID + CONSTRAINT_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTENT_SEARCH_RESULT_ID` | varchar | 20 | Content search result |
| `CONSTRAINT_SEQ_ID` | varchar | 20 | Constraint number |
| `CONSTRAINT_NAME` | varchar | 255 | Constraint name |
| `INFO_STRING` | varchar | 255 | Contact text (address, phone or e-mail) |
| `INCLUDE_SUB_CATEGORIES` | char | 1 | Subcategories included? (`Y`, `N`) |
| `IS_AND` | char | 1 | All conditions required? (`Y`, `N`) |
| `LOW_VALUE` | varchar | 60 | Low value |
| `HIGH_VALUE` | varchar | 60 | High value |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONTENT_SEARCH_RESULT_ID` | [`CONTENT_SEARCH_RESULT`](#content_search_result) | matches CONTENT_SEARCH_RESULT_ID |

## CONTENT_SEARCH_RESULT

Content searches made

**Primary key:** `CONTENT_SEARCH_RESULT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTENT_SEARCH_RESULT_ID` | varchar | 20 | Record ID (primary key) |
| `VISIT_ID` | varchar | 20 | Visit |
| `ORDER_BY_NAME` | varchar | 255 | Sort field |
| `IS_ASCENDING` | char | 1 | Ascending? (`Y`, `N`) |
| `NUM_RESULTS` | numeric | 20,0 | Number of results |
| `SECONDS_TOTAL` | float8 |  | Elapsed seconds |
| `SEARCH_DATE` | timestamptz |  | Search date |

## DATA_RESOURCE

Data behind content (text, file, link)

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `DATA_RESOURCE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DATA_RESOURCE_ID` | varchar | 20 | Record ID (primary key) |
| `DATA_RESOURCE_TYPE_ID` | varchar | 20 | Data resource type |
| `DATA_TEMPLATE_TYPE_ID` | varchar | 20 | Data template type |
| `DATA_CATEGORY_ID` | varchar | 20 | Data category |
| `DATA_SOURCE_ID` | varchar | 20 | Data source |
| `STATUS_ID` | varchar | 20 | Status code |
| `DATA_RESOURCE_NAME` | varchar | 255 | Name of the data resource |
| `LOCALE_STRING` | varchar | 10 | Locale |
| `MIME_TYPE_ID` | varchar | 255 | Mime type |
| `CHARACTER_SET_ID` | varchar | 60 | Character set |
| `OBJECT_INFO` | varchar | 255 | File path or address |
| `SURVEY_ID` | varchar | 20 | Survey |
| `SURVEY_RESPONSE_ID` | varchar | 20 | Survey response |
| `IS_PUBLIC` | char | 1 | Public? (`Y`, `N`) |
| `CREATED_DATE` | timestamptz |  | Creation date |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Created by user |
| `LAST_MODIFIED_DATE` | timestamptz |  | Last modified date |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Last modified by user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `DATA_RESOURCE_TYPE_ID` | [`DATA_RESOURCE_TYPE`](#data_resource_type) | matches DATA_RESOURCE_TYPE_ID |
| `DATA_TEMPLATE_TYPE_ID` | [`DATA_TEMPLATE_TYPE`](#data_template_type) | matches DATA_TEMPLATE_TYPE_ID |
| `DATA_CATEGORY_ID` | [`DATA_CATEGORY`](#data_category) | matches DATA_CATEGORY_ID |
| `DATA_SOURCE_ID` | [`DATA_SOURCE`](23-ortak.md#data_source) | matches DATA_SOURCE_ID |
| `MIME_TYPE_ID` | [`MIME_TYPE`](#mime_type) | matches MIME_TYPE_ID |
| `CHARACTER_SET_ID` | [`CHARACTER_SET`](#character_set) | matches CHARACTER_SET_ID |
| `CREATED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |
| `LAST_MODIFIED_BY_USER_LOGIN` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |
| `SURVEY_ID` | [`SURVEY`](#survey) | matches SURVEY_ID |
| `SURVEY_RESPONSE_ID` | [`SURVEY_RESPONSE`](#survey_response) | matches SURVEY_RESPONSE_ID |

## DATA_RESOURCE_TYPE_ATTR

Attributes of data resource types

**Primary key:** `DATA_RESOURCE_TYPE_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DATA_RESOURCE_TYPE_ID` | varchar | 20 | Data resource type |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DATA_RESOURCE_TYPE_ID` | [`DATA_RESOURCE_TYPE`](#data_resource_type) | matches DATA_RESOURCE_TYPE_ID |

## DATA_RESOURCE_TYPE

Data resource types

**Primary key:** `DATA_RESOURCE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DATA_RESOURCE_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## DATA_RESOURCE_ROLE

Parties of data resource records and their roles

**Primary key:** `DATA_RESOURCE_ID + PARTY_ID + ROLE_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DATA_RESOURCE_ID` | varchar | 20 | Data resource |
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DATA_RESOURCE_ID` | [`DATA_RESOURCE`](#data_resource) | matches DATA_RESOURCE_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |

## DATA_RESOURCE_ATTRIBUTE

Attributes of data resource records

**Primary key:** `DATA_RESOURCE_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DATA_RESOURCE_ID` | varchar | 20 | Data resource |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |
| `ATTR_DESCRIPTION` | varchar | 255 | Attribute description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DATA_RESOURCE_ID` | [`DATA_RESOURCE`](#data_resource) | matches DATA_RESOURCE_ID |

## AUDIO_DATA_RESOURCE

Audio data

**Primary key:** `DATA_RESOURCE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DATA_RESOURCE_ID` | varchar | 20 | Data resource |
| `AUDIO_DATA` | bytea |  | Audio data |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DATA_RESOURCE_ID` | [`DATA_RESOURCE`](#data_resource) | matches DATA_RESOURCE_ID |

## IMAGE_DATA_RESOURCE

Image data

**Primary key:** `DATA_RESOURCE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DATA_RESOURCE_ID` | varchar | 20 | Data resource |
| `IMAGE_DATA` | bytea |  | Image data |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DATA_RESOURCE_ID` | [`DATA_RESOURCE`](#data_resource) | matches DATA_RESOURCE_ID |

## VIDEO_DATA_RESOURCE

Video data

**Primary key:** `DATA_RESOURCE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DATA_RESOURCE_ID` | varchar | 20 | Data resource |
| `VIDEO_DATA` | bytea |  | Video data |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DATA_RESOURCE_ID` | [`DATA_RESOURCE`](#data_resource) | matches DATA_RESOURCE_ID |

## OTHER_DATA_RESOURCE

Other binary data

**Primary key:** `DATA_RESOURCE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DATA_RESOURCE_ID` | varchar | 20 | Data resource |
| `DATA_RESOURCE_CONTENT` | bytea |  | Binary data |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DATA_RESOURCE_ID` | [`DATA_RESOURCE`](#data_resource) | matches DATA_RESOURCE_ID |

## ELECTRONIC_TEXT

Text data

**Primary key:** `DATA_RESOURCE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DATA_RESOURCE_ID` | varchar | 20 | Data resource |
| `TEXT_DATA` | text |  | Text data |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DATA_RESOURCE_ID` | [`DATA_RESOURCE`](#data_resource) | matches DATA_RESOURCE_ID |

## DATA_RESOURCE_META_DATA

Metadata of data resources

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `DATA_RESOURCE_ID + META_DATA_PREDICATE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DATA_RESOURCE_ID` | varchar | 20 | Data resource |
| `META_DATA_VALUE` | varchar | 255 | Meta data value |
| `DATA_SOURCE_ID` | varchar | 20 | Data source |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DATA_RESOURCE_ID` | [`DATA_RESOURCE`](#data_resource) | matches DATA_RESOURCE_ID |
| `DATA_SOURCE_ID` | [`DATA_SOURCE`](23-ortak.md#data_source) | matches DATA_SOURCE_ID |

## DATA_RESOURCE_PURPOSE

Purpose of data resources

**Primary key:** `DATA_RESOURCE_ID + CONTENT_PURPOSE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DATA_RESOURCE_ID` | varchar | 20 | Data resource |
| `CONTENT_PURPOSE_TYPE_ID` | varchar | 20 | Content purpose type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DATA_RESOURCE_ID` | [`DATA_RESOURCE`](#data_resource) | matches DATA_RESOURCE_ID |
| `CONTENT_PURPOSE_TYPE_ID` | [`CONTENT_PURPOSE_TYPE`](#content_purpose_type) | matches CONTENT_PURPOSE_TYPE_ID |

## DATA_CATEGORY

Data categories

**Primary key:** `DATA_CATEGORY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DATA_CATEGORY_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_CATEGORY_ID` | varchar | 20 | Parent category |
| `CATEGORY_NAME` | varchar | 100 | Category name |

## DATA_TEMPLATE_TYPE

Data template types

**Primary key:** `DATA_TEMPLATE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DATA_TEMPLATE_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |
| `EXTENSION` | varchar | 60 | Extension |

## CHARACTER_SET

Character sets

**Primary key:** `CHARACTER_SET_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CHARACTER_SET_ID` | varchar | 60 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## FILE_EXTENSION

File extensions

**Primary key:** `FILE_EXTENSION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FILE_EXTENSION_ID` | varchar | 60 | Record ID (primary key) |
| `MIME_TYPE_ID` | varchar | 255 | Mime type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `MIME_TYPE_ID` | [`MIME_TYPE`](#mime_type) | matches MIME_TYPE_ID |

## MIME_TYPE

MIME types

**Primary key:** `MIME_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `MIME_TYPE_ID` | varchar | 255 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## MIME_TYPE_HTML_TEMPLATE

HTML template of a MIME type

**Primary key:** `MIME_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `MIME_TYPE_ID` | varchar | 255 | Mime type |
| `TEMPLATE_LOCATION` | varchar | 255 | Template location |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `MIME_TYPE_ID` | [`MIME_TYPE`](#mime_type) | matches MIME_TYPE_ID |

## META_DATA_PREDICATE

Metadata predicates

**Primary key:** `META_DATA_PREDICATE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `META_DATA_PREDICATE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## DOCUMENT

Documents

**Primary key:** `DOCUMENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DOCUMENT_ID` | varchar | 20 | Record ID (primary key) |
| `DOCUMENT_TYPE_ID` | varchar | 20 | Party qual type |
| `DATE_CREATED` | timestamptz |  | Creation date |
| `COMMENTS` | varchar | 255 | Comments |
| `DOCUMENT_LOCATION` | varchar | 255 | Document location |
| `DOCUMENT_TEXT` | varchar | 255 | Document text |
| `IMAGE_DATA` | bytea |  | Image data |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DOCUMENT_TYPE_ID` | [`DOCUMENT_TYPE`](#document_type) | matches DOCUMENT_TYPE_ID |

## DOCUMENT_TYPE_ATTR

Attributes of document types

**Primary key:** `DOCUMENT_TYPE_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DOCUMENT_TYPE_ID` | varchar | 20 | Party qual type |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DOCUMENT_TYPE_ID` | [`DOCUMENT_TYPE`](#document_type) | matches DOCUMENT_TYPE_ID |

## DOCUMENT_TYPE

Document types

**Primary key:** `DOCUMENT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DOCUMENT_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## DOCUMENT_ATTRIBUTE

Attributes of document records

**Primary key:** `DOCUMENT_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DOCUMENT_ID` | varchar | 20 | Document |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |
| `ATTR_DESCRIPTION` | varchar | 255 | Attribute description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DOCUMENT_ID` | [`DOCUMENT`](#document) | matches DOCUMENT_ID |

## WEB_PREFERENCE_TYPE

Web preference types

**Primary key:** `WEB_PREFERENCE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WEB_PREFERENCE_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## WEB_USER_PREFERENCE

Web preferences of visitors

**Primary key:** `USER_LOGIN_ID + PARTY_ID + VISIT_ID + WEB_PREFERENCE_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `USER_LOGIN_ID` | varchar | 255 | User login |
| `PARTY_ID` | varchar | 20 | Party |
| `VISIT_ID` | varchar | 20 | Visit |
| `WEB_PREFERENCE_TYPE_ID` | varchar | 20 | Web preference type |
| `WEB_PREFERENCE_VALUE` | varchar | 255 | Web preference value |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WEB_PREFERENCE_TYPE_ID` | [`WEB_PREFERENCE_TYPE`](#web_preference_type) | matches WEB_PREFERENCE_TYPE_ID |
| `USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |

## SURVEY

Surveys

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `SURVEY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SURVEY_ID` | varchar | 20 | Record ID (primary key) |
| `SURVEY_NAME` | varchar | 100 | Survey name |
| `DESCRIPTION` | varchar | 255 | Description |
| `COMMENTS` | varchar | 255 | Comments |
| `IS_ANONYMOUS` | char | 1 | Anonymous? (`Y`, `N`) |
| `ALLOW_MULTIPLE` | char | 1 | Multiple responses allowed? (`Y`, `N`) |
| `ALLOW_UPDATE` | char | 1 | Responses can be changed? (`Y`, `N`) |

## SURVEY_APPL_TYPE

Survey application types

**Primary key:** `SURVEY_APPL_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SURVEY_APPL_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## SURVEY_MULTI_RESP

Multi-response groups

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `SURVEY_ID + SURVEY_MULTI_RESP_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SURVEY_ID` | varchar | 20 | Survey |
| `SURVEY_MULTI_RESP_ID` | varchar | 20 | Response group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SURVEY_ID` | [`SURVEY`](#survey) | matches SURVEY_ID |

## SURVEY_MULTI_RESP_COLUMN

Multi-response columns

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `SURVEY_ID + SURVEY_MULTI_RESP_ID + SURVEY_MULTI_RESP_COL_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SURVEY_ID` | varchar | 20 | Survey |
| `SURVEY_MULTI_RESP_ID` | varchar | 20 | Response group |
| `SURVEY_MULTI_RESP_COL_ID` | varchar | 20 | Response column |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SURVEY_MULTI_RESP_ID` | [`SURVEY_MULTI_RESP`](#survey_multi_resp) | SURVEY_ID, SURVEY_MULTI_RESP_ID match together |

## SURVEY_PAGE

Survey pages

**Primary key:** `SURVEY_ID + SURVEY_PAGE_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SURVEY_ID` | varchar | 20 | Survey |
| `SURVEY_PAGE_SEQ_ID` | varchar | 20 | Page number |
| `PAGE_NAME` | varchar | 100 | Page name |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SURVEY_ID` | [`SURVEY`](#survey) | matches SURVEY_ID |

## SURVEY_QUESTION

Survey questions

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `SURVEY_QUESTION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SURVEY_QUESTION_ID` | varchar | 20 | Record ID (primary key) |
| `SURVEY_QUESTION_CATEGORY_ID` | varchar | 20 | Survey question category |
| `SURVEY_QUESTION_TYPE_ID` | varchar | 20 | Survey question type |
| `DESCRIPTION` | varchar | 255 | Description |
| `QUESTION` | text |  | Question |
| `HINT` | text |  | Hint |
| `ENUM_TYPE_ID` | varchar | 20 | Enumeration type |
| `GEO_ID` | varchar | 20 | Region |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SURVEY_QUESTION_TYPE_ID` | [`SURVEY_QUESTION_TYPE`](#survey_question_type) | matches SURVEY_QUESTION_TYPE_ID |
| `SURVEY_QUESTION_CATEGORY_ID` | [`SURVEY_QUESTION_CATEGORY`](#survey_question_category) | matches SURVEY_QUESTION_CATEGORY_ID |
| `GEO_ID` | [`GEO`](23-ortak.md#geo) | matches GEO_ID |

## SURVEY_QUESTION_TYPE

Survey question types

**Primary key:** `SURVEY_QUESTION_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SURVEY_QUESTION_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## SURVEY_QUESTION_APPL

Questions used in a survey

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `SURVEY_ID + SURVEY_QUESTION_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SURVEY_ID` | varchar | 20 | Survey |
| `SURVEY_QUESTION_ID` | varchar | 20 | Survey question |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `SURVEY_PAGE_SEQ_ID` | varchar | 20 | Page number |
| `SURVEY_MULTI_RESP_ID` | varchar | 20 | Response group |
| `SURVEY_MULTI_RESP_COL_ID` | varchar | 20 | Response column |
| `REQUIRED_FIELD` | char | 1 | Mandatory? (`Y`, `N`) |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SURVEY_ID` | [`SURVEY`](#survey) | matches SURVEY_ID |
| `SURVEY_QUESTION_ID` | [`SURVEY_QUESTION`](#survey_question) | matches SURVEY_QUESTION_ID |
| `SURVEY_PAGE_SEQ_ID` | [`SURVEY_PAGE`](#survey_page) | SURVEY_ID, SURVEY_PAGE_SEQ_ID match together |
| `SURVEY_MULTI_RESP_ID` | [`SURVEY_MULTI_RESP`](#survey_multi_resp) | SURVEY_ID, SURVEY_MULTI_RESP_ID match together |
| `SURVEY_MULTI_RESP_COL_ID` | [`SURVEY_MULTI_RESP_COLUMN`](#survey_multi_resp_column) | SURVEY_ID, SURVEY_MULTI_RESP_ID, SURVEY_MULTI_RESP_COL_ID match together |

## SURVEY_QUESTION_CATEGORY

Question categories

**Primary key:** `SURVEY_QUESTION_CATEGORY_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SURVEY_QUESTION_CATEGORY_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_CATEGORY_ID` | varchar | 20 | Parent category |
| `DESCRIPTION` | varchar | 255 | Description |

## SURVEY_QUESTION_OPTION

Question options

**Primary key:** `SURVEY_QUESTION_ID + SURVEY_OPTION_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SURVEY_QUESTION_ID` | varchar | 20 | Survey question |
| `SURVEY_OPTION_SEQ_ID` | varchar | 20 | Option number |
| `DESCRIPTION` | varchar | 255 | Description |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |
| `AMOUNT_BASE` | numeric | 18,2 | Amount base |
| `AMOUNT_BASE_UOM_ID` | varchar | 20 | Amount base unit |
| `WEIGHT_FACTOR` | float8 |  | Weight factor |
| `DURATION` | numeric | 20,0 | Duration |
| `DURATION_UOM_ID` | varchar | 20 | Duration unit |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SURVEY_QUESTION_ID` | [`SURVEY_QUESTION`](#survey_question) | matches SURVEY_QUESTION_ID |

## SURVEY_RESPONSE

Survey responses

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `SURVEY_RESPONSE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SURVEY_RESPONSE_ID` | varchar | 20 | Record ID (primary key) |
| `SURVEY_ID` | varchar | 20 | Survey |
| `PARTY_ID` | varchar | 20 | Party |
| `RESPONSE_DATE` | timestamptz |  | Response date |
| `LAST_MODIFIED_DATE` | timestamptz |  | Last modified date |
| `GENERAL_FEEDBACK` | text |  | General feedback |
| `ORDER_ID` | varchar | 20 | Order |
| `ORDER_ITEM_SEQ_ID` | varchar | 20 | Order line number |
| `STATUS_ID` | varchar | 20 | Status code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ORDER_ITEM_SEQ_ID` | [`ORDER_ITEM`](10-siparis.md#order_item) | ORDER_ID, ORDER_ITEM_SEQ_ID match together |
| `ORDER_ID` | [`ORDER_HEADER`](10-siparis.md#order_header) | matches ORDER_ID |
| `SURVEY_ID` | [`SURVEY`](#survey) | matches SURVEY_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |

## SURVEY_RESPONSE_ANSWER

Answers to questions

**Primary key:** `SURVEY_RESPONSE_ID + SURVEY_QUESTION_ID + SURVEY_MULTI_RESP_COL_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SURVEY_RESPONSE_ID` | varchar | 20 | Survey response |
| `SURVEY_QUESTION_ID` | varchar | 20 | Survey question |
| `SURVEY_MULTI_RESP_COL_ID` | varchar | 20 | Response column |
| `SURVEY_MULTI_RESP_ID` | varchar | 20 | Response group |
| `BOOLEAN_RESPONSE` | char | 1 | Yes or no answer |
| `CURRENCY_RESPONSE` | numeric | 18,2 | Amount answer |
| `FLOAT_RESPONSE` | float8 |  | Decimal answer |
| `NUMERIC_RESPONSE` | numeric | 20,0 | Numeric answer |
| `TEXT_RESPONSE` | text |  | Text answer |
| `SURVEY_OPTION_SEQ_ID` | varchar | 20 | Option number |
| `CONTENT_ID` | varchar | 20 | Content |
| `ANSWERED_DATE` | timestamptz |  | Answered date |
| `AMOUNT_BASE` | numeric | 18,2 | Amount base |
| `AMOUNT_BASE_UOM_ID` | varchar | 20 | Amount base unit |
| `WEIGHT_FACTOR` | float8 |  | Weight factor |
| `DURATION` | numeric | 20,0 | Duration |
| `DURATION_UOM_ID` | varchar | 20 | Duration unit |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SURVEY_RESPONSE_ID` | [`SURVEY_RESPONSE`](#survey_response) | matches SURVEY_RESPONSE_ID |
| `SURVEY_QUESTION_ID` | [`SURVEY_QUESTION`](#survey_question) | matches SURVEY_QUESTION_ID |
| `SURVEY_OPTION_SEQ_ID` | [`SURVEY_QUESTION_OPTION`](#survey_question_option) | SURVEY_QUESTION_ID, SURVEY_OPTION_SEQ_ID match together |
| `CONTENT_ID` | [`CONTENT`](#content) | matches CONTENT_ID |

## SURVEY_TRIGGER

When a survey is shown

**Primary key:** `SURVEY_ID + SURVEY_APPL_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SURVEY_ID` | varchar | 20 | Survey |
| `SURVEY_APPL_TYPE_ID` | varchar | 20 | Survey appl type |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SURVEY_ID` | [`SURVEY`](#survey) | matches SURVEY_ID |
| `SURVEY_APPL_TYPE_ID` | [`SURVEY_APPL_TYPE`](#survey_appl_type) | matches SURVEY_APPL_TYPE_ID |

## WEB_SITE_CONTENT

Content of a website

**Primary key:** `WEB_SITE_ID + CONTENT_ID + WEB_SITE_CONTENT_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WEB_SITE_ID` | varchar | 20 | Website |
| `CONTENT_ID` | varchar | 20 | Content |
| `WEB_SITE_CONTENT_TYPE_ID` | varchar | 20 | Website content type |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WEB_SITE_ID` | [`WEB_SITE`](24-sistem.md#web_site) | matches WEB_SITE_ID |
| `CONTENT_ID` | [`CONTENT`](#content) | matches CONTENT_ID |
| `WEB_SITE_CONTENT_TYPE_ID` | [`WEB_SITE_CONTENT_TYPE`](24-sistem.md#web_site_content_type) | matches WEB_SITE_CONTENT_TYPE_ID |

## WEB_SITE_PATH_ALIAS

Path aliases of a website

**Primary key:** `WEB_SITE_ID + PATH_ALIAS + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WEB_SITE_ID` | varchar | 20 | Website |
| `PATH_ALIAS` | varchar | 255 | Path alias |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `ALIAS_TO` | varchar | 255 | Target path |
| `CONTENT_ID` | varchar | 20 | Content |
| `MAP_KEY` | varchar | 100 | Map key |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WEB_SITE_ID` | [`WEB_SITE`](24-sistem.md#web_site) | matches WEB_SITE_ID |
| `CONTENT_ID` | [`CONTENT`](#content) | matches CONTENT_ID |

## WEB_SITE_PUBLISH_POINT

Publishing details of a website

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `CONTENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTENT_ID` | varchar | 20 | Content |
| `TEMPLATE_TITLE` | varchar | 255 | Template title |
| `STYLE_SHEET_FILE` | varchar | 255 | Style sheet file |
| `LOGO` | varchar | 255 | Logo |
| `CONTENT_DEPT` | varchar | 20 | Department |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CONTENT_ID` | [`CONTENT`](#content) | matches CONTENT_ID |

## WEB_ANALYTICS_CONFIG

Web analytics settings

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `WEB_SITE_ID + WEB_ANALYTICS_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WEB_SITE_ID` | varchar | 20 | Website |
| `WEB_ANALYTICS_TYPE_ID` | varchar | 20 | Web analytics type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WEB_ANALYTICS_TYPE_ID` | [`WEB_ANALYTICS_TYPE`](#web_analytics_type) | matches WEB_ANALYTICS_TYPE_ID |
| `WEB_SITE_ID` | [`WEB_SITE`](24-sistem.md#web_site) | matches WEB_SITE_ID |

## WEB_ANALYTICS_TYPE

Web analytics types

**Primary key:** `WEB_ANALYTICS_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WEB_ANALYTICS_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## WEB_SITE_ROLE

People responsible for a website and their roles

**Primary key:** `PARTY_ID + ROLE_TYPE_ID + WEB_SITE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PARTY_ID` | varchar | 20 | Party |
| `ROLE_TYPE_ID` | varchar | 20 | Role type |
| `WEB_SITE_ID` | varchar | 20 | Website |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`ROLE_TYPE`](01-kisi.md#role_type) | matches ROLE_TYPE_ID |
| `PARTY_ID` | [`PERSON`](01-kisi.md#person) | matches PARTY_ID |
| `PARTY_ID` | [`PARTY_GROUP`](01-kisi.md#party_group) | matches PARTY_ID |
| `ROLE_TYPE_ID` | [`PARTY_ROLE`](01-kisi.md#party_role) | PARTY_ID, ROLE_TYPE_ID match together |
| `WEB_SITE_ID` | [`WEB_SITE`](24-sistem.md#web_site) | matches WEB_SITE_ID |

## CONTENT_ASSOC_TYPE

Content association types

**Primary key:** `CONTENT_ASSOC_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CONTENT_ASSOC_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |
