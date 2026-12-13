{{
    config(
        materialized = 'table',
        database = 'HRMS_DEV',
        schema = 'STG'
    )
}}


select 
SNAPSHOT_DATE
,EMPLOYEE_ID
,JOB_ID
,DEPARTMENT_ID
,SALARY
,COMMISSION_PCT
,current_timestamp() as load_datetime 
from 
{{ source('RAW', 'RAW_EMPLOYEE_COMPENSATION') }}



