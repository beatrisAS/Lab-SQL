-- Tarefa 6: quantidade total pedida por produto, com o nome em minúsculas
USE vendas_lab2_db;

-- LOWER converte o nome do produto para minúsculas
SELECT LOWER(produtos.nome_produto) AS nome_produto_minusculo,
       -- Soma as quantidades pedidas de cada produto
       SUM(pedidos.quantidade) AS quantidade_total_pedida
FROM pedidos
INNER JOIN produtos ON pedidos.id_produto = produtos.id_produto
-- Agrupa por produto
GROUP BY produtos.id_produto, produtos.nome_produto
-- Ordena pelo nome do produto
ORDER BY produtos.nome_produto;
