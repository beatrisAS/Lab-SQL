-- Tarefa 2: quantidade total de produtos pedidos por cliente
USE vendas_lab2_db;
-- Junta pedidos com clientes para trazer o nome de cada cliente
SELECT clientes.nome_cliente, SUM(pedidos.quantidade) AS quantidade_total
FROM pedidos
INNER JOIN clientes ON pedidos.id_cliente = clientes.id_cliente
-- Agrupa por cliente para somar as quantidades de cada um
GROUP BY clientes.id_cliente, clientes.nome_cliente
-- Maior quantidade primeiro; em caso de empate, ordem alfabética do nome
ORDER BY quantidade_total DESC, clientes.nome_cliente;
