{{config (materialized = 'view')}}

with localidade AS (
    select * 
    from {{ source('erp', 'localidades') }}
),

localidade_final AS (
    select COD_LOCALIDADE AS PK_LOCALIDADE
        , cast(CIDADE AS String) AS CIDADE
        , cast(UF AS String) AS UF
        from localidade
)

select *
from localidade_final