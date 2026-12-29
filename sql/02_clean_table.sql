CREATE OR REPLACE TABLE sinan_portfolio.limpa AS
SELECT data_notificacao, data_ocorrencia, data_encerramento,
       NULLIF(TRIM(id_municipio_residencia), '') AS municipio,
       CASE WHEN idade_paciente BETWEEN 0 AND 120 THEN idade_paciente END AS idade,
       CASE UPPER(TRIM(sexo_paciente))
         WHEN 'M' THEN 'M' WHEN 'MASCULINO' THEN 'M'
         WHEN 'F' THEN 'F' WHEN 'FEMININO' THEN 'F'
         ELSE 'Ignorado'
       END AS sexo,
       -- Hipótese de codificação SINAN. Confirmar no dicionário da versão usada.
       CASE TRIM(ocorreu_violencia_sexual)
         WHEN '1' THEN 1 WHEN '2' THEN 0
       END AS sexual
FROM sinan_portfolio.bruta;
