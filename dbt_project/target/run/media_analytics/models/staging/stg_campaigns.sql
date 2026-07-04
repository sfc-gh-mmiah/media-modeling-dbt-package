
  create or replace   view DBT_SAMPLE_MEDIA_DB.ANALYTICS_DEV.stg_campaigns
  
   as (
    

select
    campaign_id,
    campaign_name,
    lower(channel) as channel,
    lower(objective) as objective,
    daily_budget,
    total_budget,
    start_date,
    end_date,
    lower(status) as status,
    created_at
from DBT_SAMPLE_MEDIA_DB.RAW.ad_campaigns
  );

