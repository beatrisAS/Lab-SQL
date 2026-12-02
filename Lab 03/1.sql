-- Tarefa 1: pedidos de produtos que custam mais de R$ 25
USE vendas_lab2_db;
-- Junta pedidos com produtos para ter acesso ao preço de cada produto
SELECT pedidos.id_pedido, pedidos.id_produto, pedidos.quantidade, pedidos.total
FROM pedidos
INNER JOIN produtos ON pedidos.id_produto = produtos.id_produto
-- Filtra só os produtos com preço acima de 25
WHERE produtos.preco > 25
-- Ordena por produto e depois por pedido, como no resultado esperado
ORDER BY pedidos.id_produto, pedidos.id_pedido;
