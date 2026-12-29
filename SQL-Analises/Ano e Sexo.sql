SELECT EXTRACT(YEAR FROM data_notificacao) AS ano, sexo, COUNT(*) AS notificacoes
FROM sinan_portfolio.limpa
WHERE data_notificacao IS NOT NULL
GROUP BY ano, sexo
ORDER BY ano, sexo;
