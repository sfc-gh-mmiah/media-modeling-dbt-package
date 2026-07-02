{{ config(materialized='view') }}

select
    impression_id,
    creative_id,
    campaign_id,
    impression_date,
    impressions,
    clicks,
    video_views,
    video_completions,
    lower(platform) as platform
from {{ source('raw', 'ad_impressions') }}
where impressions > 0
