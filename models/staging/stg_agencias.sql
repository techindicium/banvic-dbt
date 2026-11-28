select *
from {{ source('erp', 'agencias') }}