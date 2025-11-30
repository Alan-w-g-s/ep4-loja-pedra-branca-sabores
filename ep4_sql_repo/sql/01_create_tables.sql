-- 01_create_tables.sql
-- MySQL schema for Loja Pedra Branca Sabores (EP4)

DROP DATABASE IF EXISTS loja_pedra_branca;
CREATE DATABASE loja_pedra_branca CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE loja_pedra_branca;

-- Cliente
CREATE TABLE Cliente (
  id_cliente INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(100) NOT NULL,
  telefone VARCHAR(20) NOT NULL,
  email VARCHAR(100),
  data_cadastro DATE NOT NULL DEFAULT (CURRENT_DATE())
) ENGINE=InnoDB;

-- Produto
CREATE TABLE Produto (
  id_produto INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(100) NOT NULL,
  descricao TEXT,
  preco DECIMAL(10,2) NOT NULL,
  categoria VARCHAR(50)
) ENGINE=InnoDB;

-- CanalVenda
CREATE TABLE CanalVenda (
  id_canal INT AUTO_INCREMENT PRIMARY KEY,
  nome_canal VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

-- Pedido
CREATE TABLE Pedido (
  id_pedido INT AUTO_INCREMENT PRIMARY KEY,
  id_cliente INT NOT NULL,
  data_pedido DATE NOT NULL DEFAULT (CURRENT_DATE()),
  status VARCHAR(30) NOT NULL DEFAULT 'Pendente',
  valor_total DECIMAL(10,2) DEFAULT 0.00,
  id_canal INT NOT NULL,
  CONSTRAINT fk_pedido_cliente FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_pedido_canal FOREIGN KEY (id_canal) REFERENCES CanalVenda(id_canal) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ItemPedido (associativa)
CREATE TABLE ItemPedido (
  id_item INT AUTO_INCREMENT PRIMARY KEY,
  id_pedido INT NOT NULL,
  id_produto INT NOT NULL,
  quantidade INT NOT NULL DEFAULT 1,
  subtotal DECIMAL(10,2) NOT NULL,
  CONSTRAINT fk_itempedido_pedido FOREIGN KEY (id_pedido) REFERENCES Pedido(id_pedido) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_itempedido_produto FOREIGN KEY (id_produto) REFERENCES Produto(id_produto) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Pagamento
CREATE TABLE Pagamento (
  id_pagamento INT AUTO_INCREMENT PRIMARY KEY,
  id_pedido INT NOT NULL UNIQUE,
  tipo_pagamento VARCHAR(30) NOT NULL,
  valor DECIMAL(10,2) NOT NULL,
  data_pagamento DATE NOT NULL DEFAULT (CURRENT_DATE()),
  status_pagamento VARCHAR(30) NOT NULL DEFAULT 'Concluído',
  CONSTRAINT fk_pagamento_pedido FOREIGN KEY (id_pedido) REFERENCES Pedido(id_pedido) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Indexes for performance
CREATE INDEX idx_pedido_cliente ON Pedido(id_cliente);
CREATE INDEX idx_itempedido_pedido ON ItemPedido(id_pedido);
CREATE INDEX idx_itempedido_produto ON ItemPedido(id_produto);
