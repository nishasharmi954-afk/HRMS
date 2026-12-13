{{
    config(
        materialized = 'table',
        database = 'HRMS_DEV',
        schema = 'STG',
        tags = ['stg']
    )
}}


select 
SKILLID
,EMPLOYEEID
,SKILLNAME
,SKILLCATEGORY
,PROFICIENCYLEVEL
,EXPERIENCEYEARS
,CERTIFICATION
,CERTIFICATIONSTATUS
,LASTUPDATEDDATE
,RATINGOUTOF5
,current_timestamp() as load_datetime 
from 
{{ source('RAW', 'RAW_SKILL') }}



