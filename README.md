# Qualidade das notificações de violência no SINAN

Usei SQL para conferir datas, idades e respostas ausentes nos registros de violência do SINAN. Cada linha conta como uma notificação. A mesma pessoa pode aparecer mais de uma vez.

Dois registros com o mesmo município, data, idade e sexo podem corresponder a pessoas diferentes. Por isso, mantive todas as linhas e criei uma visão separada para conferir essas coincidências.

## Cálculo dos percentuais

Na [amostra fictícia](testes/amostra.sql), a faixa de 0 a 9 anos tem três registros sobre violência sexual. Um indica sim, um indica não e um tem resposta ignorada. Entre as duas respostas válidas, a proporção positiva é **50%**. Dividir pelo total produziria 33,3% e trataria a resposta ignorada como negativa.

A consulta mostra o total, as respostas válidas, as indefinidas e as positivas. Se nenhuma resposta for válida, o percentual fica nulo. A proporção descreve as notificações com informação disponível e pode sofrer viés se os dados ausentes se concentrarem em certos grupos.

### Resultado da consulta por idade

Com os sete registros da [amostra de teste](testes/amostra.sql), a [consulta por faixa etária](SQL-Analises/Violencia%20sexual.sql) retorna os seguintes valores.

| Idade | Total | Válidas | Indefinidas | Positivas | % entre válidas |
| --- | ---: | ---: | ---: | ---: | ---: |
| 0 a 9 | 3 | 2 | 1 | 1 | 50% |
| 10 a 19 | 1 | 1 | 0 | 1 | 100% |
| 60 ou mais | 1 | 0 | 1 | 0 | NULL |
| Ignorada | 2 | 2 | 0 | 1 | 50% |

Na faixa de 60 anos ou mais, a única ficha tem resposta ignorada. A consulta devolve `NULL` porque não há resposta válida para calcular a porcentagem.

## Fluxo no BigQuery

Use um projeto com permissão para consultar a fonte e um dataset privado chamado `sinan_portfolio` na mesma região da tabela pública. Confira os bytes estimados antes de executar. Os scripts 01 a 03 substituem os objetos de destino.

| Etapa | Decisão |
| --- | --- |
| [01 · Seleção](sql/01_create_raw.sql) | Copiar sete campos e conferir as categorias de resposta. |
| [02 · Limpeza](sql/02_clean_table.sql) | Padronizar sexo, preservar idades fracionárias em anos e separar idades ausentes ou fora de 0 a 120. |
| [03 · Coincidências](sql/03_deduplicate.sql) | Sinalizar perfis com mesmo município de residência, data de ocorrência, idade e sexo. Esses campos não identificam uma pessoa. Todas as linhas permanecem na análise. |
| [04 · Auditoria](sql/04_inconsistências.sql) | Contar campos ausentes, datas fora de ordem e grupos coincidentes. Uma linha pode apresentar vários problemas. |

A etapa 02 pressupõe que o campo de violência sexual usa 1 para sim e 2 para não. Confira a codificação da versão consultada antes de interpretar o resultado. Outros valores ficam nulos. Mantenha as tabelas e a visão de coincidências restritas. Evite divulgar células pequenas que possam identificar pessoas.

## Consultas analíticas

- [Ano e sexo](SQL-Analises/Ano%20e%20Sexo.sql) usa a data da notificação. O evento pode ter ocorrido antes.
- [Municípios](SQL-Analises/Municipios.sql) ordena os dez maiores volumes por residência nos cinco anos-calendário até o último ano observado. O último ano pode estar incompleto. Comparar risco entre municípios exigiria denominadores populacionais.
- [Faixas etárias](SQL-Analises/Violencia%20sexual.sql) separa idades desconhecidas e calcula o percentual entre respostas válidas.
- [Série semanal](SQL-Analises/Sazonalidade.sql) usa semanas iniciadas na segunda-feira. A janela de 21 dias entre a primeira e a última segunda-feira exige quatro semanas consecutivas. Uma lacuna pode indicar falha de cobertura, por isso a média fica nula.

## Teste com dados fictícios

Crie o dataset separado `sinan_teste`, execute [amostra.sql](testes/amostra.sql) no lugar da etapa 01 e substitua `sinan_portfolio` por `sinan_teste` nas etapas 02 a 04 e nas consultas analíticas.

| Verificação | Resultado nos sete registros fictícios |
| --- | --- |
| Preservação | 7 linhas após a limpeza e 1 grupo coincidente |
| Qualidade | 2 idades ausentes ou inválidas, 1 data de notificação ausente e 1 encerramento anterior à ocorrência |
| Ano e município | 6 notificações com data |
| Faixa de 60 anos ou mais | 1 registro, nenhuma resposta válida e percentual nulo |
| Média semanal | 1,25 em 22/01/2024 e valor nulo em 05/02/2024 após a lacuna |

Validação local com SQLGlot e DuckDB sobre a amostra sintética. A consulta à fonte pública e a execução nativa no BigQuery ainda precisam ser verificadas. Os números acima servem apenas para testar a lógica.

**Fonte** · Ministério da Saúde, SINAN, via Base dos Dados. [Modelo da tabela pública](https://github.com/basedosdados/pipelines/blob/main/models/br_ms_sinan/br_ms_sinan__microdados_violencia.sql) · [Descrição das colunas](https://github.com/basedosdados/pipelines/blob/main/models/br_ms_sinan/schema.yml)
