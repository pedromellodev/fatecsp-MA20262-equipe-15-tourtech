PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS localidade;
DROP TABLE IF EXISTS hospedagem;
DROP TABLE IF EXISTS evento;
DROP TABLE IF EXISTS avaliacao;
DROP TABLE IF EXISTS calendario;
DROP TABLE IF EXISTS hotelaria;
DROP TABLE IF EXISTS rejeitados;
DROP TABLE IF EXISTS evento_externo;
DROP TABLE IF EXISTS turismo;
DROP TABLE IF EXISTS stg_hotelaria;
DROP TABLE IF EXISTS stg_evento;
DROP TABLE IF EXISTS stg_hospedagem;
DROP TABLE IF EXISTS stg_localidade;
DROP TABLE IF EXISTS stg_turismo;
DROP TABLE IF EXISTS stg_avaliacao;
DROP TABLE IF EXISTS stg_calendario;

--------------------------------------------------------------
-- 1) Dimensões / cadastros
-- -------------------------------------------------------------

CREATE TABLE localidade (  
    id_localidade TEXT NOT NULL PRIMARY KEY,  
    destino TEXT NOT NULL,  
    municipio TEXT,  
    regiao TEXT 
); 

CREATE TABLE hospedagem (  
    id_hospedagem TEXT NOT NULL PRIMARY KEY,  
    tipo_hospedagem TEXT NOT NULL,  
    id_localidade TEXT,  
    capacidade INTEGER, 
    FOREIGN KEY (id_localidade) 
        REFERENCES localidade(id_localidade) 

); 

CREATE TABLE evento (  
    id_evento TEXT NOT NULL PRIMARY KEY,  
    nome TEXT NOT NULL,  
    tipo TEXT,  
    id_localidade TEXT,  
    data_inicio TEXT,  
    data_fim TEXT,  
    FOREIGN KEY (id_localidade) 
        REFERENCES localidade(id_localidade) 
); 

CREATE TABLE avaliacao (  
    id_avaliacao TEXT NOT NULL PRIMARY KEY,  
    nota REAL,  
    classificacao TEXT,  
    periodo TEXT,  
    origem_avaliacao TEXT 
); 

CREATE TABLE calendario (  
    data_ref TEXT NOT NULL PRIMARY KEY,  
    data TEXT,
    ano INTEGER,  
    mes TEXT,  
    trimestre TEXT,  
    sazonalidade TEXT 
);

CREATE TABLE hotelaria (
    id_hotelaria TEXT NOT NULL PRIMARY KEY,
    cnpj TEXT,
    nome TEXT,
    sobre TEXT,
    qtd_Visitantes_mensais INTEGER,
    qtd_avaliacoes REAL,
    id_localidade TEXT,
    id_hospedagem TEXT,
    id_avaliacao TEXT,
    FOREIGN KEY (id_localidade) 
        REFERENCES localidade(id_localidade),
    FOREIGN KEY (id_hospedagem) 
        REFERENCES hospedagem(id_hospedagem), 
    FOREIGN KEY (id_avaliacao) 
        REFERENCES avaliacao(id_avaliacao) 
);

CREATE TABLE rejeitados (  id_registro TEXT,  problema TEXT );



-- -------------------------------------------------------------
-- 2) Fatos
-- -------------------------------------------------------------

-- Reservada para API
CREATE TABLE evento_externo (
    id_evento_Externo TEXT PRIMARY KEY,
    id_localidade TEXT NOT NULL,
    Nome_Evento TEXT NOT NULL,
    Categoria TEXT,
    Data_Inicio TEXT,
    Data_Fim TEXT,
    Publico_Estimado INTEGER,
    Latitude REAL,
    Longitude REAL,
    Fonte_API TEXT,
    Data_Coleta TEXT,
    URL_Origem TEXT,

    FOREIGN KEY (id_localidade)
        REFERENCES localidade (id_localidade)
);

