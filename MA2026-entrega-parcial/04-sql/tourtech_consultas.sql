SELECT 'localidade' AS tabela, COUNT(*) AS linhas FROM localidade 
UNION ALL 
SELECT 'hospedagem', COUNT(*) FROM hospedagem 
UNION ALL 
SELECT 'evento', COUNT(*) FROM evento 
UNION ALL 
SELECT 'avaliacao', COUNT(*) FROM avaliacao 
UNION ALL
SELECT 'calendario', COUNT(*) FROM calendario 
UNION ALL 
SELECT 'turismo', COUNT(*) FROM turismo
UNION ALL 
SELECT 'rejeitados', COUNT(*) FROM rejeitados;

SELECT l.destino, l.municipio,       SUM(t.quantidade_visitantes) AS visitantes FROM turismo AS t JOIN localidade AS l  ON l.id_localidade = t.id_localidade GROUP BY l.destino, l.municipio ORDER BY visitantes DESC;

SELECT l.destino,       SUM(t.quantidade_ocupantes) AS ocupantes,       SUM(t.capacidade_disponivel) AS capacidade,       1.0 * SUM(t.quantidade_ocupantes) /         NULLIF(SUM(t.capacidade_disponivel), 0)         AS taxa_ocupacao_agregada FROM turismo AS t JOIN localidade AS l  ON l.id_localidade = t.id_localidade GROUP BY l.destino;

SELECT c.ano, c.mes,       SUM(t.quantidade_visitantes) AS visitantes FROM calendario AS c LEFT JOIN turismo AS t  ON t.data_ref = c.data_ref GROUP BY c.ano ORDER BY c.ano, c.mes;

SELECT e.nome, e.tipo,       SUM(t.quantidade_visitantes) AS visitantes_registrados,       COUNT(t.id_registro) AS registros FROM turismo AS t JOIN evento AS e  ON e.id_evento = t.id_evento GROUP BY e.nome, e.tipo ORDER BY visitantes_registrados DESC;

SELECT a.classificacao,       SUM(t.quantidade_avaliacoes) AS total_avaliacoes FROM turismo AS t JOIN avaliacao AS a  ON a.id_avaliacao = t.id_avaliacao GROUP BY a.classificacao ORDER BY total_avaliacoes DESC;
