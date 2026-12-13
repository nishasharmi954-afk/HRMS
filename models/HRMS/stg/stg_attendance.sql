{{
    config(
        materialized = 'table',
        database = 'HRMS_DEV',
        schema = 'STG',
        tags = ['stg']
    )
}}


select 
ATTENDANCEID
,EMPLOYEEID
,ATTENDANCEDATE
,CHECKINTIME
,CHECKOUTTIME
,TOTALHOURS
,STATUS
,LATEMINUTES
,OVERTIMEHOURS
,WORKMODE
,current_timestamp() as load_datetime 
from 
{{ source('RAW', 'RAW_ATTENDANCE') }}



