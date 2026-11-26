CREATE DATABASE petshop_dt
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE petshop_dt;

CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT,
    nome VARCHAR(120) NOT NULL,
    telefone VARCHAR(20) NULL,
    bairro VARCHAR(100) NULL,
    data_cadastro DATE NOT NULL,
    PRIMARY KEY (id_cliente)
);

CREATE TABLE pets (
    id_pet INT AUTO_INCREMENT,
    id_cliente INT NOT NULL,
    nome_pet VARCHAR(100) NOT NULL,
    especie VARCHAR(50) NULL,
    raca VARCHAR(50) NULL,
    porte VARCHAR(20) NULL,
    PRIMARY KEY (id_pet),
    CONSTRAINT fk_pets_id_cliente
        FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);

CREATE TABLE catalogo (
    id_item INT AUTO_INCREMENT,
    nome_item VARCHAR(150) NOT NULL,
    tipo VARCHAR(20) NOT NULL,
    categoria VARCHAR(50) NULL,
    preco_venda DECIMAL(10,2) NOT NULL,
    custo DECIMAL(10,2) NULL,
    PRIMARY KEY (id_item)
);

CREATE TABLE vendas (
    id_venda INT AUTO_INCREMENT,
    data_venda DATETIME NOT NULL,
    id_cliente INT NOT NULL,
    id_pet INT NOT NULL,
    forma_pagamento VARCHAR(50) NULL,
    PRIMARY KEY (id_venda),
    CONSTRAINT fk_vendas_id_cliente
        FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
    CONSTRAINT fk_vendas_id_pet
        FOREIGN KEY (id_pet) REFERENCES pets(id_pet)
);

CREATE TABLE itens_venda (
    id_item_venda INT AUTO_INCREMENT,
    id_venda INT NOT NULL,
    id_item INT NOT NULL,
    quantidade INT NOT NULL,
    valor_unitario DECIMAL(10,2) NULL,
    PRIMARY KEY (id_item_venda),
    CONSTRAINT fk_itens_venda_id_venda
        FOREIGN KEY (id_venda) REFERENCES vendas(id_venda),
    CONSTRAINT fk_itens_venda_id_item
        FOREIGN KEY (id_item) REFERENCES catalogo(id_item)
);

-- DML: Inserção de dados
INSERT INTO clientes (nome, telefone, bairro, data_cadastro) VALUES
('Mariana Silva', '(11) 98765-4321', 'Centro', '2026-01-10'),
('Carlos Eduardo Souza', '(11) 99123-4567', 'Jardim América', '2026-02-05'),
('Fernanda Costa', '(11) 97654-3210', 'Vila Nova', '2026-03-12');

INSERT INTO catalogo (nome_item, tipo, categoria, preco_venda, custo) VALUES
('Banho e Tosa Completa', 'Serviço', 'Estética', 95.00, 30.00),
('Ração Premium Cães Adultos 15kg', 'Produto', 'Alimentação', 210.00, 145.00),
('Consulta Veterinária', 'Serviço', 'Saúde', 150.00, 60.00),
('Areia Higiênica Gatos 4kg', 'Produto', 'Higiene', 38.00, 19.00);

INSERT INTO pets (id_cliente, nome_pet, especie, raca, porte) VALUES
(1, 'Thor', 'Cachorro', 'Golden Retriever', 'Grande'),
(2, 'Mia', 'Gato', 'Siamês', 'Pequeno'),
(3, 'Bob', 'Cachorro', 'Shih-tzu', 'Pequeno');

INSERT INTO vendas (data_venda, id_cliente, id_pet, forma_pagamento) VALUES
('2026-03-15 10:30:00', 1, 1, 'Cartão de Crédito'),
('2026-03-16 14:15:00', 2, 2, 'Pix'),
('2026-03-18 09:45:00', 3, 3, 'Cartão de Débito'),
('2026-04-02 16:00:00', 1, 1, 'Pix');

INSERT INTO itens_venda (id_venda, id_item, quantidade, valor_unitario) VALUES
(1, 1, 1, 95.00),
(1, 2, 1, 210.00),
(2, 3, 1, 150.00),
(2, 4, 2, 38.00),
(3, 1, 1, 95.00),
(4, 1, 1, 95.00);

