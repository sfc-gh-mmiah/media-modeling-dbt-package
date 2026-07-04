
  create or replace   view DBT_SAMPLE_MEDIA_DB.ANALYTICS_DEV.stg_creatives
  
   as (
    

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
from DBT_SAMPLE_MEDIA_DB.RAW.ad_creatives
  );

