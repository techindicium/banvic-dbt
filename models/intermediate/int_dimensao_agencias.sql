{{config(materialized = 'view')}}

with agencias AS (

select *
from {{ref("stg_agencias")}}

),

localidades AS (

select *
from {{ref('stg_localidades')}}
),

agencias_refinado AS (
    
select *

from agencias
left join localidades
on agencias.fk_agencia = localidades.pk_localidade

)

select 
    pk_agencia
    , nome_agencia
    , endereco_agencia
    , data_abertura_agencia
    , tipo_agencia
    , cidade
    , uf
from agencias_refinado