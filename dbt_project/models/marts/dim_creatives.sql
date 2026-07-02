{{ config(materialized='table') }}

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
from {{ ref('stg_creatives') }} cr
left join {{ ref('stg_campaigns') }} ca
    on cr.campaign_id = ca.campaign_id
