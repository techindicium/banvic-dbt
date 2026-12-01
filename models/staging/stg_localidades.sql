{{config (materialized = 'view')}}

with localidade AS (
    select * 
    from {{ source('erp', 'localidades') }}
),

localidade_final AS (
    select COD_LOCALIDADE AS pk_localidade
        , cast(CIDADE AS String) AS cidade
        , cast(UF AS String) AS uf
        from localidade
)

select *
from localidade_final