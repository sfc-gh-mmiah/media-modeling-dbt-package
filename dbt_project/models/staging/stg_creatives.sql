{{ config(materialized='view') }}

select
    creative_id,
    campaign_id,
    creative_name,
    lower(format) as format,
    size,
    lower(cta_type) as cta_type,
    lower(platform) as platform,
    lower(language) as language,
    created_at
from {{ source('raw', 'ad_creatives') }}
