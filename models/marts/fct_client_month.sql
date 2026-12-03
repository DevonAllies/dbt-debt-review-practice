with paid as (
    select
        client_id,
        date_trunc('month', paid_on)
            as pay_month,
        sum(amount) as amount_paid
    from {{ ref('stg_payments') }}
    group by 1, 2
)

select
    p.client_id,
    p.pay_month,
    p.amount_paid,
    pl.monthly_instalment
        as amount_due,
    p.amount_paid >= pl.monthly_instalment
        as paid_in_full
from paid as p
join {{ ref('stg_plans') }} as pl
  on p.client_id = pl.client_id