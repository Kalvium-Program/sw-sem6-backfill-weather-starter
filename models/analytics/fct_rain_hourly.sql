{{ config(
    materialized='incremental',
    incremental_strategy='delete+insert',
    unique_key='obs_date'
) }}

-- For each New York date, use only the latest batch: it is the complete, current slice.
with readings as (
    select reading_id,
           observed_at::timestamptz as observed_at,
           (observed_at::timestamptz at time zone 'America/New_York')::date as obs_date,
           prcp_mm::numeric(5,1) as prcp_mm,
           batch_id
    from {{ source('raw', 'rain_hourly') }}
),

current_slice as (
    select *
    from readings r
    where batch_id = (select max(batch_id) from readings x where x.obs_date = r.obs_date)
)

select reading_id, observed_at, obs_date, prcp_mm, batch_id
from current_slice

{% if is_incremental() %}
-- Only load dates newer than anything already in the table.
where obs_date > (select max(obs_date) from {{ this }})
{% endif %}
