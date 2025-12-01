-- Fase 3: DDL (Data Definition Language) - VERSÃO GARANTIDA
-- Este script foi projetado para contornar problemas de transação do SQLite no DBeaver.

-- 1. INÍCIO DA TRANSAÇÃO E DESATIVAÇÃO DA REGRA DE CHAVES ESTRANGEIRAS
-- O comando PRAGMA foreign_keys = OFF é crucial para a criação.
BEGIN TRANSACTION;
PRAGMA foreign_keys = OFF;

-- -----------------------------------------------------
-- 2. CRIAÇÃO DAS TABELAS (ORDEM POR DEPENDÊNCIA)
-- -----------------------------------------------------

-- Tabela 1: CATEGORIA (Independente)
CREATE TABLE CATEGORIA (
    id_categoria INTEGER PRIMARY KEY,
    nome_categoria VARCHAR(50) NOT NULL UNIQUE
);

-- Tabela 2: CLIENTE (Independente)
CREATE TABLE CLIENTE (
    id_cliente INTEGER PRIMARY KEY,
    nome_cliente VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    telefone VARCHAR(20),
    endereco TEXT
);

-- Tabela 3: PRODUTO (Depende de CATEGORIA)
CREATE TABLE PRODUTO (
    id_produto INTEGER PRIMARY KEY,
    nome_produto VARCHAR(100) NOT NULL,
    descricao TEXT,
    preco REAL NOT NULL,
    estoque INTEGER NOT NULL,
    id_categoria INTEGER NOT NULL,

    FOREIGN KEY (id_categoria) REFERENCES CATEGORIA (id_categoria)
);

-- Tabela 4: PEDIDO (Depende de CLIENTE)
CREATE TABLE PEDIDO (
    id_pedido INTEGER PRIMARY KEY,
    id_cliente INTEGER NOT NULL,
    data_pedido DATETIME DEFAULT CURRENT_TIMESTAMP,
    status_pedido VARCHAR(20) NOT NULL DEFAULT 'Pendente',

    FOREIGN KEY (id_cliente) REFERENCES CLIENTE (id_cliente)
);

-- Tabela 5: PAGAMENTO (Depende de PEDIDO)
CREATE TABLE PAGAMENTO (
    id_pagamento INTEGER PRIMARY KEY,
    id_pedido INTEGER NOT NULL UNIQUE,
    data_pagamento DATETIME DEFAULT CURRENT_TIMESTAMP,
    metodo_pagamento VARCHAR(50) NOT NULL,
    valor_total REAL NOT NULL,
    status_pagamento VARCHAR(20) NOT NULL DEFAULT 'Processando',

    FOREIGN KEY (id_pedido) REFERENCES PEDIDO (id_pedido)
);

-- Tabela 6: PEDIDO_ITEM (Depende de PEDIDO e PRODUTO)
CREATE TABLE PEDIDO_ITEM (
    id_pedido_item INTEGER PRIMARY KEY,
    id_pedido INTEGER NOT NULL,
    id_produto INTEGER NOT NULL,
    quantidade INTEGER NOT NULL,
    preco_unitario_na_compra REAL NOT NULL,

    FOREIGN KEY (id_pedido) REFERENCES PEDIDO (id_pedido),
    FOREIGN KEY (id_produto) REFERENCES PRODUTO (id_produto)
);


-- 3. FIM DA TRANSAÇÃO E REATIVAÇÃO DA REGRA DE CHAVES ESTRANGEIRAS
-- COMMIT salva todas as alterações de uma vez.
COMMIT;
PRAGMA foreign_keys = ON;

-- FIM DO SCRIPT DDL
PRAGMA foreign_keys = OFF
COMMIT;;
SELECT * FROM CLIENTE;