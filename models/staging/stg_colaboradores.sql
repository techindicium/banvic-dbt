select *
from {{ source('erp', 'colaboradores') }}