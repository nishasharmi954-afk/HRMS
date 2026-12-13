{{
    config(
        materialized = 'table',
        database = 'HRMS_DEV',
        schema = 'STG',
        tags = ['stg']
    )
}}


select 
country_id
,country_name 
,region_id 
,current_timestamp() as load_datetime 
from 
{{ source('RAW', 'RAW_COUNTRIES') }}



