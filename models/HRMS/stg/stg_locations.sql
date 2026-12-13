{{
    config(
        materialized = 'table',
        database = 'HRMS_DEV',
        schema = 'STG',
        tags = ['stg']
    )
}}


select 
location_id
,street_address
,postal_code
,city
,state_province
,country_id
,current_timestamp() as load_datetime 
from 
{{ source('RAW', 'RAW_LOCATIONS') }}



