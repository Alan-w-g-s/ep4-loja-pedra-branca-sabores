-- 04_updates.sql
USE loja_pedra_branca;

-- 1) Atualizar status do pedido 2 para 'Concluído' e ajustar valor_total
UPDATE Pedido SET status = 'Concluído', valor_total = 25.50 WHERE id_pedido = 2;

-- 2) Corrigir preço do produto id_produto = 5 (Pastel de Queijo) para 7.50
UPDATE Produto SET preco = 7.50 WHERE id_produto = 5;

-- 3) Atualizar telefone do cliente 3
UPDATE Cliente SET telefone = '11966660099' WHERE id_cliente = 3;
