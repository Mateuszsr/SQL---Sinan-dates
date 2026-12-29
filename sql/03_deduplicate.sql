-- Auditoria sem exclusão. Coincidência de perfil não identifica uma pessoa.
CREATE OR REPLACE VIEW sinan_portfolio.coincidencias AS
SELECT municipio, data_ocorrencia, idade, sexo, COUNT(*) AS registros
FROM sinan_portfolio.limpa
WHERE municipio IS NOT NULL AND data_ocorrencia IS NOT NULL
  AND idade IS NOT NULL AND sexo <> 'Ignorado'
GROUP BY municipio, data_ocorrencia, idade, sexo
HAVING COUNT(*) > 1;
