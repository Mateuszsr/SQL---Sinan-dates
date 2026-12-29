-- Exibe somente semanas observadas. Sem quatro semanas contíguas, a média é nula.
WITH semanal AS (
  SELECT DATE_TRUNC(data_notificacao, WEEK(MONDAY)) AS semana,
         COUNT(*) AS notificacoes
  FROM sinan_portfolio.limpa
  WHERE data_notificacao IS NOT NULL
  GROUP BY semana
)
SELECT semana, notificacoes,
       CASE WHEN COUNT(*) OVER janela = 4
            THEN AVG(notificacoes) OVER janela END AS media_4_semanas
FROM semanal
WINDOW janela AS (ORDER BY UNIX_DATE(semana) RANGE BETWEEN 21 PRECEDING AND CURRENT ROW)
ORDER BY semana;