CREATE TABLE turismo (  
    id_registro TEXT NOT NULL PRIMARY KEY,  
    data_ref TEX,
    id_localidade TEXT NOT NULL,  
    id_hospedagem TEXT,  
    id_evento TEXT,  
    id_avaliacao TEXT,  
    quantidade_visitantes INTEGER,  
    quantidade_ocupantes INTEGER,  
    capacidade_disponivel INTEGER,  
    taxa_ocupacao REAL,  
    quantidade_avaliacoes INTEGER,  
    FOREIGN KEY (data_ref) 
        REFERENCES calendario(data_ref),  
    FOREIGN KEY (id_localidade) 
        REFERENCES localidade(id_localidade),  
    FOREIGN KEY (id_hospedagem) 
        REFERENCES hospedagem(id_hospedagem),  
    FOREIGN KEY (id_evento) 
        REFERENCES evento(id_evento),  
    FOREIGN KEY (id_avaliacao) 
        REFERENCES avaliacao(id_avaliacao),  
    CHECK (quantidade_visitantes IS NULL OR quantidade_visitantes >= 0),  
    CHECK (quantidade_ocupantes IS NULL OR quantidade_ocupantes >= 0),  
    CHECK (capacidade_disponivel IS NULL OR capacidade_disponivel >= 0),  
    CHECK (quantidade_avaliacoes IS NULL OR quantidade_avaliacoes >= 0) 
);

-- -------------------------------------------------------------
-- 3) Índices nas chaves estrangeiras (JOINs mais rápidos)
-- -------------------------------------------------------------
CREATE INDEX ix_turismo_localidade  ON turismo(id_localidade); 
CREATE INDEX ix_turismo_data  ON turismo(data_ref); 
CREATE INDEX ix_turismo_hospedagem  ON turismo(id_hospedagem); 
CREATE INDEX ix_turismo_evento  ON turismo(id_evento); 
CREATE INDEX ix_turismo_avaliacao  ON turismo(id_avaliacao);
CREATE INDEX idx_evento_externo_localidade ON evento_externo (ID_Localidade);

-- -------------------------------------------------------------
-- 4) Staging: recebem os CSVs exatamente como vieram (só TEXT)
-- Mesma ordem de colunas dos CSVs exportados da Etapa 2.
-- -------------------------------------------------------------

CREATE TABLE stg_localidade (
    ID_Localidade TEXT,
    destino TEXT,
    município TEXT,
    regiao TEXT
);

CREATE TABLE stg_calendario (
    ID_Calendario TEXT,
    data TEXT,
    mes TEXT,
    trimestre TEXT,
    ano TEXT,
    sazionalidade TEXT
);

CREATE TABLE stg_avaliacao (
    ID_Avaliacao TEXT,
    Nota TEXT,
    classificao TEXT,
    periodo TEXT,
    origem_avaliacao TEXT
);

CREATE TABLE  stg_hospedagem (
    ID_Hospedagem TEXT,
    tipo_de_Hospedagem TEXT,
    iD_Localidade TEXT,
    capacidade TEXT
);

CREATE TABLE stg_evento (
    ID_Evento TEXT,
    nome TEXT,
    tipo TEXT,
    ID_Localidade TEXT,
    data_Inicio TEXT,
    data_Fim TEXT
);

CREATE TABLE stg_hotelaria (
    ID_Hotelaria TEXT,
    cNPJ TEXT,
    nome TEXT,
    sobre TEXT,
    qtd_Visitantes_mensais TEXT,
    qtd_avaliacoes TEXT,
    ID_Localidade TEXT,
    ID_Hospedagem TEXT,
    ID_Avaliacao TEXT
);

CREATE TABLE stg_turismo (
    ID_Registro TEXT,
    ID_Calendario TEXT,
    ID_Localidade TEXT,
    ID_Hospedagem TEXT,
    ID_Evento TEXT,
    ID_Avaliacao TEXT,
    quantidade_de_Visitantes TEXT,
    quantidade_de_Ocupantes TEXT,
    capacidade_Disponivel TEXT,
    taxa_de_Ocupacao TEXT,
    quantidade_de_Avaliacoes TEXT
);
