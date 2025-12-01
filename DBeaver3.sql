-- 1. DESTRÓI a tabela CLIENTE se ela já existir. 
-- Isso garante que possamos recriá-la do zero sem erros de "tabela já existe".
DROP TABLE IF EXISTS CLIENTE;

-- 2. CRIAÇÃO da Tabela
CREATE TABLE CLIENTE (
    cliente_id VARCHAR(5) PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    idade INT
);

-- 3. INSERÇÃO de Dados (Populando a tabela)
INSERT INTO CLIENTE (cliente_id, nome, email, idade) 
VALUES ('C001', 'João Silva', 'joao.silva@exemplo.com', 35);

INSERT INTO CLIENTE (cliente_id, nome, email, idade) 
VALUES ('C002', 'Maria Oliveira', 'maria.oliveria@exemplo.com', 28);

INSERT INTO CLIENTE (cliente_id, nome, email, idade) 
VALUES ('C003', 'Pedro Souza', 'pedro.souza@exemplo.com', 42);

-- FIM DA CONFIGURAÇÃO. 
-- Se a execução acima não deu erro, a tabela CLIENTE está pronta para consultas!