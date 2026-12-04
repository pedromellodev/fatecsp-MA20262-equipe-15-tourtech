CREATE VIEW IF NOT EXISTS vw_turismo_analitico AS 
SELECT  
  t.id_registro,  
  c.data_ref, 
  c.ano, 
  c.mes,  
  c.trimestre, 
  c.sazonalidade,  
  l.id_localidade, 
  l.destino, 
  l.municipio, 
  l.regiao,  
  h.id_hospedagem, 
  h.tipo_hospedagem,  
  e.id_evento, 
  e.nome AS nome_evento, 
  e.tipo AS tipo_evento,  
  a.id_avaliacao, 
  a.nota,
  a.classificacao,  
  t.quantidade_visitantes,  
  t.quantidade_ocupantes,  
  t.capacidade_disponivel,  
  t.taxa_ocupacao,  
  t.quantidade_avaliacoes 
FROM turismo AS t 
LEFT JOIN calendario AS c ON c.data_ref = t.data_ref 
LEFT JOIN localidade AS l ON l.id_localidade = t.id_localidade 
LEFT JOIN hospedagem AS h ON h.id_hospedagem = t.id_hospedagem 
LEFT JOIN evento AS e ON e.id_evento = t.id_evento 
LEFT JOIN avaliacao AS a ON a.id_avaliacao = t.id_avaliacao;
