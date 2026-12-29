-- Os indicadores podem se sobrepor.
SELECT COUNT(*) AS registros,
       COUNT(*) - COUNT(idade) AS idade_ausente_ou_invalida,
       COUNT(*) - COUNT(data_notificacao) AS sem_notificacao,
       COUNT(*) - COUNT(sexual) AS resposta_indefinida,
       COUNTIF(data_encerramento < data_ocorrencia) AS encerramento_antecipado,
       COUNTIF(data_notificacao < data_ocorrencia) AS notificacao_antecipada,
       (SELECT COUNT(*) FROM sinan_portfolio.coincidencias) AS grupos_coincidentes
FROM sinan_portfolio.limpa;
