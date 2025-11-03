-- #######################################################
-- ARQUITETURA DE BANCO DE DADOS: DEPOSITO ALIANÇA
-- #######################################################

-- 1. CRIAÇÃO E SELEÇÃO DO BANCO DE DADOS
CREATE DATABASE IF NOT EXISTS deposito_alianca_db;
USE deposito_alianca_db;

-- 2. CRIAÇÃO DAS TABELAS COM RELACIONAMENTOS DEFINIDOS
-- 2.1. Categorias (Tabela de Referência Principal)
CREATE TABLE Categorias (
    id_categoria INT PRIMARY KEY AUTO_INCREMENT,
    nome_categoria VARCHAR(50) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- 2.2. Materiais (Depende de Categorias)
CREATE TABLE Materiais (
    id_material INT PRIMARY KEY AUTO_INCREMENT,
    nome_material VARCHAR(100) NOT NULL,
    unidade_medida VARCHAR(20) NOT NULL,
    preco_unitario DECIMAL(10, 2) NOT NULL,
    estoque_atual INT NOT NULL DEFAULT 0,
    id_categoria INT NOT NULL,
    FOREIGN KEY (id_categoria) REFERENCES Categorias(id_categoria)
) ENGINE=InnoDB;

-- 2.3. Clientes (Tabela de Informações Pessoais)
CREATE TABLE Clientes (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    sobrenome VARCHAR(100) NOT NULL,
    cpf_cnpj VARCHAR(18) UNIQUE,
    telefone VARCHAR(15),
    email VARCHAR(100)
) ENGINE=InnoDB;

-- 2.4. Pedidos (Depende de Clientes)
CREATE TABLE Pedidos (
    id_pedido INT PRIMARY KEY AUTO_INCREMENT,
    id_cliente INT NOT NULL,
    data_pedido DATE NOT NULL,
    valor_total DECIMAL(10, 2) NOT NULL,
    status_pedido ENUM('Processando', 'Enviado', 'Entregue', 'Cancelado') NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente)
) ENGINE=InnoDB;

-- 2.5. Itens_Pedido (Tabela N:N, depende de Pedidos e Materiais)
CREATE TABLE Itens_Pedido (
    id_item_pedido INT PRIMARY KEY AUTO_INCREMENT,
    id_pedido INT NOT NULL,
    id_material INT NOT NULL,
    quantidade DECIMAL(10, 2) NOT NULL,
    preco_na_compra DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (id_pedido) REFERENCES Pedidos(id_pedido),
    FOREIGN KEY (id_material) REFERENCES Materiais(id_material),
    UNIQUE KEY uk_pedido_material (id_pedido, id_material)
) ENGINE=InnoDB;

-- #######################################################
-- 3. INSERÇÃO DE DADOS DE REFERÊNCIA
-- #######################################################

-- 3.1. Inserção das Categorias (Estrutura, Intermediário, Acabamento)
INSERT INTO Categorias (nome_categoria) VALUES
('Estrutura'),
('Intermediário'),
('Acabamento');

-- 3.2. Inserção de 10 Clientes
INSERT INTO Clientes (nome, sobrenome, cpf_cnpj, telefone, email) VALUES
('Ana', 'Souza', '111.111.111-11', '(31) 99876-5432', 'ana.souza@email.com'),
('Bruno', 'Ferreira', '222.222.222-22', '(31) 98765-4321', 'bruno.ferreira@email.com'),
('Carla', 'Oliveira', '333.333.333-33', '(31) 97654-3210', 'carla.o@email.com'),
('Daniel', 'Santos', '444.444.444-44', '(31) 96543-2109', 'daniel.santos@email.com'),
('Eliane', 'Gomes', '555.555.555-55', '(31) 95432-1098', 'eliane.gomes@email.com'),
('Construtora Alfa', 'Ltda', '01.234.567/0001-89', '(31) 3333-4444', 'compras@alfa.com'),
('Fernando', 'Costa', '666.666.666-66', '(31) 94321-0987', 'fernando.costa@email.com'),
('Giovana', 'Almeida', '777.777.777-77', '(31) 93210-9876', 'giovana.a@email.com'),
('Incorporadora Beta', 'S.A.', '09.876.543/0001-21', '(31) 2222-1111', 'contato@beta.com'),
('Heitor', 'Mendes', '888.888.888-88', '(31) 92109-8765', 'heitor.m@email.com');

