# System, Users and Access

[← Home](../README.md) · [Türkçe](../../moduller/24-sistem.md) · 57 tables

| Table | Description |
|---|---|
| [`USER_LOGIN`](#user_login) | User accounts |
| [`USER_LOGIN_HISTORY`](#user_login_history) | Login history |
| [`USER_LOGIN_PASSWORD_HISTORY`](#user_login_password_history) | Password change history |
| [`USER_LOGIN_SESSION`](#user_login_session) | Session data of a user |
| [`USER_LOGIN_AUTH_FACTOR`](#user_login_auth_factor) | Two-step verification methods |
| [`USER_LOGIN_AUTH_CHALLENGE`](#user_login_auth_challenge) | Two-step verification challenges |
| [`USER_AUTHENTICATION_EVENT`](#user_authentication_event) | Authentication events |
| [`USER_LOGIN_SECURITY_GROUP`](#user_login_security_group) | Security groups of a user |
| [`SECURITY_GROUP`](#security_group) | Security groups |
| [`SECURITY_GROUP_PERMISSION`](#security_group_permission) | Permissions of a security group |
| [`SECURITY_PERMISSION`](#security_permission) | Permission definitions |
| [`PROTECTED_VIEW`](#protected_view) | Pages protected against excessive requests |
| [`TARPITTED_LOGIN_VIEW`](#tarpitted_login_view) | Pages temporarily blocked for a user |
| [`X509_ISSUER_PROVISION`](#x509_issuer_provision) | Trusted certificate issuers |
| [`JOB_SANDBOX`](#job_sandbox) | Scheduled and background jobs |
| [`JOB_MANAGER_LOCK`](#job_manager_lock) | Job manager locks |
| [`RECURRENCE_INFO`](#recurrence_info) | Recurrence information |
| [`RECURRENCE_RULE`](#recurrence_rule) | Recurrence rules |
| [`RUNTIME_DATA`](#runtime_data) | Data of background jobs |
| [`TEMPORAL_EXPRESSION`](#temporal_expression) | Temporal expressions (recurrence) |
| [`TEMPORAL_EXPRESSION_ASSOC`](#temporal_expression_assoc) | Combined temporal expressions |
| [`SERVICE_SEMAPHORE`](#service_semaphore) | Service semaphores |
| [`JOB_TRACKER`](#job_tracker) | Tracking of jobs over many records |
| [`TRACKED_JOB_RESULT`](#tracked_job_result) | Results of tracked jobs |
| [`SHORTENED_PATH`](#shortened_path) | Shortened paths |
| [`VISIT`](#visit) | Web visits |
| [`VISITOR`](#visitor) | Web visitors |
| [`SERVER_HIT`](#server_hit) | Page requests |
| [`SERVER_HIT_BIN`](#server_hit_bin) | Aggregated page request statistics |
| [`SERVER_HIT_TYPE`](#server_hit_type) | Request types |
| [`USER_AGENT`](#user_agent) | Browser details |
| [`USER_AGENT_TYPE`](#user_agent_type) | User agent types |
| [`BROWSER_TYPE`](#browser_type) | Browser types |
| [`PLATFORM_TYPE`](#platform_type) | Platform types |
| [`PROTOCOL_TYPE`](#protocol_type) | Protocol types |
| [`USER_AGENT_METHOD_TYPE`](#user_agent_method_type) | Request method types |
| [`WEB_SITE`](#web_site) | Websites |
| [`WEB_SITE_CONTENT_TYPE`](#web_site_content_type) | Website content types |
| [`WEB_PAGE`](#web_page) | Web pages |
| [`ENTITY_GROUP`](#entity_group) | Entity groups for synchronization |
| [`ENTITY_GROUP_ENTRY`](#entity_group_entry) | Entities in a group |
| [`ENTITY_SYNC`](#entity_sync) | Data synchronization definitions |
| [`ENTITY_SYNC_HISTORY`](#entity_sync_history) | Data synchronization history |
| [`ENTITY_SYNC_INCLUDE`](#entity_sync_include) | Synchronized entities |
| [`ENTITY_SYNC_INCLUDE_GROUP`](#entity_sync_include_group) | Synchronized entity groups |
| [`ENTITY_SYNC_REMOVE`](#entity_sync_remove) | Records removed by synchronization |
| [`ENTITY_AUDIT_LOG`](#entity_audit_log) | Audit log of field changes |
| [`ENTITY_KEY_STORE`](#entity_key_store) | Encryption key records |
| [`SEQUENCE_VALUE_ITEM`](#sequence_value_item) | Sequences: next record numbers |
| [`JAVA_RESOURCE`](#java_resource) | Java resources |
| [`TENANT`](#tenant) | Tenants in multi-tenant installations |
| [`TENANT_DATA_SOURCE`](#tenant_data_source) | Database connection of a tenant |
| [`TENANT_DOMAIN_NAME`](#tenant_domain_name) | Domain names of a tenant |
| [`COMPONENT`](#component) | Installed components |
| [`TENANT_COMPONENT`](#tenant_component) | Components of a tenant |
| [`CATALINA_SESSION`](#catalina_session) | Web server sessions |
| [`TENANT_KEY_ENCRYPTING_KEY`](#tenant_key_encrypting_key) | Key-encrypting keys of tenants |

## USER_LOGIN

User accounts

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `USER_LOGIN_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `USER_LOGIN_ID` | varchar | 255 | Record ID (primary key) |
| `CURRENT_PASSWORD` | varchar | 255 | Password hash |
| `PASSWORD_HINT` | varchar | 255 | Password hint |
| `IS_SYSTEM` | char | 1 | System user? (`Y`, `N`) |
| `ENABLED` | char | 1 | Active? (`Y`, `N`) |
| `HAS_LOGGED_OUT` | char | 1 | Logged out? (`Y`, `N`) |
| `REQUIRE_PASSWORD_CHANGE` | char | 1 | Password change required? (`Y`, `N`) |
| `LAST_CURRENCY_UOM` | varchar | 20 | Last currency |
| `LAST_LOCALE` | varchar | 10 | Last locale |
| `LAST_TIME_ZONE` | varchar | 60 | Last time zone |
| `DISABLED_DATE_TIME` | timestamptz |  | Date and time disabled |
| `SUCCESSIVE_FAILED_LOGINS` | numeric | 20,0 | Successive failed logins |
| `DISABLED_BY` | varchar | 255 | Disabled by |

## USER_LOGIN_HISTORY

Login history

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `USER_LOGIN_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `USER_LOGIN_ID` | varchar | 255 | User login |
| `FROM_DATE` | timestamptz |  | Start date |
| `VISIT_ID` | varchar | 20 | Visit |
| `THRU_DATE` | timestamptz |  | End date |
| `PASSWORD_USED` | varchar | 255 | Password used (only if enabled in settings) |
| `SUCCESSFUL_LOGIN` | char | 1 | Successful login? (`Y`, `N`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `USER_LOGIN_ID` | [`USER_LOGIN`](#user_login) | matches USER_LOGIN_ID |

## USER_LOGIN_PASSWORD_HISTORY

Password change history

**Primary key:** `USER_LOGIN_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `USER_LOGIN_ID` | varchar | 255 | User login |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `CURRENT_PASSWORD` | varchar | 255 | Password hash |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `USER_LOGIN_ID` | [`USER_LOGIN`](#user_login) | matches USER_LOGIN_ID |

## USER_LOGIN_SESSION

Session data of a user

**Primary key:** `USER_LOGIN_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `USER_LOGIN_ID` | varchar | 255 | User login |
| `SAVED_DATE` | timestamptz |  | Date and time saved |
| `SESSION_DATA` | text |  | Session data |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `USER_LOGIN_ID` | [`USER_LOGIN`](#user_login) | matches USER_LOGIN_ID |

## USER_LOGIN_AUTH_FACTOR

Two-step verification methods

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `FACTOR_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FACTOR_ID` | varchar | 20 | Record ID (primary key) |
| `USER_LOGIN_ID` | varchar | 255 | User login |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `USER_LOGIN_ID` | [`USER_LOGIN`](#user_login) | matches USER_LOGIN_ID |

## USER_LOGIN_AUTH_CHALLENGE

Two-step verification challenges

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `CHALLENGE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CHALLENGE_ID` | varchar | 20 | Record ID (primary key) |
| `USER_LOGIN_ID` | varchar | 255 | User login |
| `ATTEMPT_COUNT` | numeric | 20,0 | Attempt count |
| `CREATED_DATE` | timestamptz |  | Creation date |
| `EXPIRES_DATE` | timestamptz |  | Expiry date and time |
| `VERIFIED_DATE` | timestamptz |  | Date and time verified |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `USER_LOGIN_ID` | [`USER_LOGIN`](#user_login) | matches USER_LOGIN_ID |

## USER_AUTHENTICATION_EVENT

Authentication events

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AUTHENTICATION_EVENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AUTHENTICATION_EVENT_ID` | varchar | 20 | Record ID (primary key) |
| `USER_LOGIN_ID` | varchar | 255 | User login |
| `EVENT_TYPE` | varchar | 60 | Event type |
| `EVENT_REASON` | varchar | 255 | Event reason |
| `EVENT_DATE` | timestamptz |  | Event date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `USER_LOGIN_ID` | [`USER_LOGIN`](#user_login) | matches USER_LOGIN_ID |

## USER_LOGIN_SECURITY_GROUP

Security groups of a user

**Primary key:** `USER_LOGIN_ID + GROUP_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `USER_LOGIN_ID` | varchar | 255 | User login |
| `GROUP_ID` | varchar | 20 | Group ID |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `USER_LOGIN_ID` | [`USER_LOGIN`](#user_login) | matches USER_LOGIN_ID |
| `GROUP_ID` | [`SECURITY_GROUP`](#security_group) | matches GROUP_ID |

## SECURITY_GROUP

Security groups

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `GROUP_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GROUP_ID` | varchar | 20 | Record ID (primary key) |
| `GROUP_NAME` | varchar | 255 | Group name |
| `DESCRIPTION` | varchar | 255 | Description |

## SECURITY_GROUP_PERMISSION

Permissions of a security group

**Primary key:** `GROUP_ID + PERMISSION_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GROUP_ID` | varchar | 20 | Group ID |
| `PERMISSION_ID` | varchar | 60 | Permission ID |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `GROUP_ID` | [`SECURITY_GROUP`](#security_group) | matches GROUP_ID |
| `PERMISSION_ID` | [`SECURITY_PERMISSION`](#security_permission) | matches PERMISSION_ID |

## SECURITY_PERMISSION

Permission definitions

**Primary key:** `PERMISSION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PERMISSION_ID` | varchar | 60 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## PROTECTED_VIEW

Pages protected against excessive requests

**Primary key:** `GROUP_ID + VIEW_NAME_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GROUP_ID` | varchar | 20 | Group ID |
| `VIEW_NAME_ID` | varchar | 60 | Page name |
| `MAX_HITS` | numeric | 20,0 | Maximum number of requests |
| `MAX_HITS_DURATION` | numeric | 20,0 | Counting period in seconds |
| `TARPIT_DURATION` | numeric | 20,0 | Blocking time in seconds |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `GROUP_ID` | [`SECURITY_GROUP`](#security_group) | matches GROUP_ID |

## TARPITTED_LOGIN_VIEW

Pages temporarily blocked for a user

**Primary key:** `VIEW_NAME_ID + USER_LOGIN_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `VIEW_NAME_ID` | varchar | 60 | Page name |
| `USER_LOGIN_ID` | varchar | 255 | User login |
| `TARPIT_RELEASE_DATE_TIME` | numeric | 20,0 | Date and time the block ends |

## X509_ISSUER_PROVISION

Trusted certificate issuers

**Primary key:** `CERT_PROVISION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CERT_PROVISION_ID` | varchar | 20 | Record ID (primary key) |
| `COMMON_NAME` | varchar | 255 | Common name |
| `ORGANIZATIONAL_UNIT` | varchar | 255 | Organizational unit |
| `ORGANIZATION_NAME` | varchar | 255 | Organization name |
| `CITY_LOCALITY` | varchar | 255 | City |
| `STATE_PROVINCE` | varchar | 255 | State or province |
| `COUNTRY` | varchar | 255 | Country |
| `SERIAL_NUMBER` | varchar | 255 | Serial number |

## JOB_SANDBOX

Scheduled and background jobs

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `JOB_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `JOB_ID` | varchar | 20 | Record ID (primary key) |
| `JOB_NAME` | varchar | 100 | Job name |
| `RUN_TIME` | timestamptz |  | Scheduled run time |
| `PRIORITY` | numeric | 20,0 | Priority |
| `POOL_ID` | varchar | 100 | Job pool |
| `STATUS_ID` | varchar | 20 | Status code |
| `PARENT_JOB_ID` | varchar | 20 | Parent job |
| `PREVIOUS_JOB_ID` | varchar | 20 | Previous job |
| `SERVICE_NAME` | varchar | 100 | Service name |
| `MAX_RETRY` | numeric | 20,0 | Max retry |
| `CURRENT_RETRY_COUNT` | numeric | 20,0 | Retry count |
| `AUTH_USER_LOGIN_ID` | varchar | 255 | Authorizing user |
| `RUN_AS_USER` | varchar | 255 | Run as user |
| `RUNTIME_DATA_ID` | varchar | 20 | Runtime data record |
| `RECURRENCE_INFO_ID` | varchar | 20 | Recurrence info |
| `TEMP_EXPR_ID` | varchar | 20 | Time expression |
| `RUN_BY_INSTANCE_ID` | varchar | 20 | Instance running the job |
| `START_DATE_TIME` | timestamptz |  | Start date and time |
| `FINISH_DATE_TIME` | timestamptz |  | End date and time |
| `CANCEL_DATE_TIME` | timestamptz |  | Cancellation date and time |
| `JOB_RESULT` | varchar | 255 | Job result |
| `RECURRENCE_TIME_ZONE` | varchar | 60 | Recurrence time zone |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `RECURRENCE_INFO_ID` | [`RECURRENCE_INFO`](#recurrence_info) | matches RECURRENCE_INFO_ID |
| `TEMP_EXPR_ID` | [`TEMPORAL_EXPRESSION`](#temporal_expression) | matches TEMP_EXPR_ID |
| `RUNTIME_DATA_ID` | [`RUNTIME_DATA`](#runtime_data) | matches RUNTIME_DATA_ID |
| `AUTH_USER_LOGIN_ID` | [`USER_LOGIN`](#user_login) | matches USER_LOGIN_ID |
| `RUN_AS_USER` | [`USER_LOGIN`](#user_login) | matches USER_LOGIN_ID |
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |

## JOB_MANAGER_LOCK

Job manager locks

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `INSTANCE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `REASON_ENUM_ID` | varchar | 20 | Reason |
| `COMMENTS` | varchar | 255 | Comments |
| `CREATED_DATE` | timestamptz |  | Creation date |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Created by user |
| `LAST_MODIFIED_DATE` | timestamptz |  | Last modified date |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Last modified by user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `REASON_ENUM_ID` | [`ENUMERATION`](23-ortak.md#enumeration) | matches ENUM_ID |

## RECURRENCE_INFO

Recurrence information

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `RECURRENCE_INFO_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RECURRENCE_INFO_ID` | varchar | 20 | Record ID (primary key) |
| `START_DATE_TIME` | timestamptz |  | Start date and time |
| `RECURRENCE_RULE_ID` | varchar | 20 | Recurrence rule |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `RECURRENCE_RULE_ID` | [`RECURRENCE_RULE`](#recurrence_rule) | matches RECURRENCE_RULE_ID |

## RECURRENCE_RULE

Recurrence rules

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `RECURRENCE_RULE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RECURRENCE_RULE_ID` | varchar | 20 | Record ID (primary key) |
| `FREQUENCY` | varchar | 60 | Frequency |
| `COUNT_NUMBER` | numeric | 20,0 | Repeat count |

## RUNTIME_DATA

Data of background jobs

**Primary key:** `RUNTIME_DATA_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RUNTIME_DATA_ID` | varchar | 20 | Record ID (primary key) |
| `RUNTIME_INFO` | text |  | Runtime info |

## TEMPORAL_EXPRESSION

Temporal expressions (recurrence)

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `TEMP_EXPR_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TEMP_EXPR_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## TEMPORAL_EXPRESSION_ASSOC

Combined temporal expressions

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `FROM_TEMP_EXPR_ID + TO_TEMP_EXPR_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FROM_TEMP_EXPR_ID` | varchar | 20 | Parent temporal expression |
| `TO_TEMP_EXPR_ID` | varchar | 20 | Child temporal expression |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FROM_TEMP_EXPR_ID` | [`TEMPORAL_EXPRESSION`](#temporal_expression) | matches TEMP_EXPR_ID |
| `TO_TEMP_EXPR_ID` | [`TEMPORAL_EXPRESSION`](#temporal_expression) | matches TEMP_EXPR_ID |

## SERVICE_SEMAPHORE

Service semaphores

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `SERVICE_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SERVICE_NAME` | varchar | 100 | Record ID (primary key) |
| `LOCKED_BY_INSTANCE_ID` | varchar | 20 | Instance holding the lock |
| `LOCK_TIME` | timestamptz |  | Lock time |

## JOB_TRACKER

Tracking of jobs over many records

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `JOB_TRACKER_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `JOB_TRACKER_ID` | varchar | 255 | Record ID (primary key) |
| `SERVICE_NAME` | varchar | 255 | Service name |
| `RUNTIME_DATA_ID` | varchar | 20 | Runtime data record |
| `STATUS_ID` | varchar | 20 | Status code |
| `RUN_AS_USER` | varchar | 255 | Run as user |
| `START_DATE` | timestamptz |  | Start date |
| `COMPLETION_DATE` | timestamptz |  | Completion date |
| `CANCEL_DATE` | timestamptz |  | Cancellation date |
| `CREATED_DATE` | timestamptz |  | Creation date |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Created by user |
| `LAST_MODIFIED_DATE` | timestamptz |  | Last modified date |
| `LAST_MODIFIED_BY_USER_LOGIN` | varchar | 255 | Last modified by user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |

## TRACKED_JOB_RESULT

Results of tracked jobs

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `JOB_TRACKER_ID + JOB_TRACKER_RESULT_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RESULT_MESSAGE` | varchar | 255 | Outcome message |
| `RESULT_CODE` | varchar | 255 | Result code |

## SHORTENED_PATH

Shortened paths

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `SHORTENED_PATH`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SHORTENED_PATH` | varchar | 20 | Record ID (primary key) |
| `ORIGINAL_PATH` | text |  | Original path |
| `CREATED_DATE` | timestamptz |  | Creation date |
| `CREATED_BY_USER_LOGIN` | varchar | 255 | Created by user |

## VISIT

Web visits

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `VISIT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `VISIT_ID` | varchar | 20 | Record ID (primary key) |
| `VISITOR_ID` | varchar | 20 | Visitor |
| `USER_LOGIN_ID` | varchar | 255 | User login |
| `SESSION_ID` | varchar | 255 | Session ID |
| `SERVER_IP_ADDRESS` | varchar | 20 | Server IP address |
| `SERVER_HOST_NAME` | varchar | 255 | Server host name |
| `WEBAPP_NAME` | varchar | 60 | Web application name |
| `INITIAL_LOCALE` | varchar | 60 | Initial locale |
| `INITIAL_REQUEST` | varchar | 2000 | Initial request |
| `INITIAL_REFERRER` | varchar | 2000 | Referring page |
| `INITIAL_USER_AGENT` | varchar | 255 | User agent |
| `USER_AGENT_ID` | varchar | 20 | User agent |
| `CLIENT_IP_ADDRESS` | varchar | 60 | Client IP address |
| `CLIENT_HOST_NAME` | varchar | 255 | Client host name |
| `CLIENT_USER` | varchar | 60 | Client user name |
| `COOKIE` | varchar | 60 | Cookie |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VISITOR_ID` | [`VISITOR`](#visitor) | matches VISITOR_ID |
| `USER_AGENT_ID` | [`USER_AGENT`](#user_agent) | matches USER_AGENT_ID |

## VISITOR

Web visitors

**Primary key:** `VISITOR_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `VISITOR_ID` | varchar | 20 | Record ID (primary key) |
| `USER_LOGIN_ID` | varchar | 255 | User login |

## SERVER_HIT

Page requests

**Primary key:** `VISIT_ID + CONTENT_ID + HIT_START_DATE_TIME + HIT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `VISIT_ID` | varchar | 20 | Visit |
| `CONTENT_ID` | varchar | 255 | Content |
| `HIT_START_DATE_TIME` | timestamptz |  | Date and time of the request |
| `HIT_TYPE_ID` | varchar | 20 | Type code |
| `NUM_OF_BYTES` | numeric | 20,0 | Size in bytes |
| `RUNNING_TIME_MILLIS` | numeric | 20,0 | Running time in ms |
| `USER_LOGIN_ID` | varchar | 255 | User login |
| `STATUS_ID` | varchar | 20 | Status code |
| `REQUEST_URL` | varchar | 2000 | Requested address |
| `REFERRER_URL` | varchar | 2000 | Referring address |
| `SERVER_IP_ADDRESS` | varchar | 20 | Server IP address |
| `SERVER_HOST_NAME` | varchar | 255 | Server host name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `HIT_TYPE_ID` | [`SERVER_HIT_TYPE`](#server_hit_type) | matches HIT_TYPE_ID |
| `VISIT_ID` | [`VISIT`](#visit) | matches VISIT_ID |

## SERVER_HIT_BIN

Aggregated page request statistics

**Primary key:** `SERVER_HIT_BIN_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SERVER_HIT_BIN_ID` | varchar | 20 | Record ID (primary key) |
| `CONTENT_ID` | varchar | 255 | Content |
| `HIT_TYPE_ID` | varchar | 20 | Type code |
| `SERVER_IP_ADDRESS` | varchar | 20 | Server IP address |
| `SERVER_HOST_NAME` | varchar | 255 | Server host name |
| `BIN_START_DATE_TIME` | timestamptz |  | Start of the interval |
| `BIN_END_DATE_TIME` | timestamptz |  | End of the interval |
| `NUMBER_HITS` | numeric | 20,0 | Number of requests |
| `TOTAL_TIME_MILLIS` | numeric | 20,0 | Total time in ms |
| `MIN_TIME_MILLIS` | numeric | 20,0 | Shortest time in ms |
| `MAX_TIME_MILLIS` | numeric | 20,0 | Longest time in ms |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `HIT_TYPE_ID` | [`SERVER_HIT_TYPE`](#server_hit_type) | matches HIT_TYPE_ID |

## SERVER_HIT_TYPE

Request types

**Primary key:** `HIT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `HIT_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## USER_AGENT

Browser details

**Primary key:** `USER_AGENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `USER_AGENT_ID` | varchar | 20 | Record ID (primary key) |
| `BROWSER_TYPE_ID` | varchar | 20 | Browser type |
| `PLATFORM_TYPE_ID` | varchar | 20 | Platform type |
| `PROTOCOL_TYPE_ID` | varchar | 20 | Protocol type |
| `USER_AGENT_TYPE_ID` | varchar | 20 | User agent type |
| `USER_AGENT_METHOD_TYPE_ID` | varchar | 20 | Type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BROWSER_TYPE_ID` | [`BROWSER_TYPE`](#browser_type) | matches BROWSER_TYPE_ID |
| `PLATFORM_TYPE_ID` | [`PLATFORM_TYPE`](#platform_type) | matches PLATFORM_TYPE_ID |
| `PROTOCOL_TYPE_ID` | [`PROTOCOL_TYPE`](#protocol_type) | matches PROTOCOL_TYPE_ID |
| `USER_AGENT_TYPE_ID` | [`USER_AGENT_TYPE`](#user_agent_type) | matches USER_AGENT_TYPE_ID |
| `USER_AGENT_METHOD_TYPE_ID` | [`USER_AGENT_METHOD_TYPE`](#user_agent_method_type) | matches USER_AGENT_METHOD_TYPE_ID |

## USER_AGENT_TYPE

User agent types

**Primary key:** `USER_AGENT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `USER_AGENT_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## BROWSER_TYPE

Browser types

**Primary key:** `BROWSER_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BROWSER_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `BROWSER_NAME` | varchar | 100 | Browser name |
| `BROWSER_VERSION` | varchar | 10 | Browser version |

## PLATFORM_TYPE

Platform types

**Primary key:** `PLATFORM_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PLATFORM_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PLATFORM_NAME` | varchar | 100 | Platform name |
| `PLATFORM_VERSION` | varchar | 10 | Platform version |

## PROTOCOL_TYPE

Protocol types

**Primary key:** `PROTOCOL_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PROTOCOL_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PROTOCOL_NAME` | varchar | 100 | Protocol name |

## USER_AGENT_METHOD_TYPE

Request method types

**Primary key:** `USER_AGENT_METHOD_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `USER_AGENT_METHOD_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |

## WEB_SITE

Websites

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `WEB_SITE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WEB_SITE_ID` | varchar | 20 | Record ID (primary key) |
| `SITE_NAME` | varchar | 100 | Site name |
| `HTTP_HOST` | varchar | 255 | HTTP host |
| `HTTP_PORT` | varchar | 10 | Http port |
| `HTTPS_HOST` | varchar | 255 | HTTPS host |
| `HTTPS_PORT` | varchar | 10 | Https port |
| `ENABLE_HTTPS` | char | 1 | HTTPS enabled? (`Y`, `N`) |
| `VISUAL_THEME_SET_ID` | varchar | 20 | Theme set |
| `IS_DEFAULT` | char | 1 | Default? (`Y`, `N`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VISUAL_THEME_SET_ID` | [`VISUAL_THEME_SET`](23-ortak.md#visual_theme_set) | matches VISUAL_THEME_SET_ID |

## WEB_SITE_CONTENT_TYPE

Website content types

**Primary key:** `WEB_SITE_CONTENT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WEB_SITE_CONTENT_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |

## WEB_PAGE

Web pages

**Primary key:** `WEB_PAGE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WEB_PAGE_ID` | varchar | 20 | Record ID (primary key) |
| `PAGE_NAME` | varchar | 100 | Page name |
| `WEB_SITE_ID` | varchar | 20 | Website |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WEB_SITE_ID` | [`WEB_SITE`](#web_site) | matches WEB_SITE_ID |

## ENTITY_GROUP

Entity groups for synchronization

**Primary key:** `ENTITY_GROUP_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ENTITY_GROUP_ID` | varchar | 20 | Record ID (primary key) |
| `ENTITY_GROUP_NAME` | varchar | 100 | Name of the entity group |

## ENTITY_GROUP_ENTRY

Entities in a group

**Primary key:** `ENTITY_GROUP_ID + ENTITY_OR_PACKAGE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ENTITY_GROUP_ID` | varchar | 20 | Entity group |
| `ENTITY_OR_PACKAGE` | varchar | 255 | Entity or package name |
| `APPL_ENUM_ID` | varchar | 20 | How it applies (include, exclude) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ENTITY_GROUP_ID` | [`ENTITY_GROUP`](#entity_group) | matches ENTITY_GROUP_ID |

## ENTITY_SYNC

Data synchronization definitions

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `ENTITY_SYNC_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ENTITY_SYNC_ID` | varchar | 20 | Record ID (primary key) |
| `RUN_STATUS_ID` | varchar | 20 | Run status |
| `LAST_SUCCESSFUL_SYNCH_TIME` | timestamptz |  | Last successful synch time |

## ENTITY_SYNC_HISTORY

Data synchronization history

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `ENTITY_SYNC_ID + START_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ENTITY_SYNC_ID` | varchar | 20 | Synchronization definition |
| `START_DATE` | timestamptz |  | Start date |
| `RUN_STATUS_ID` | varchar | 20 | Run status |
| `LAST_SUCCESSFUL_SYNCH_TIME` | timestamptz |  | Last successful synch time |
| `RUNNING_TIME_MILLIS` | numeric | 20,0 | Running time in ms |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ENTITY_SYNC_ID` | [`ENTITY_SYNC`](#entity_sync) | matches ENTITY_SYNC_ID |

## ENTITY_SYNC_INCLUDE

Synchronized entities

**Primary key:** `ENTITY_SYNC_ID + ENTITY_OR_PACKAGE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ENTITY_SYNC_ID` | varchar | 20 | Synchronization definition |
| `ENTITY_OR_PACKAGE` | varchar | 255 | Entity or package name |
| `APPL_ENUM_ID` | varchar | 20 | How it applies (include, exclude) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ENTITY_SYNC_ID` | [`ENTITY_SYNC`](#entity_sync) | matches ENTITY_SYNC_ID |

## ENTITY_SYNC_INCLUDE_GROUP

Synchronized entity groups

**Primary key:** `ENTITY_SYNC_ID + ENTITY_GROUP_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ENTITY_SYNC_ID` | varchar | 20 | Synchronization definition |
| `ENTITY_GROUP_ID` | varchar | 20 | Entity group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ENTITY_GROUP_ID` | [`ENTITY_GROUP`](#entity_group) | matches ENTITY_GROUP_ID |
| `ENTITY_SYNC_ID` | [`ENTITY_SYNC`](#entity_sync) | matches ENTITY_SYNC_ID |

## ENTITY_SYNC_REMOVE

Records removed by synchronization

**Primary key:** `ENTITY_SYNC_REMOVE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ENTITY_SYNC_REMOVE_ID` | varchar | 20 | Record ID (primary key) |
| `PRIMARY_KEY_REMOVED` | text |  | Key of the removed record |

## ENTITY_AUDIT_LOG

Audit log of field changes

**Primary key:** `AUDIT_HISTORY_SEQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AUDIT_HISTORY_SEQ_ID` | varchar | 20 | Record ID (primary key) |
| `CHANGED_ENTITY_NAME` | varchar | 255 | Name of the changed entity |
| `CHANGED_FIELD_NAME` | varchar | 255 | Changed field |
| `PK_COMBINED_VALUE_TEXT` | varchar | 255 | Key of the changed record |
| `OLD_VALUE_TEXT` | varchar | 255 | Old value text |
| `NEW_VALUE_TEXT` | varchar | 255 | New value text |
| `CHANGED_DATE` | timestamptz |  | Change date |
| `CHANGED_BY_INFO` | varchar | 255 | Changed by user |
| `CHANGED_SESSION_INFO` | varchar | 255 | Session information |

## ENTITY_KEY_STORE

Encryption key records

**Primary key:** `KEY_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `KEY_NAME` | varchar | 255 | Record ID (primary key) |
| `KEY_TEXT` | varchar | 255 | Key text (encrypted) |

## SEQUENCE_VALUE_ITEM

Sequences: next record numbers

**Primary key:** `SEQ_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SEQ_NAME` | varchar | 60 | Record ID (primary key) |
| `SEQ_ID` | numeric | 20,0 | Next number |

## JAVA_RESOURCE

Java resources

**Primary key:** `RESOURCE_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RESOURCE_NAME` | varchar | 255 | Record ID (primary key) |
| `RESOURCE_VALUE` | bytea |  | Resource value |

## TENANT

Tenants in multi-tenant installations

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `TENANT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TENANT_ID` | varchar | 20 | Record ID (primary key) |
| `TENANT_NAME` | varchar | 100 | Tenant name |
| `DISABLED` | char | 1 | Closed? (`Y`, `N`) |

## TENANT_DATA_SOURCE

Database connection of a tenant

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `TENANT_ID + ENTITY_GROUP_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TENANT_ID` | varchar | 20 | Tenant |
| `ENTITY_GROUP_NAME` | varchar | 100 | Name of the entity group |
| `JDBC_URI` | varchar | 255 | Database address |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TENANT_ID` | [`TENANT`](#tenant) | matches TENANT_ID |

## TENANT_DOMAIN_NAME

Domain names of a tenant

**Primary key:** `DOMAIN_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DOMAIN_NAME` | varchar | 255 | Record ID (primary key) |
| `TENANT_ID` | varchar | 20 | Tenant |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TENANT_ID` | [`TENANT`](#tenant) | matches TENANT_ID |

## COMPONENT

Installed components

**Primary key:** `COMPONENT_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `COMPONENT_NAME` | varchar | 100 | Record ID (primary key) |
| `ROOT_LOCATION` | varchar | 255 | Root folder |

## TENANT_COMPONENT

Components of a tenant

**Primary key:** `COMPONENT_NAME + TENANT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `COMPONENT_NAME` | varchar | 100 | Component name |
| `TENANT_ID` | varchar | 20 | Tenant |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TENANT_ID` | [`TENANT`](#tenant) | matches TENANT_ID |
| `COMPONENT_NAME` | [`COMPONENT`](#component) | matches COMPONENT_NAME |

## CATALINA_SESSION

Web server sessions

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `SESSION_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SESSION_ID` | varchar | 60 | Record ID (primary key) |
| `SESSION_SIZE` | numeric | 20,0 | Session size |
| `IS_VALID` | char | 1 | Valid? (`Y`, `N`) |
| `MAX_IDLE` | numeric | 20,0 | Maximum idle time in seconds |
| `LAST_ACCESSED` | numeric | 20,0 | Last access time |

## TENANT_KEY_ENCRYPTING_KEY

Key-encrypting keys of tenants

**Primary key:** `TENANT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TENANT_ID` | varchar | 20 | Tenant |
| `KEK_TEXT` | varchar | 255 | Key text |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TENANT_ID` | [`TENANT`](#tenant) | matches TENANT_ID |
