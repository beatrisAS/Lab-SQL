-- Tarefa 4: clientes com pelo menos 2 pedidos em dezembro de 2023,
-- sendo cada pedido de mais de R$ 100
USE vendas_lab2_db;

SELECT clientes.nome_cliente, COUNT(pedidos.id_pedido) AS total_pedidos
FROM pedidos
INNER JOIN clientes ON pedidos.id_cliente = clientes.id_cliente
-- O WHERE filtra os pedidos ANTES de contar: só entram os de dez/2023 acima de R$ 100
WHERE pedidos.data_pedido BETWEEN '2023-12-01' AND '2023-12-31'
  AND pedidos.total > 100
GROUP BY clientes.id_cliente, clientes.nome_cliente
-- O HAVING filtra DEPOIS de contar: mantém só quem tem 2 ou mais pedidos qualificados
HAVING COUNT(pedidos.id_pedido) >= 2
ORDER BY clientes.id_cliente;
