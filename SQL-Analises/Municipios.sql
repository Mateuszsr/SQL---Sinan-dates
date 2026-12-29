-- Últimos cinco anos-calendário até o ano máximo observado, inclusive.
WITH base AS (
  SELECT municipio, EXTRACT(YEAR FROM data_notificacao) AS ano
  FROM sinan_portfolio.limpa
), limite AS (SELECT MAX(ano) AS fim FROM base)
SELECT municipio, fim - 4 AS ano_inicial, fim AS ano_final, COUNT(*) AS notificacoes
FROM base CROSS JOIN limite
WHERE ano BETWEEN fim - 4 AND fim AND municipio IS NOT NULL
GROUP BY municipio, fim
ORDER BY notificacoes DESC, municipio
LIMIT 10;
