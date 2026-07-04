
  
    

        create or replace transient table DBT_SAMPLE_MEDIA_DB.ANALYTICS_DEV.rpt_creative_roas
         as
        (

with performance as (
    select
        f.creative_id,
        f.campaign_id,
        d.format,
        d.size,
        d.cta_type,
        d.platform,
        d.channel,
        sum(f.total_impressions) as total_impressions,
        sum(f.total_clicks) as total_clicks,
        sum(f.total_spend) as total_spend,
        sum(f.total_conversions) as total_conversions,
        sum(f.total_revenue) as total_revenue
    from DBT_SAMPLE_MEDIA_DB.ANALYTICS_DEV.fct_creative_performance f
    left join DBT_SAMPLE_MEDIA_DB.ANALYTICS_DEV.dim_creatives d
        on f.creative_id = d.creative_id
    group by 1, 2, 3, 4, 5, 6, 7
)

select
    creative_id,
    campaign_id,
    format,
    size,
    cta_type,
    platform,
    channel,
    total_impressions,
    total_clicks,
    total_spend,
    total_conversions,
    total_revenue,
    -- KPIs
    round(total_clicks * 100.0 / nullif(total_impressions, 0), 4) as ctr_pct,
    round(total_spend * 1000.0 / nullif(total_impressions, 0), 2) as cpm,
    round(total_spend / nullif(total_clicks, 0), 2) as cpc,
    round(total_spend / nullif(total_conversions, 0), 2) as cpa,
    round(total_revenue / nullif(total_spend, 0), 4) as roas,
    -- Performance tier
    case
        when total_revenue / nullif(total_spend, 0) >= 5 then 'top_performer'
        when total_revenue / nullif(total_spend, 0) >= 2 then 'profitable'
        when total_revenue / nullif(total_spend, 0) >= 1 then 'break_even'
        else 'underperforming'
    end as performance_tier
from performance
where total_spend > 0
        );
      
  