select *
from {{ source('erp', 'transacoes') }}