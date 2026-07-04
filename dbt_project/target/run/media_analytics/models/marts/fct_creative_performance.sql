
  
    

        create or replace transient table DBT_SAMPLE_MEDIA_DB.ANALYTICS_DEV.fct_creative_performance
         as
        (

with engagement as (
    select
        creative_id,
        campaign_id,
        impression_date as metric_date,
        total_impressions,
        total_clicks,
        total_video_views,
        total_video_completions,
        ctr,
        video_completion_rate
    from DBT_SAMPLE_MEDIA_DB.ANALYTICS_DEV.int_creative_engagement
),

spend as (
    select
        creative_id,
        campaign_id,
        spend_date as metric_date,
        total_spend
    from DBT_SAMPLE_MEDIA_DB.ANALYTICS_DEV.int_creative_spend
),

conversions as (
    select
        creative_id,
        campaign_id,
        conversion_date as metric_date,
        sum(total_conversions) as total_conversions,
        sum(total_revenue) as total_revenue
    from DBT_SAMPLE_MEDIA_DB.ANALYTICS_DEV.int_creative_conversions
    group by 1, 2, 3
)

select
    e.creative_id,
    e.campaign_id,
    e.metric_date,
    -- Engagement
    e.total_impressions,
    e.total_clicks,
    e.total_video_views,
    e.total_video_completions,
    e.ctr,
    e.video_completion_rate,
    -- Spend
    coalesce(s.total_spend, 0) as total_spend,
    -- Conversions & Revenue
    coalesce(c.total_conversions, 0) as total_conversions,
    coalesce(c.total_revenue, 0) as total_revenue,
    -- Derived KPIs
    round(coalesce(s.total_spend, 0) * 1000.0 / nullif(e.total_impressions, 0), 2) as cpm,
    round(coalesce(s.total_spend, 0) / nullif(e.total_clicks, 0), 2) as cpc,
    round(coalesce(s.total_spend, 0) / nullif(c.total_conversions, 0), 2) as cpa,
    round(coalesce(c.total_revenue, 0) / nullif(s.total_spend, 0), 4) as roas
from engagement e
left join spend s
    on e.creative_id = s.creative_id
    and e.campaign_id = s.campaign_id
    and e.metric_date = s.metric_date
left join conversions c
    on e.creative_id = c.creative_id
    and e.campaign_id = c.campaign_id
    and e.metric_date = c.metric_date
        );
      
  