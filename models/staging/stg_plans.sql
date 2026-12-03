select
    client_id,
    cast(monthly_instalment as decimal(12, 2)) as monthly_instalment
from {{ ref('raw_plans') }}