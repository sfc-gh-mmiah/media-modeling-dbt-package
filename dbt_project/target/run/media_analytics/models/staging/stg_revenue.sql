
  create or replace   view DBT_SAMPLE_MEDIA_DB.ANALYTICS_DEV.stg_revenue
  
   as (
    

select
    revenue_id,
    conversion_id,
    creative_id,
    campaign_id,
    revenue_date,
    revenue_amount,
    currency
from DBT_SAMPLE_MEDIA_DB.RAW.revenue
where revenue_amount > 0
  );

