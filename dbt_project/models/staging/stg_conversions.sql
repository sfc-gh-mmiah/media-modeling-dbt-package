{{ config(materialized='view') }}

select
    conversion_id,
    creative_id,
    campaign_id,
    conversion_date,
    lower(conversion_type) as conversion_type,
    lower(attribution_type) as attribution_type,
    attribution_window_days,
    quantity,
    lower(platform) as platform
from {{ source('raw', 'conversions') }}
