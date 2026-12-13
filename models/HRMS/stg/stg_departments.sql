{{
    config(
        materialized = 'table',
        database = 'HRMS_DEV',
        schema = 'STG',
        tags = ['stg']
    )
}}


select 
DEPARTMENT_ID::NUMBER(10,0) AS DEPARTMENT_ID
,DEPARTMENT_NAME
,MANAGER_ID
,LOCATION_ID
,current_timestamp() as load_datetime 
from 
{{ source('RAW', 'RAW_DEPARTMENTS') }}



