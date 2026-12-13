{{
    config(
        materialized = 'table',
        database = 'HRMS_DEV',
        schema = 'STG',
        tags = ['stg']
    )
}}


select 
LEAVEID
,EMPLOYEEID
,LEAVETYPE
,STARTDATE
,ENDDATE
,TOTALDAYS
,REASON
,STATUS
,APPLIEDDATE
,APPROVEDBY
,current_timestamp() as load_datetime 
from 
{{ source('RAW', 'RAW_LEAVE_REQUEST') }}



