{{config(materialized = 'view')}}

with agencias AS (

select COD_AGENCIA AS pk_agencia
    , COD_LOCALIDADE AS fk_agencia
    , NOME AS nome_agencia
    , ENDERECO AS endereco_agencia
    , cast(DATA_ABERTURA AS date) AS data_abertura_agencia
    , cast(TIPO_AGENCIA AS string) AS tipo_agencia

from {{ source('erp', 'agencias') }}

)

select * 
from agencias

