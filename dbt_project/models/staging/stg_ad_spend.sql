{{ config(materialized='view') }}

select
    spend_id,
    campaign_id,
    creative_id,
    spend_date,
    spend_amount,
    currency,
    lower(platform) as platform
from {{ source('raw', 'ad_spend') }}
where spend_amount > 0
