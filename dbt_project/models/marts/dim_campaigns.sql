{{ config(materialized='table') }}

select
    campaign_id,
    campaign_name,
    channel,
    objective,
    daily_budget,
    total_budget,
    start_date,
    end_date,
    status,
    datediff('day', start_date, end_date) as flight_duration_days,
    created_at
from {{ ref('stg_campaigns') }}
