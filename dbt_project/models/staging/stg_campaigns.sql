{{ config(materialized='view') }}

select
    campaign_id,
    campaign_name,
    lower(channel) as channel,
    lower(objective) as objective,
    daily_budget,
    total_budget,
    start_date,
    end_date,
    lower(status) as status,
    created_at
from {{ source('raw', 'ad_campaigns') }}
