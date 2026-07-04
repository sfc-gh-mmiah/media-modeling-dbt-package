
  create or replace   view DBT_SAMPLE_MEDIA_DB.ANALYTICS_DEV.stg_impressions
  
   as (
    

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
from DBT_SAMPLE_MEDIA_DB.RAW.ad_impressions
where impressions > 0
  );

