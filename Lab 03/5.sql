-- Tarefa 5: cada pedido com nome do cliente abreviado, produto e total
USE vendas_lab2_db;

SELECT pedidos.id_pedido,
       -- Pega os 3 primeiros caracteres do nome (a partir da posição 1)
       SUBSTRING(clientes.nome_cliente, 1, 3) AS nome_cliente_abreviado,
       produtos.nome_produto,
       pedidos.total
FROM pedidos
-- Primeiro JOIN: traz o nome do cliente
INNER JOIN clientes ON pedidos.id_cliente = clientes.id_cliente
-- Segundo JOIN: traz o nome do produto
INNER JOIN produtos ON pedidos.id_produto = produtos.id_produto
-- Ordena por produto e depois por pedido, como no resultado esperado
ORDER BY produtos.nome_produto, pedidos.id_pedido;
