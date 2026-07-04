

select
    spend_id,
    campaign_id,
    creative_id,
    spend_date,
    spend_amount,
    currency,
    lower(platform) as platform
from DBT_SAMPLE_MEDIA_DB.RAW.ad_spend
where spend_amount > 0