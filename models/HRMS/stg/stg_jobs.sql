{{
    config(
        materialized = 'table',
        database = 'HRMS_DEV',
        schema = 'STG',
        tags = ['stg']
    )
}}


select 
JOB_ID 
,JOB_TITLE 
,MIN_SALARY 
,MAX_SALARY 
,current_timestamp() as load_datetime 
from 
{{ source('RAW', 'RAW_JOBS') }}



