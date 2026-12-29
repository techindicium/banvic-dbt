/*
    Valida se a soma das transações de 2018
    corresponde ao valor auditado de R$ 822.808,44.
*/

with soma_transacoes_2018 as (
    select
        count(*) as quantidade_transacoes
        , sum(valor_transacao) as total_real
        , cast(822808.44 as decimal(28, 2)) as total_esperado

    from {{ ref('fct_transacoes') }}

    where dt_transacao >= date '2018-01-01'
        and dt_transacao < date '2019-01-01'
)

select *
from soma_transacoes_2018

where total_real <> total_esperado
    or total_real is null