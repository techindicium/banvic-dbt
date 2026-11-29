select *
from {{ source('erp', 'clientes') }}