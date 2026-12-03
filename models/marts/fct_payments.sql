{{
    config(
        materialized='incremental',
        unique_key='payment_id'
    )
}}

select
    payment_id,
    client_id,
    paid_on,
    amount,
    current_timestamp as loaded_at
from {{ ref('stg_payments') }}

{% if is_incremental() %}
where paid_on > (
    select max(paid_on) - interval 3 day
    from {{ this }}
)
{% endif %}