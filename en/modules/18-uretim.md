# Manufacturing and Costs

[← Home](../README.md) · [Türkçe](../../moduller/18-uretim.md) · 14 tables

| Table | Description |
|---|---|
| [`PRODUCT_MANUFACTURING_RULE`](#product_manufacturing_rule) | Rules for substituting components in production |
| [`TECH_DATA_CALENDAR`](#tech_data_calendar) | Production calendars |
| [`TECH_DATA_CALENDAR_WEEK`](#tech_data_calendar_week) | Weekly working hours |
| [`TECH_DATA_CALENDAR_EXC_DAY`](#tech_data_calendar_exc_day) | Exception days of a calendar |
| [`TECH_DATA_CALENDAR_EXC_WEEK`](#tech_data_calendar_exc_week) | Exception weeks of a calendar |
| [`MRP_EVENT`](#mrp_event) | Material requirements planning (MRP) results |
| [`MRP_RUN_LOG`](#mrp_run_log) | MRP run log |
| [`COST_COMPONENT`](#cost_component) | Cost components |
| [`COST_COMPONENT_TYPE_ATTR`](#cost_component_type_attr) | Attributes of cost component types |
| [`COST_COMPONENT_TYPE`](#cost_component_type) | Cost component types |
| [`COST_COMPONENT_ATTRIBUTE`](#cost_component_attribute) | Attributes of cost component records |
| [`COST_COMPONENT_CALC`](#cost_component_calc) | Cost calculation methods |
| [`PRODUCT_COST_COMPONENT_CALC`](#product_cost_component_calc) | Cost calculations of a product |
| [`MRP_EVENT_TYPE`](#mrp_event_type) | MRP event types |

## PRODUCT_MANUFACTURING_RULE

Rules for substituting components in production

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `RULE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RULE_ID` | varchar | 20 | Record ID (primary key) |
| `PRODUCT_ID` | varchar | 20 | Product |
| `PRODUCT_ID_FOR` | varchar | 20 | Product the rule is for |
| `PRODUCT_ID_IN` | varchar | 20 | Component to replace |
| `FROM_DATE` | timestamptz |  | Start date |
| `PRODUCT_ID_IN_SUBST` | varchar | 20 | Substitute component |
| `RULE_OPERATOR` | varchar | 20 | Rule operator |
| `QUANTITY` | float8 |  | Quantity |
| `DESCRIPTION` | varchar | 255 | Description |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `PRODUCT_ID_FOR` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `PRODUCT_ID_IN` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `PRODUCT_ID_IN_SUBST` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |

## TECH_DATA_CALENDAR

Production calendars

**Primary key:** `CALENDAR_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CALENDAR_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |
| `CALENDAR_WEEK_ID` | varchar | 20 | Weekly working hours |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CALENDAR_WEEK_ID` | [`TECH_DATA_CALENDAR_WEEK`](#tech_data_calendar_week) | matches CALENDAR_WEEK_ID |

## TECH_DATA_CALENDAR_WEEK

Weekly working hours

**Primary key:** `CALENDAR_WEEK_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CALENDAR_WEEK_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |
| `MONDAY_START_TIME` | time |  | Monday start time |
| `MONDAY_CAPACITY` | float8 |  | Monday capacity |
| `TUESDAY_START_TIME` | time |  | Tuesday start time |
| `TUESDAY_CAPACITY` | float8 |  | Tuesday capacity |
| `WEDNESDAY_START_TIME` | time |  | Wednesday start time |
| `WEDNESDAY_CAPACITY` | float8 |  | Wednesday capacity |
| `THURSDAY_START_TIME` | time |  | Thursday start time |
| `THURSDAY_CAPACITY` | float8 |  | Thursday capacity |
| `FRIDAY_START_TIME` | time |  | Friday start time |
| `FRIDAY_CAPACITY` | float8 |  | Friday capacity |
| `SATURDAY_START_TIME` | time |  | Saturday start time |
| `SATURDAY_CAPACITY` | float8 |  | Saturday capacity |
| `SUNDAY_START_TIME` | time |  | Sunday start time |
| `SUNDAY_CAPACITY` | float8 |  | Sunday capacity |

## TECH_DATA_CALENDAR_EXC_DAY

Exception days of a calendar

**Primary key:** `CALENDAR_ID + EXCEPTION_DATE_START_TIME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CALENDAR_ID` | varchar | 20 | Production calendar |
| `EXCEPTION_DATE_START_TIME` | timestamptz |  | Exception date and time |
| `EXCEPTION_CAPACITY` | numeric | 18,6 | Exception capacity |
| `USED_CAPACITY` | numeric | 18,6 | Used capacity |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CALENDAR_ID` | [`TECH_DATA_CALENDAR`](#tech_data_calendar) | matches CALENDAR_ID |

## TECH_DATA_CALENDAR_EXC_WEEK

Exception weeks of a calendar

**Primary key:** `CALENDAR_ID + EXCEPTION_DATE_START`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CALENDAR_ID` | varchar | 20 | Production calendar |
| `EXCEPTION_DATE_START` | date |  | Start of the exception week |
| `CALENDAR_WEEK_ID` | varchar | 20 | Weekly working hours |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CALENDAR_ID` | [`TECH_DATA_CALENDAR`](#tech_data_calendar) | matches CALENDAR_ID |
| `CALENDAR_WEEK_ID` | [`TECH_DATA_CALENDAR_WEEK`](#tech_data_calendar_week) | matches CALENDAR_WEEK_ID |

## MRP_EVENT

Material requirements planning (MRP) results

**Primary key:** `MRP_ID + PRODUCT_ID + EVENT_DATE + MRP_EVENT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `MRP_ID` | varchar | 20 | MRP run number |
| `PRODUCT_ID` | varchar | 20 | Product |
| `EVENT_DATE` | timestamptz |  | Event date |
| `MRP_EVENT_TYPE_ID` | varchar | 20 | Mrp event type |
| `FACILITY_ID` | varchar | 20 | Facility |
| `QUANTITY` | float8 |  | Quantity |
| `EVENT_NAME` | text |  | Event name |
| `IS_LATE` | char | 1 | Late? (`Y`, `N`) |
| `FACILITY_ID_TO` | varchar | 20 | Target facility |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `MRP_EVENT_TYPE_ID` | [`MRP_EVENT_TYPE`](#mrp_event_type) | matches MRP_EVENT_TYPE_ID |
| `FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | matches FACILITY_ID |

## MRP_RUN_LOG

MRP run log

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `MRP_RUN_LOG_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `MRP_RUN_LOG_ID` | varchar | 20 | Record ID (primary key) |
| `MRP_ID` | varchar | 20 | MRP run number |
| `JOB_ID` | varchar | 20 | Job sandbox |
| `MRP_NAME` | varchar | 100 | MRP name |
| `FACILITY_ID` | varchar | 20 | Facility |
| `FACILITY_GROUP_ID` | varchar | 20 | Facility group |
| `RUN_BY_USER_LOGIN_ID` | varchar | 255 | Run by user |
| `RUN_STATUS_ID` | varchar | 20 | Run status |
| `OUTCOME_MESSAGE` | text |  | Outcome message |
| `MRP_EVENT_COUNT` | numeric | 20,0 | Number of MRP events |
| `PROPOSED_REQUIREMENT_COUNT` | numeric | 20,0 | Number of proposed requirements |
| `FAILURE_REASON` | varchar | 100 | Failure reason |
| `FAILURE_MESSAGE` | text |  | Failure message |
| `STARTED_AT` | timestamptz |  | Start date and time |
| `FINISHED_AT` | timestamptz |  | End date and time |
| `DURATION_MILLIS` | numeric | 20,0 | Duration in ms |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FACILITY_ID` | [`FACILITY`](08-stok.md#facility) | matches FACILITY_ID |
| `RUN_STATUS_ID` | [`STATUS_ITEM`](23-ortak.md#status_item) | matches STATUS_ID |
| `RUN_BY_USER_LOGIN_ID` | [`USER_LOGIN`](24-sistem.md#user_login) | matches USER_LOGIN_ID |

## COST_COMPONENT

Cost components

**Primary key:** `COST_COMPONENT_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `COST_COMPONENT_ID` | varchar | 20 | Record ID (primary key) |
| `COST_COMPONENT_TYPE_ID` | varchar | 20 | Cost component type |
| `PRODUCT_ID` | varchar | 20 | Product |
| `PRODUCT_FEATURE_ID` | varchar | 20 | Product feature |
| `PARTY_ID` | varchar | 20 | Party |
| `GEO_ID` | varchar | 20 | Region |
| `WORK_EFFORT_ID` | varchar | 20 | Work effort |
| `FIXED_ASSET_ID` | varchar | 20 | Fixed asset |
| `COST_COMPONENT_CALC_ID` | varchar | 20 | Cost component calc |
| `FROM_DATE` | timestamptz |  | Start date |
| `THRU_DATE` | timestamptz |  | End date |
| `COST` | numeric | 18,6 | Cost |
| `COST_UOM_ID` | varchar | 20 | Cost currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `COST_COMPONENT_TYPE_ID` | [`COST_COMPONENT_TYPE`](#cost_component_type) | matches COST_COMPONENT_TYPE_ID |
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `PRODUCT_FEATURE_ID` | [`PRODUCT_FEATURE`](05-kategori.md#product_feature) | matches PRODUCT_FEATURE_ID |
| `PARTY_ID` | [`PARTY`](01-kisi.md#party) | matches PARTY_ID |
| `GEO_ID` | [`GEO`](23-ortak.md#geo) | matches GEO_ID |
| `WORK_EFFORT_ID` | [`WORK_EFFORT`](19-is.md#work_effort) | matches WORK_EFFORT_ID |
| `FIXED_ASSET_ID` | [`FIXED_ASSET`](17-varlik.md#fixed_asset) | matches FIXED_ASSET_ID |
| `COST_COMPONENT_CALC_ID` | [`COST_COMPONENT_CALC`](#cost_component_calc) | matches COST_COMPONENT_CALC_ID |
| `COST_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |

## COST_COMPONENT_TYPE_ATTR

Attributes of cost component types

**Primary key:** `COST_COMPONENT_TYPE_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `COST_COMPONENT_TYPE_ID` | varchar | 20 | Cost component type |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `DESCRIPTION` | varchar | 255 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `COST_COMPONENT_TYPE_ID` | [`COST_COMPONENT_TYPE`](#cost_component_type) | matches COST_COMPONENT_TYPE_ID |

## COST_COMPONENT_TYPE

Cost component types

**Primary key:** `COST_COMPONENT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `COST_COMPONENT_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `PARENT_TYPE_ID` | varchar | 20 | Parent type |
| `HAS_TABLE` | char | 1 | Has its own table? (`Y`, `N`) |
| `DESCRIPTION` | varchar | 255 | Description |

## COST_COMPONENT_ATTRIBUTE

Attributes of cost component records

**Primary key:** `COST_COMPONENT_ID + ATTR_NAME`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `COST_COMPONENT_ID` | varchar | 20 | Cost component |
| `ATTR_NAME` | varchar | 60 | Attribute name |
| `ATTR_VALUE` | varchar | 255 | Attribute value |
| `ATTR_DESCRIPTION` | varchar | 255 | Attribute description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `COST_COMPONENT_ID` | [`COST_COMPONENT`](#cost_component) | matches COST_COMPONENT_ID |

## COST_COMPONENT_CALC

Cost calculation methods

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `COST_COMPONENT_CALC_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `COST_COMPONENT_CALC_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |
| `FIXED_COST` | numeric | 18,2 | Fixed cost |
| `VARIABLE_COST` | numeric | 18,2 | Variable cost |
| `CURRENCY_UOM_ID` | varchar | 20 | Currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CURRENCY_UOM_ID` | [`UOM`](23-ortak.md#uom) | matches UOM_ID |

## PRODUCT_COST_COMPONENT_CALC

Cost calculations of a product

**Primary key:** `PRODUCT_ID + COST_COMPONENT_TYPE_ID + FROM_DATE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PRODUCT_ID` | varchar | 20 | Product |
| `COST_COMPONENT_TYPE_ID` | varchar | 20 | Cost component type |
| `FROM_DATE` | timestamptz |  | Start date |
| `COST_COMPONENT_CALC_ID` | varchar | 20 | Cost component calc |
| `SEQUENCE_NUM` | numeric | 20,0 | Sequence number |
| `THRU_DATE` | timestamptz |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PRODUCT_ID` | [`PRODUCT`](04-urun.md#product) | matches PRODUCT_ID |
| `COST_COMPONENT_TYPE_ID` | [`COST_COMPONENT_TYPE`](#cost_component_type) | matches COST_COMPONENT_TYPE_ID |
| `COST_COMPONENT_CALC_ID` | [`COST_COMPONENT_CALC`](#cost_component_calc) | matches COST_COMPONENT_CALC_ID |

## MRP_EVENT_TYPE

MRP event types

**Primary key:** `MRP_EVENT_TYPE_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `MRP_EVENT_TYPE_ID` | varchar | 20 | Record ID (primary key) |
| `DESCRIPTION` | varchar | 255 | Description |
