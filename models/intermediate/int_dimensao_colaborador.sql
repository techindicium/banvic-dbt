{{config(materialized = 'view')}}

with colaboradores AS (

select *
from {{ref("stg_colaboradores")}}

),

localidades AS (

select *
from {{ref('stg_localidades')}}
),

colaboradores_refinado AS (
    
select *

from colaboradores
left join localidades
on colaboradores.fk_colaborador = localidades.pk_localidade

)

select 
    pk_colaborador
    , nome_colaborador
    , email_colaborador
    , cpf_colaborador
    , data_nascimento_colaborador
    , endereco_colaborador
    , cep_colaborador
    , cod_gerente_colaborador
    , cidade
    , uf
from colaboradores_refinado