{{
    config(
        materialized = 'table',
        database = 'HRMS_DEV',
        schema = 'STG',
        tags = ['stg']
    )
}}


select 
EMPLOYEE_ID
,FIRST_NAME
,LAST_NAME
,EMAIL
,PHONE_NUMBER
,HIRE_DATE
,JOB_ID
,MANAGER_ID
,DEPARTMENT_ID
,current_timestamp() as load_datetime 
from 
{{ source('RAW', 'RAW_EMPLOYEES') }}



