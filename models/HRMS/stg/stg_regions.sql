{{
    config(
        materialized = 'table',
        database = 'HRMS_DEV',
        schema = 'STG',
        tags = ['stg']
    )
}}


select 
region_id
,region_name
,current_timestamp() as load_datetime 
from 
{{ source('RAW', 'RAW_REGIONS') }}



