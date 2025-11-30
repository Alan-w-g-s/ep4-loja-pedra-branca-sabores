-- 05_deletes.sql
USE loja_pedra_branca;

-- IMPORTANT: Respect referential integrity. When removing an order, remove related items/payments first if necessary.

-- 1) Deletar pagamento do pedido 4 (ex.: estornado) e depois o pedido 4
DELETE FROM Pagamento WHERE id_pedido = 4;
DELETE FROM Pedido WHERE id_pedido = 4;

-- 2) Remover itens do pedido 2, depois remover o pedido 2 (ex.: cancelamento manual)
DELETE FROM ItemPedido WHERE id_pedido = 2;
DELETE FROM Pedido WHERE id_pedido = 2;

-- 3) Remover um produto que virou item obsoleto: primeiro remover itens associados (se existirem), depois remover produto
DELETE FROM ItemPedido WHERE id_produto = 4;
DELETE FROM Produto WHERE id_produto = 4;
