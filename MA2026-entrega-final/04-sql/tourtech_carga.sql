-- =============================================================
-- staging importadas dos CSVs da Etapa 2 (Seção 4.1 do guia)
-- O script pode ser reexecutado: ele esvazia as tabelas antes.
-- =============================================================
PRAGMA foreign_keys = ON;

INSERT INTO localidade  (id_localidade, destino, municipio, regiao) 
SELECT  
  ID_Localidade, destino, município, regiao 
FROM stg_localidade;

INSERT INTO hospedagem (id_hospedagem, tipo_hospedagem, id_localidade, capacidade) 
SELECT  
  ID_Hospedagem, tipo_de_hospedagem, iD_Localidade, capacidade 
FROM stg_hospedagem;

INSERT INTO evento (id_evento, nome, tipo, id_localidade, data_inicio, data_fim) 
SELECT  
  ID_Evento, nome, tipo, ID_Localidade, data_inicio, data_fim 
FROM stg_evento;

INSERT INTO avaliacao (id_avaliacao, nota, classificacao, periodo, origem_avaliacao) 
SELECT  
  ID_Avaliacao, Nota, classificao, periodo, origem_avaliacao
FROM stg_avaliacao;

INSERT INTO calendario (data_ref, data, ano, mes, trimestre, sazonalidade) 
SELECT  
  ID_Calendario, data, mes, trimestre, ano, sazionalidade 
FROM stg_calendario;

INSERT INTO hotelaria (id_hotelaria, cnpj, nome, sobre, qtd_Visitantes_mensais, qtd_avaliacoes, id_localidade, id_hospedagem, id_avaliacao) 
SELECT  
  ID_Hotelaria, cNPJ, nome, sobre, qtd_Visitantes_mensais, qtd_avaliacoes, ID_Localidade, ID_Hospedagem, ID_Avaliacao
FROM stg_hotelaria;

INSERT INTO turismo (id_registro, data_ref ,id_localidade, id_hospedagem, id_evento, id_avaliacao, quantidade_visitantes, quantidade_ocupantes, capacidade_disponivel, taxa_ocupacao, quantidade_avaliacoes) 
SELECT  
  ID_Registro, ID_Calendario, ID_Localidade, ID_Hospedagem, ID_Evento, ID_Avaliacao, quantidade_de_Visitantes, quantidade_de_Ocupantes, capacidade_Disponivel, taxa_de_Ocupacao, quantidade_de_Avaliacoes 
FROM stg_turismo;