-- 3.3. Inserção de 10 Materiais
-- NOTA: O id_categoria é baseado na ordem de inserção em Categorias (1=Estrutura, 2=Intermediário, 3=Acabamento)
INSERT INTO Materiais (nome_material, unidade_medida, preco_unitario, estoque_atual, id_categoria) VALUES
('Cimento Portland CP-II 50kg', 'saco', 45.00, 500, 1),      -- Estrutura
('Areia Média', 'm3', 120.00, 300, 1),                      -- Estrutura
('Brita Nº 1', 'm3', 150.00, 250, 1),                       -- Estrutura
('Vergalhão CA-50 10mm', 'barra', 35.00, 1000, 1),          -- Estrutura
('Tijolo Cerâmico 6 Furos', 'milheiro', 750.00, 10000, 2),  -- Intermediário
('Tubos PVC Água Fria 25mm', 'barra', 25.00, 800, 2),        -- Intermediário
('Caixa de Luz 4x2', 'unidade', 3.50, 1500, 2),             -- Intermediário
('Piso Porcelanato 60x60', 'm2', 65.00, 900, 3),            -- Acabamento
('Tinta Acrílica Branca 18L', 'lata', 350.00, 150, 3),      -- Acabamento
('Fechadura Externa Inox', 'unidade', 85.00, 200, 3);       -- Acabamento

-- 3.4. Inserção de 10 Pedidos
INSERT INTO Pedidos (id_cliente, data_pedido, valor_total, status_pedido) VALUES
(1, '2025-01-15', 545.00, 'Entregue'),
(6, '2025-01-16', 8250.00, 'Entregue'),
(2, '2025-01-18', 150.00, 'Processando'),
(4, '2025-01-20', 1050.00, 'Enviado'),
(8, '2025-01-22', 700.00, 'Entregue'),
(9, '2025-01-25', 15000.00, 'Processando'),
(3, '2025-02-01', 90.00, 'Cancelado'),
(7, '2025-02-05', 420.00, 'Entregue'),
(5, '2025-02-10', 320.00, 'Enviado'),
(10, '2025-02-15', 175.00, 'Processando');

-- 3.5. Inserção dos Itens de Pedido (Detalhes dos 10 pedidos)
INSERT INTO Itens_Pedido (id_pedido, id_material, quantidade, preco_na_compra) VALUES
-- Pedido 1
(1, 1, 10, 45.00), -- 10 Cimento
(1, 9, 1, 350.00), -- 1 Tinta
-- Pedido 2
(2, 5, 10, 750.00), -- 10 Milheiros de Tijolo
(2, 4, 100, 7.50),  -- 100 Vergalhões
-- Pedido 3
(3, 2, 1, 150.00), -- 1m3 Areia
-- Pedido 4
(4, 8, 15, 65.00), -- 15m2 Porcelanato
(4, 6, 10, 7.50),  -- 10 Tubos PVC
-- Pedido 5
(5, 7, 50, 3.50), -- 50 Caixas de Luz
(5, 10, 5, 85.00), -- 5 Fechaduras
-- Pedido 6
(6, 1, 100, 45.00), -- 100 Cimento
(6, 3, 50, 150.00), -- 50m3 Brita
(6, 9, 20, 350.00), -- 20 Tinta
-- Pedido 7
(7, 1, 2, 45.00), -- 2 Cimento
-- Pedido 8
(8, 8, 6, 65.00), -- 6m2 Porcelanato
-- Pedido 9
(9, 4, 10, 32.00), -- 10 Vergalhões
-- Pedido 10
(10, 7, 5, 35.00); -- 5 Caixas de Luz

select * from  categorias;
select * from clientes;
select * from itens_pedido;
select * from  materiais;
select * from  pedidos;