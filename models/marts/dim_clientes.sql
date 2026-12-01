{{config(materialized = 'view')}}

with clientes (
    select *
    from {{ref('int_dimensao_clientes')}}
)

select *
from clientes