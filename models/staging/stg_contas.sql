select *
from {{ source('erp', 'contas') }}