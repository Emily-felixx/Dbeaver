-- ATIVIDADE 8: CRUD Completo na Tabela CLIENTE (Usando cliente_id)
-- Este script garante a compatibilidade com a coluna 'cliente_id' do seu ambiente.

-- 1. ESTRUTURA (DROP & CREATE)
-- Tenta deletar a tabela antiga para garantir que a nova estrutura seja criada sem conflitos.
DROP TABLE IF EXISTS CLIENTE;

-- Cria a tabela CLIENTE com o campo chave (PRIMARY KEY) chamado 'cliente_id'.
CREATE TABLE IF NOT EXISTS CLIENTE (
    cliente_id INTEGER PRIMARY KEY, -- Corrigido para cliente_id
    nome TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    telefone TEXT,
    data_cadastro DATE
);

-- 2. INSERIR DADOS (INSERT/CREATE)
-- Adiciona 4 registros novos à tabela.
INSERT INTO CLIENTE (nome, email, telefone, data_cadastro) VALUES
    ('Ana Silva', 'ana.silva@email.com', '11987654321', '2024-10-25'),
    ('Bruno Costa', 'bruno.costa@email.com', '21912345678', '2024-10-26'),
    ('Carla Mendes', 'carla.mendes@email.com', '31998765432', '2024-10-27'),
    ('Daniel Oliveira', 'daniel.oli@email.com', '41911223344', '2024-10-28');

-- 3. CONSULTAR DADOS (READ)
-- Consulta simples para ver todos os clientes inseridos.
SELECT * FROM CLIENTE;

-- 4. ATUALIZAR DADOS (UPDATE)
-- Modifica o 'nome' e 'email' do cliente com o ID número 3 (cliente_id = 3).
UPDATE CLIENTE
SET
    nome = 'Carla Mendes Atualizada',
    email = 'carla.atualizada@novoemail.com'
WHERE cliente_id = 3; -- CORRIGIDO

-- 5. VERIFICAÇÃO PÓS-UPDATE (READ)
-- Busca o registro que acabou de ser modificado para confirmar a alteração.
SELECT * FROM CLIENTE
WHERE cliente_id = 3; -- CORRIGIDO

-- 6. DELETAR DADOS (DELETE)
-- Remove o cliente com o ID número 4 (cliente_id = 4) da tabela.
DELETE FROM CLIENTE
WHERE cliente_id = 4; -- CORRIGIDO

-- 7. CONSULTA FINAL (READ)
-- Exibe todos os registros restantes para confirmar a exclusão.
SELECT * FROM CLIENTE;

-- 8. CONSULTA CONDICIONAL (READ)
-- Exibe clientes cujo nome começa com 'A' ou 'B'.
SELECT nome, telefone FROM CLIENTE
WHERE nome LIKE 'A%' OR nome LIKE 'B%';
PRAGMA table_info(CLIENTE);
