with ranked as (
    select
        *,
        row_number() over (
            partition by payment_id
            order by paid_on
        ) as rn
    from {{ ref('raw_payments') }}
)

select
    payment_id,
    client_id,
    cast(paid_on as date) as paid_on,
    cast(amount as decimal(12, 2)) as amount
from ranked
where rn = 1