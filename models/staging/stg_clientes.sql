{{config (materialized = 'view')}}

with clientes AS (
    select * 
    from {{ source('erp', 'clientes') }}
    ),

    clientes_final AS (
    select cast(cod_cliente AS INT) AS pk_cliente
        , cast(cod_localidade AS INT) AS fk_localidade
        , primeiro_nome || ' ' || ultimo_nome AS nome_cliente
        , email AS email_cliente
        , tipo_cliente
        , cast(data_inclusao AS timestamp) AS ts_inclusao
        , regexp_replace (cpfcnpj, '[^a-zA-Z0-9]', '') AS cpfcnpj_cliente
        , cast(data_nascimento AS date) AS data_nascimento_cliente
        , endereco AS endereco_cliente
        , regexp_replace(cep, '[^a-zA-Z0-9]', '') AS cep_cliente

    from clientes
    )

select *
from clientes_final