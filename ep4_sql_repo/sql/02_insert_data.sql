-- 02_insert_data.sql
USE loja_pedra_branca;

-- CanalVenda
INSERT INTO CanalVenda (nome_canal) VALUES
('Presencial'),
('WhatsApp'),
('Instagram'),
('iFood');

-- Clientes
INSERT INTO Cliente (nome, telefone, email, data_cadastro) VALUES
('João Silva', '11988880001', 'joao.silva@email.com', '2025-03-10'),
('Maria Oliveira', '21977770002', 'maria.oliveira@email.com', '2025-06-02'),
('Pedro Souza', '11966660003', NULL, '2025-07-15'),
('Loja Empresa Exemplo', '11333330004', 'contato@empresa.com', '2025-08-01');

-- Produtos
INSERT INTO Produto (nome, descricao, preco, categoria) VALUES
('Coxinha', 'Coxinha de frango, 80g', 8.00, 'Salgado'),
('Bolinha de Queijo', 'Bolinha de queijo, 30g', 1.50, 'Petisco'),
('Porção de Batata', 'Porção média de batata frita', 18.00, 'Porção'),
('Esfiha de Carne', 'Esfiha aberta de carne', 6.50, 'Salgado'),
('Pastel de Queijo', 'Pastel assado de queijo', 7.00, 'Salgado');

-- Pedidos
INSERT INTO Pedido (id_cliente, data_pedido, status, valor_total, id_canal) VALUES
(1, '2025-11-25', 'Concluído', 32.50, 2),
(2, '2025-11-26', 'Pendente', 25.50, 1),
(1, '2025-11-27', 'Concluído', 18.00, 4),
(3, '2025-11-28', 'Cancelado', 7.00, 3);

-- ItemPedido (note: subtotal = quantidade * preco na época)
INSERT INTO ItemPedido (id_pedido, id_produto, quantidade, subtotal) VALUES
(1, 1, 2, 16.00),  -- 2 x Coxinha
(1, 2, 6, 9.00),   -- 6 x Bolinha de Queijo
(1, 4, 1, 6.50),   -- 1 x Esfiha
(2, 3, 1, 18.00),  -- 1 x Porção de Batata
(2, 5, 1, 7.50),   -- 1 x Pastel (price later updated; example)
(3, 3, 1, 18.00),  -- pedido 3
(4, 5, 1, 7.00);   -- pedido 4 canceled

-- Pagamento (one payment per pedido as per minimundo assumption)
INSERT INTO Pagamento (id_pedido, tipo_pagamento, valor, data_pagamento, status_pagamento) VALUES
(1, 'Cartão', 32.50, '2025-11-25', 'Concluído'),
(3, 'Dinheiro', 18.00, '2025-11-27', 'Concluído'),
(4, 'Pix', 7.00, '2025-11-28', 'Estornado');
