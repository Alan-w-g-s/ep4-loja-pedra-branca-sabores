-- 03_select_queries.sql
USE loja_pedra_branca;

-- 1) Listar pedidos com cliente, canal e valor total (JOIN + ORDER BY)
SELECT p.id_pedido, c.nome AS cliente, cv.nome_canal AS canal, p.data_pedido, p.status, p.valor_total
FROM Pedido p
JOIN Cliente c ON p.id_cliente = c.id_cliente
JOIN CanalVenda cv ON p.id_canal = cv.id_canal
ORDER BY p.data_pedido DESC
LIMIT 20;

-- 2) Total de vendas por produto (JOIN + GROUP BY + ORDER BY)
SELECT pr.id_produto, pr.nome AS produto, SUM(i.quantidade) AS unidades_vendidas, SUM(i.subtotal) AS faturamento
FROM ItemPedido i
JOIN Produto pr ON i.id_produto = pr.id_produto
GROUP BY pr.id_produto, pr.nome
ORDER BY faturamento DESC
LIMIT 10;

-- 3) Vendas por canal de venda (JOIN + GROUP BY)
SELECT cv.nome_canal, COUNT(p.id_pedido) AS num_pedidos, SUM(p.valor_total) AS faturamento_total
FROM Pedido p
JOIN CanalVenda cv ON p.id_canal = cv.id_canal
GROUP BY cv.nome_canal
ORDER BY faturamento_total DESC;

-- 4) Itens de um pedido específico (WHERE + JOIN)
SELECT i.id_item, i.id_pedido, pr.nome AS produto, i.quantidade, i.subtotal
FROM ItemPedido i
JOIN Produto pr ON i.id_produto = pr.id_produto
WHERE i.id_pedido = 1;

-- 5) Clientes que ainda não têm email cadastrado (WHERE)
SELECT id_cliente, nome, telefone, email FROM Cliente WHERE email IS NULL;
