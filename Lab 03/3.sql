-- Tarefa 3: total de vendas por produto e classificação da receita
USE vendas_lab2_db;

SELECT produtos.nome_produto,
       -- Soma o valor de todos os pedidos de cada produto
       SUM(pedidos.total) AS total_vendas,
       -- Acima de R$ 300 é "Receita Alta"; caso contrário, "Receita Baixa"
       CASE
           WHEN SUM(pedidos.total) > 300 THEN 'Receita Alta'
           ELSE 'Receita Baixa'
       END AS categoria_receita
FROM pedidos
INNER JOIN produtos ON pedidos.id_produto = produtos.id_produto
-- Agrupa por produto para calcular a soma de cada um
GROUP BY produtos.id_produto, produtos.nome_produto
ORDER BY produtos.nome_produto;
