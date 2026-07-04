
  create or replace   view DBT_SAMPLE_MEDIA_DB.ANALYTICS_DEV.int_creative_conversions
  
   as (
    

with conversions as (
    select
        c.creative_id,
        c.campaign_id,
        c.conversion_date,
        c.conversion_type,
        c.attribution_type,
        c.attribution_window_days,
        sum(c.quantity) as total_conversions,
        sum(r.revenue_amount) as total_revenue
    from DBT_SAMPLE_MEDIA_DB.ANALYTICS_DEV.stg_conversions c
    left join DBT_SAMPLE_MEDIA_DB.ANALYTICS_DEV.stg_revenue r
        on c.conversion_id = r.conversion_id
    where c.attribution_type = 'last_touch'
    group by 1, 2, 3, 4, 5, 6
)

select
    creative_id,
    campaign_id,
    conversion_date,
    conversion_type,
    attribution_type,
    attribution_window_days,
    total_conversions,
    coalesce(total_revenue, 0) as total_revenue
from conversions
  );

