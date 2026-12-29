-- Execute em um dataset privado chamado sinan_portfolio.
CREATE OR REPLACE TABLE sinan_portfolio.bruta AS
SELECT data_notificacao, data_ocorrencia, data_encerramento,
       id_municipio_residencia, idade_paciente, sexo_paciente,
       ocorreu_violencia_sexual
FROM `basedosdados.br_ms_sinan.microdados_violencia`;

-- Confira as categorias antes de interpretar os indicadores.
SELECT ocorreu_violencia_sexual, COUNT(*) AS registros
FROM sinan_portfolio.bruta
GROUP BY ocorreu_violencia_sexual;
