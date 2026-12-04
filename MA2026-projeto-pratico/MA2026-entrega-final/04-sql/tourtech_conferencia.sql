PRAGMA foreign_keys; 
PRAGMA foreign_key_check; 

SELECT COUNT(*) AS qtd_localidade FROM localidade; 
SELECT COUNT(*) AS qtd_hospedagem FROM hospedagem; 
SELECT COUNT(*) AS qtd_evento FROM evento; 
SELECT COUNT(*) AS qtd_avaliacao FROM avaliacao; 
SELECT COUNT(*) AS qtd_calendario FROM calendario;
SELECT COUNT(*) AS qtd_turismo FROM turismo;
-- IDs de fato sem localidade correspondente 
SELECT t.id_registro FROM turismo AS t LEFT JOIN localidade AS l  ON l.id_localidade = t.id_localidade WHERE l.id_localidade IS NULL;
-- IDs de fato duplicados (deve retornar zero linhas) 
SELECT id_registro, COUNT(*) AS ocorrencias FROM turismo GROUP BY id_registro HAVING COUNT(*) > 1;
