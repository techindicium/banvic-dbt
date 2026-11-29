select *
from {{ source('erp', 'propostas_credito') }}