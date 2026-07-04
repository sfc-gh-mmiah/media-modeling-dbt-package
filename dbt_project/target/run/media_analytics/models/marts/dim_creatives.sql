
  
    

        create or replace transient table DBT_SAMPLE_MEDIA_DB.ANALYTICS_DEV.dim_creatives
         as
        (

select
    cr.creative_id,
    cr.campaign_id,
    cr.creative_name,
    cr.format,
    cr.size,
    cr.cta_type,
    cr.platform,
    cr.language,
    ca.channel,
    ca.objective,
    ca.campaign_name,
    cr.created_at
from DBT_SAMPLE_MEDIA_DB.ANALYTICS_DEV.stg_creatives cr
left join DBT_SAMPLE_MEDIA_DB.ANALYTICS_DEV.stg_campaigns ca
    on cr.campaign_id = ca.campaign_id
        );
      
  