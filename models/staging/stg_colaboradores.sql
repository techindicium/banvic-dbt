{{config(materialized = 'view')}}

select
      COD_COLABORADOR AS pk_colaborador
    , COD_LOCALIDADE AS fk_colaborador
    , PRIMEIRO_NOME || ' ' || ULTIMO_NOME AS nome_colaborador
    , EMAIL AS email_colaborador
    , regexp_replace(CPF, '[^a-zA-Z0-9]', '') AS cpf_colaborador
    , cast(DATA_NASCIMENTO AS date) AS data_nascimento_colaborador
    , ENDERECO AS endereco_colaborador
    , regexp_replace(CEP, '[^a-zA-Z0-9]', '') AS cep_colaborador
    , COD_GERENTE AS cod_gerente_colaborador

from {{ source('erp', 'colaboradores') }}





