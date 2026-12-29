WITH faixas AS (
  SELECT CASE
           WHEN idade IS NULL THEN 'Ignorada'
           WHEN idade < 10 THEN '00-09'
           WHEN idade < 20 THEN '10-19'
           WHEN idade < 40 THEN '20-39'
           WHEN idade < 60 THEN '40-59'
           ELSE '60+'
         END AS faixa, sexual
  FROM sinan_portfolio.limpa
)
SELECT faixa, COUNT(*) AS total, COUNT(sexual) AS validas,
       COUNT(*) - COUNT(sexual) AS indefinidas,
       COUNTIF(sexual = 1) AS positivas,
       ROUND(100 * AVG(sexual), 2) AS percentual_entre_validas
FROM faixas
GROUP BY faixa
ORDER BY faixa;
