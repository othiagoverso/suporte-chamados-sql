CREATE DATABASE suporte_chamados;
USE suporte_chamados;

CREATE TABLE cliente (
  id_cliente INT PRIMARY KEY,
  nome        VARCHAR(100) NOT NULL,
  telefone    VARCHAR(20),
  email       VARCHAR(100),
  empresa     VARCHAR(100)
);

CREATE TABLE tecnico (
  id_tecnico INT PRIMARY KEY,
  nome        VARCHAR(100) NOT NULL,
  especialidade VARCHAR(100)
);

CREATE TABLE categoria_problema (
  id_categoria   INT PRIMARY KEY,
  nome_categoria VARCHAR(100) NOT NULL,
  descricao      VARCHAR(255)
);

CREATE TABLE chamado (
  id_chamado    INT PRIMARY KEY,
  id_cliente    INT NOT NULL,
  id_tecnico    INT NOT NULL,
  id_categoria  INT NOT NULL,
  data_abertura DATETIME NOT NULL,
  data_fechamento DATETIME,
  status        VARCHAR(30) NOT NULL,
  CONSTRAINT fk_chamado_cliente   FOREIGN KEY (id_cliente)   REFERENCES cliente(id_cliente),
  CONSTRAINT fk_chamado_tecnico   FOREIGN KEY (id_tecnico)   REFERENCES tecnico(id_tecnico),
  CONSTRAINT fk_chamado_categoria FOREIGN KEY (id_categoria) REFERENCES categoria_problema(id_categoria)
);

CREATE TABLE acao_atendimento (
  id_acao     INT PRIMARY KEY,
  id_chamado  INT NOT NULL,
  data_hora   DATETIME NOT NULL,
  descricao   TEXT,
  tipo_acao   VARCHAR(50),
  CONSTRAINT fk_acao_chamado FOREIGN KEY (id_chamado) REFERENCES chamado(id_chamado)
);

CREATE TABLE anexo (
  id_anexo    INT PRIMARY KEY,
  id_chamado  INT NOT NULL,
  nome_arquivo  VARCHAR(150),
  tipo_arquivo  VARCHAR(50),
  caminho_arquivo VARCHAR(255),
  CONSTRAINT fk_anexo_chamado FOREIGN KEY (id_chamado) REFERENCES chamado(id_chamado)
);

CREATE TABLE avaliacao (
  id_avaliacao INT PRIMARY KEY,
  id_chamado   INT NOT NULL,
  nota         INT,
  comentario   TEXT,
  CONSTRAINT fk_avaliacao_chamado FOREIGN KEY (id_chamado) REFERENCES chamado(id_chamado)
);
