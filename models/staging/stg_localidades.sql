select *
from {{ source('erp', 'localidades') }}