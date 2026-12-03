select
    client_id,
    full_name,
    trim(province) as province,
    lower(status) as status,
    cast(signed_date as date) as signed_date
from {{ ref('raw_clients') }}