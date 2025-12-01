-- Script de Inserção de Dados para o E-Commerce Simplificado

-- INSERIR DADOS EM CATEGORIA
INSERT INTO CATEGORIA (Nome) VALUES ('Eletrônicos');
INSERT INTO CATEGORIA (Nome) VALUES ('Livros');
INSERT INTO CATEGORIA (Nome) VALUES ('Vestuário');
INSERT INTO CATEGORIA (Nome) VALUES ('Alimentos');

-- INSERIR DADOS EM PRODUTO
-- Produto 1: Smartphone (Eletrônicos, id=1)
INSERT INTO PRODUTO (Nome, Descricao, Preco, Categoria_id) VALUES ('Smartphone Pro X', 'Último modelo, 128GB, Tela OLED', 3500.00, 1);
-- Produto 2: O Guia do Mochileiro (Livros, id=2)
INSERT INTO PRODUTO (Nome, Descricao, Preco, Categoria_id) VALUES ('A Arte da Guerra', 'Livro de estratégia clássico', 35.50, 2);
-- Produto 3: T-Shirt Básica (Vestuário, id=3)
INSERT INTO PRODUTO (Nome, Descricao, Preco, Categoria_id) VALUES ('Camiseta Algodão Branca', '100% algodão, modelo unissex', 59.90, 3);
-- Produto 4: Café Gourmet (Alimentos, id=4)
INSERT INTO PRODUTO (Nome, Descricao, Preco, Categoria_id) VALUES ('Café Arábica Torrado', 'Grãos selecionados, 500g', 45.00, 4);
-- Produto 5: Fone de Ouvido (Eletrônicos, id=1)
INSERT INTO PRODUTO (Nome, Descricao, Preco, Categoria_id) VALUES ('Headset Bluetooth', 'Cancelamento de ruído, 20h bateria', 450.00, 1);

-- INSERIR DADOS EM ENDERECO
INSERT INTO ENDERECO (Rua, Cidade, Estado, CEP) VALUES ('Rua das Flores, 123', 'São Paulo', 'SP', '01000-000');
INSERT INTO ENDERECO (Rua, Cidade, Estado, CEP) VALUES ('Av. Brasil, 45', 'Rio de Janeiro', 'RJ', '20000-000');
INSERT INTO ENDERECO (Rua, Cidade, Estado, CEP) VALUES ('Travessa da Paz, 77', 'Belo Horizonte', 'MG', '30000-000');

-- INSERIR DADOS EM CLIENTE
-- Cliente 1: João Silva, Endereco_id=1
INSERT INTO CLIENTE (Nome, Email, Telefone, Endereco_id) VALUES ('João Silva', 'joao.silva@email.com', '11988887777', 1);
-- Cliente 2: Maria Santos, Endereco_id=2
INSERT INTO CLIENTE (Nome, Email, Telefone, Endereco_id) VALUES ('Maria Santos', 'maria.santos@email.com', '21999996666', 2);
-- Cliente 3: Pedro Souza, Endereco_id=3
INSERT INTO CLIENTE (Nome, Email, Telefone, Endereco_id) VALUES ('Pedro Souza', 'pedro.souza@email.com', '31977775555', 3);

-- INSERIR DADOS EM PEDIDO
-- Pedido 1: Cliente 1 (João), Endereço 1 (SP), Total de 3559.90
INSERT INTO PEDIDO (Cliente_id, Endereco_id, Data_Pedido, Status, Total) VALUES (1, 1, '2025-05-10', 'Finalizado', 3559.90);
-- Pedido 2: Cliente 2 (Maria), Endereço 2 (RJ), Total de 450.00
INSERT INTO PEDIDO (Cliente_id, Endereco_id, Data_Pedido, Status, Total) VALUES (2, 2, '2025-05-15', 'Processando', 450.00);
-- Pedido 3: Cliente 3 (Pedro), Endereço 3 (MG), Total de 80.50
INSERT INTO PEDIDO (Cliente_id, Endereco_id, Data_Pedido, Status, Total) VALUES (3, 3, '2025-05-20', 'Finalizado', 80.50);

-- INSERIR DADOS EM PEDIDO_ITEM
-- Itens do Pedido 1 (João):
-- Item 1.1: Produto 1 (Smartphone), Quantidade 1
INSERT INTO PEDIDO_ITEM (Pedido_id, Produto_id, Quantidade, Preco_Unitario) VALUES (1, 1, 1, 3500.00);
-- Item 1.2: Produto 3 (T-Shirt), Quantidade 1
INSERT INTO PEDIDO_ITEM (Pedido_id, Produto_id, Quantidade, Preco_Unitario) VALUES (1, 3, 1, 59.90);

-- Itens do Pedido 2 (Maria):
-- Item 2.1: Produto 5 (Fone de Ouvido), Quantidade 1
INSERT INTO PEDIDO_ITEM (Pedido_id, Produto_id, Quantidade, Preco_Unitario) VALUES (2, 5, 1, 450.00);

-- Itens do Pedido 3 (Pedro):
-- Item 3.1: Produto 2 (Livro), Quantidade 1
INSERT INTO PEDIDO_ITEM (Pedido_id, Produto_id, Quantidade, Preco_Unitario) VALUES (3, 2, 1, 35.50);
-- Item 3.2: Produto 4 (Café), Quantidade 1
INSERT INTO PEDIDO_ITEM (Pedido_id, Produto_id, Quantidade, Preco_Unitario) VALUES (3, 4, 1, 45.00);