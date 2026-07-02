{{ config(materialized='view') }}

select
    revenue_id,
    conversion_id,
    creative_id,
    campaign_id,
    revenue_date,
    revenue_amount,
    currency
from {{ source('raw', 'revenue') }}
where revenue_amount > 0
