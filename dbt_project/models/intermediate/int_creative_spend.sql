{{ config(materialized='view') }}

with daily_spend as (
    select
        creative_id,
        campaign_id,
        spend_date,
        sum(spend_amount) as total_spend
    from {{ ref('stg_ad_spend') }}
    group by 1, 2, 3
)

select
    creative_id,
    campaign_id,
    spend_date,
    total_spend
from daily_spend
