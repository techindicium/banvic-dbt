{{config(materialized = 'view')}}
with clientes as (
    select *
    from {{ref("stg_clientes")}}),

    localidades as (
    select *
    from {{ref("stg_localidades")}}
    ),

    clientes_enriquecido (
        select clientes.pk_cliente
        , clientes.nome_cliente
        , clientes.email_cliente
        , clientes.tipo_cliente
        , clientes.ts_inclusao
        , clientes.cpfcnpj_cliente
        , clientes.data_nascimento_cliente
        , clientes.endereco_cliente
        , clientes.cep_cliente
        ,localidades.cidade AS cidade_cliente
        ,localidades.uf AS uf_cliente
    from clientes 
    left join localidades
    on clientes.fk_localidade = localidades.pk_localidade)

select *
from clientes_enriquecido

