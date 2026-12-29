-- Ambiente de teste separado. Execute no lugar do passo 01.
CREATE OR REPLACE TABLE sinan_teste.bruta AS
WITH exemplo AS (
  SELECT 1 AS dia, 8.5 AS idade, ' f ' AS sexo, '1' AS resposta UNION ALL
  SELECT 1, 8.5, 'F', '2' UNION ALL
  SELECT 8, 9.5, 'F', '9' UNION ALL
  SELECT 15, NULL, 'M', '1' UNION ALL
  SELECT 22, 60, 'M', '9' UNION ALL
  SELECT 36, 121, 'I', '2' UNION ALL
  SELECT NULL, 10, 'M', '1'
)
SELECT DATE_ADD(DATE '2024-01-01', INTERVAL (dia - 1) DAY) AS data_notificacao,
       DATE '2024-01-01' AS data_ocorrencia,
       CASE WHEN dia = 8 THEN DATE '2023-12-31' END AS data_encerramento,
       '0000000' AS id_municipio_residencia, idade AS idade_paciente,
       sexo AS sexo_paciente, resposta AS ocorreu_violencia_sexual
FROM exemplo;
