
  create or replace   view DBT_SAMPLE_MEDIA_DB.ANALYTICS_DEV.int_creative_engagement
  
   as (
    

with impressions as (
    select
        creative_id,
        campaign_id,
        impression_date,
        sum(impressions) as total_impressions,
        sum(clicks) as total_clicks,
        sum(video_views) as total_video_views,
        sum(video_completions) as total_video_completions
    from DBT_SAMPLE_MEDIA_DB.ANALYTICS_DEV.stg_impressions
    group by 1, 2, 3
)

select
    i.creative_id,
    i.campaign_id,
    i.impression_date,
    i.total_impressions,
    i.total_clicks,
    i.total_video_views,
    i.total_video_completions,
    round(i.total_clicks * 100.0 / nullif(i.total_impressions, 0), 4) as ctr,
    round(i.total_video_completions * 100.0 / nullif(i.total_video_views, 0), 2) as video_completion_rate
from impressions i
  );

