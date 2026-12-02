# Laboratórios SQL · Bootcamp de Análise de Dados — Generation Brasil

Repositório com laboratórios e avaliação de SQL do **Bootcamp de Análise de Dados da Generation Brasil**, feitos em MySQL. Os exercícios praticam consultas, filtros, agregações, agrupamentos, relacionamentos entre tabelas, classificações com `CASE` e funções de texto.

![MySQL](https://img.shields.io/badge/MySQL-4479A1?logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-consultas-blue)
![Generation Brasil](https://img.shields.io/badge/Generation-Brasil-orange)

---

## 🗂️ Estrutura do repositório

```text
.
├── Lab 01/
│   └── Lab_SQL_1.sql
├── Lab 02/
│   └── Lab_SQL_2.sql
├── Avaliacao_SQL_12/
│   ├── 1.sql
│   ├── 2.sql
│   ├── 3.sql
│   ├── 4.sql
│   ├── 5.sql
│   └── 6.sql
└── README.md
```

Os arquivos SQL completos incluem a preparação do banco e as tarefas. As consultas deste README servem como referência; nos arquivos de exercício, complete as lacunas antes de executar as tarefas.

A **Avaliação SQL-12** reutiliza o banco `vendas_lab2_db` criado no Lab 02 (SQL-08) e tem **um arquivo por tarefa** (`1.sql` a `6.sql`), cada um contendo apenas a consulta correspondente.

---

# SQL-05 · Lab 01 — GenSocial

Laboratório de SQL do **Bootcamp de Análise de Dados da Generation Brasil**. Neste exercício, o papel é o de desenvolvedor(a) na **GenSocial**, uma empresa de mídia social, responsável por lidar com os dados dos usuários da rede. A partir de uma tabela existente, são escritas consultas SQL para **calcular, classificar, filtrar e resumir** os dados.

## 📌 Sobre o laboratório

O arquivo `Lab_SQL_1` substitui os arquivos `table_creation.sql` e `1.sql` a `8.sql` e é dividido em duas partes:

| Parte | Conteúdo |
|---|---|
| **Parte 0 — Preparação** | Cria o banco `midia_social_db`, a tabela `dados_usuarios` e insere os dados dos usuários. Nada precisa ser alterado. |
| **Parte 1 — Tarefas** | 8 tarefas para consultar, filtrar, agregar e resumir os dados. |

## 🎯 Conceitos praticados

- Seleção de colunas com `SELECT`
- Ordenação com `ORDER BY` (`DESC`)
- Filtros com `WHERE` e operadores lógicos (`AND`)
- Funções de agregação: `COUNT`, `SUM` e `AVG`
- Agrupamento com `GROUP BY`
- Limitação de resultados com `LIMIT`

## 🚀 Como executar o Lab 01

No **MySQL Command Line Client**, execute o arquivo completo:

```sql
source /caminho/para/Lab_SQL_1/Lab_SQL_1;
```

No Windows, use barras `/` no caminho ou escape as barras invertidas. O arquivo cria e seleciona `midia_social_db` na Parte 0.

## 📖 Dicionário de dados do Lab 01

| Português (usado no lab) | Inglês (nome original) | Descrição |
|---|---|---|
| `midia_social_db` | `social_media_db` | Banco de dados da GenSocial, que armazena os dados do laboratório. |
| `dados_usuarios` | `user_data` | Tabela com um registro para cada usuário da rede social. |

| Coluna | Inglês | Tipo | Descrição |
|---|---|---|---|
| `id_usuario` | `User_ID` | `INT` (PK, auto incremento) | Identificador único do usuário. |
| `nome_conta` | `Account_Name` | `VARCHAR(100)` | Nome da conta (@) na rede social. |
| `nome_usuario` | `User_Name` | `VARCHAR(100)` | Nome completo da pessoa. |
| `idade` | `Age` | `INT` | Idade do usuário, em anos. |
| `genero` | `Gender` | `VARCHAR(10)` | Gênero do usuário: `Feminino`, `Masculino` ou `Outro`. |
| `data_ingresso` | `Date_Joined` | `DATE` | Data de ingresso na rede social (AAAA-MM-DD). |
| `publicacoes` | `Posts` | `INT` | Quantidade de publicações feitas pelo usuário. |
| `curtidas` | `Likes` | `INT` | Quantidade de curtidas recebidas pelo usuário. |
| `seguidores` | `Followers` | `INT` | Quantidade de pessoas que seguem o usuário. |
| `seguindo` | `Following` | `INT` | Quantidade de contas que o usuário segue. |

### Aliases usados no Lab 01

| Alias | Uso |
|---|---|
| `total_usuarios` | Tarefa 4: total de usuários contado com `COUNT`. |
| `total_curtidas` | Tarefa 5: soma de curtidas por gênero, com `SUM`. |
| `total_publicacoes` | Tarefa 6: soma das publicações, com `SUM`. |
| `media_curtidas` | Tarefa 7: média de curtidas, com `AVG`. |

## 📝 Tarefas do Lab 01

### Tarefa 1
Obter os nomes das contas e o número de seguidores, em ordem decrescente.

```sql
SELECT nome_conta, seguidores
FROM dados_usuarios
ORDER BY seguidores DESC;
```

| nome_conta | seguidores |
|---|---:|
| sunset_lover | 400 |
| sky_wanderer | 350 |
| neon_ninja | 250 |
| starlight_dancer | 200 |
| zen_master | 150 |

### Tarefa 2
Recuperar as contas de usuárias do gênero feminino que ingressaram antes de 2020.

```sql
SELECT nome_conta
FROM dados_usuarios
WHERE genero = 'Feminino'
  AND data_ingresso < '2020-01-01';
```

| nome_conta |
|---|
| sunset_lover |

### Tarefa 3
Encontrar usuários com mais de 100 publicações e menos de 500 curtidas.

```sql
SELECT nome_conta, publicacoes, curtidas
FROM dados_usuarios
WHERE publicacoes > 100
  AND curtidas < 500;
```

| nome_conta | publicacoes | curtidas |
|---|---:|---:|
| starlight_dancer | 120 | 450 |

### Tarefa 4
Contar usuários que ingressaram após 1º de janeiro de 2020.

```sql
SELECT COUNT(id_usuario) AS total_usuarios
FROM dados_usuarios
WHERE data_ingresso > '2020-01-01';
```

| total_usuarios |
|---:|
| 2 |

### Tarefa 5
Agrupar usuários por gênero e somar as curtidas.

```sql
SELECT genero, SUM(curtidas) AS total_curtidas
FROM dados_usuarios
GROUP BY genero;
```

| genero | total_curtidas |
|---|---:|
| Feminino | 1250 |
| Masculino | 1200 |
| Outro | 600 |

### Tarefa 6
Somar as publicações de todos os usuários.

```sql
SELECT SUM(publicacoes) AS total_publicacoes
FROM dados_usuarios;
```

| total_publicacoes |
|---:|
| 645 |

### Tarefa 7
Calcular a média de curtidas para usuários com mais de 200 seguidores, agrupada por quantidade de seguidores.

```sql
SELECT AVG(curtidas) AS media_curtidas
FROM dados_usuarios
WHERE seguidores > 200
GROUP BY seguidores;
```

| media_curtidas |
|---:|
| 600.0000 |
| 900.0000 |
| 800.0000 |

> A consulta agrupa por `seguidores`, por isso retorna uma média para cada valor de seguidores que atende ao filtro.

### Tarefa 8
Obter as contas e curtidas dos três usuários com mais curtidas.

```sql
SELECT nome_conta, curtidas
FROM dados_usuarios
ORDER BY curtidas DESC
LIMIT 3;
```

| nome_conta | curtidas |
|---|---:|
| sky_wanderer | 900 |
| sunset_lover | 800 |
| neon_ninja | 600 |

---

# SQL-08 · Lab 02 — Análise de vendas com JOIN

Neste laboratório, você trabalha com pedidos, clientes e produtos. As consultas usam `INNER JOIN` para relacionar as tabelas e funções de agregação para analisar vendas, quantidades e receitas.

## 📌 Sobre o laboratório

O arquivo `Lab_SQL_2` está dividido em duas partes:

| Parte | Conteúdo |
|---|---|
| **Parte 0 — Preparação** | Cria o banco `vendas_lab2_db`, as tabelas `produtos`, `clientes` e `pedidos`, e insere os dados de exemplo. |
| **Parte 1 — Tarefas** | 5 exercícios sobre vendas por cliente, produtos, datas e receita. Complete as lacunas no arquivo de exercício. |

## 🎯 Conceitos praticados

- Relacionamentos com `INNER JOIN` e chaves (`id_cliente`, `id_produto`)
- Agregações com `SUM` e `COUNT`
- Agrupamento com `GROUP BY`
- Ordenação com `ORDER BY ... DESC`
- Seleção dos primeiros resultados com `LIMIT`

## 🚀 Como executar o Lab 02

No **MySQL Command Line Client**, execute o arquivo completo:

```sql
source /caminho/para/Lab 02/Lab_SQL_2;
```

A Parte 0 cria e seleciona o banco `vendas_lab2_db`, apaga tabelas antigas do laboratório e recria as tabelas com seus dados. Execute a preparação novamente apenas se quiser reconstruir os dados de exemplo.

## 📖 Dicionário de dados do Lab 02

| Tabela | Descrição |
|---|---|
| `produtos` | Cadastro dos produtos vendidos. |
| `clientes` | Cadastro dos clientes. |
| `pedidos` | Pedidos realizados, com data, cliente, produto, quantidade e total. |

| Tabela | Coluna | Tipo | Descrição |
|---|---|---|---|
| `produtos` | `id_produto` | `INT` (PK) | Identificador único do produto. |
| `produtos` | `nome_produto` | `VARCHAR(100)` | Nome do produto. |
| `produtos` | `preco` | `DECIMAL(10,2)` | Preço unitário do produto. |
| `clientes` | `id_cliente` | `INT` (PK) | Identificador único do cliente. |
| `clientes` | `nome_cliente` | `VARCHAR(100)` | Nome completo do cliente. |
| `pedidos` | `id_pedido` | `INT` (PK) | Identificador único do pedido. |
| `pedidos` | `data_pedido` | `DATE` | Data em que o pedido foi feito. |
| `pedidos` | `id_cliente` | `INT` (FK) | Cliente que fez o pedido; referência a `clientes.id_cliente`. |
| `pedidos` | `id_produto` | `INT` (FK) | Produto comprado; referência a `produtos.id_produto`. |
| `pedidos` | `quantidade` | `INT` | Unidades compradas no pedido. |
| `pedidos` | `total` | `DECIMAL(10,2)` | Valor total do pedido. |

## 📝 Tarefas do Lab 02

### Tarefa 1
Qual é o valor total das vendas para cada cliente?

```sql
SELECT
    c.nome_cliente,
    SUM(p.total) AS total_vendas
FROM pedidos AS p
INNER JOIN clientes AS c
    ON p.id_cliente = c.id_cliente
GROUP BY
    c.nome_cliente;
```

| nome_cliente | total_vendas |
|---|---:|
| John Doe | 500.00 |
| Jane Smith | 500.00 |
| Bob Johnson | 240.00 |
| Alice Brown | 640.00 |
| Mary Davis | 240.00 |

### Tarefa 2
Qual produto teve a maior quantidade de unidades vendidas?

```sql
SELECT
    pr.nome_produto,
    SUM(p.quantidade) AS quantidade_total
FROM pedidos AS p
INNER JOIN produtos AS pr
    ON p.id_produto = pr.id_produto
GROUP BY
    pr.nome_produto
ORDER BY
    quantidade_total DESC
LIMIT 1;
```

| nome_produto | quantidade_total |
|---|---:|
| Produto A | 40 |

### Tarefa 3
Qual é a receita total gerada por cada produto?

```sql
SELECT
    pr.nome_produto,
    SUM(p.total) AS receita_total
FROM pedidos AS p
INNER JOIN produtos AS pr
    ON p.id_produto = pr.id_produto
GROUP BY
    pr.nome_produto;
```

| nome_produto | receita_total |
|---|---:|
| Produto A | 800.00 |
| Produto B | 330.00 |
| Produto C | 640.00 |
| Produto D | 350.00 |

### Tarefa 4
Quantos pedidos foram feitos em cada data?

```sql
SELECT
    data_pedido,
    COUNT(*) AS total_pedidos
FROM pedidos
GROUP BY
    data_pedido;
```

| data_pedido | total_pedidos |
|---|---:|
| 2023-12-01 | 1 |
| 2023-12-02 | 1 |
| 2023-12-03 | 2 |
| 2023-12-05 | 1 |
| 2023-12-06 | 1 |
| 2023-12-07 | 1 |
| 2023-12-08 | 1 |
| 2023-12-09 | 1 |

### Tarefa 5
Quais são os três principais clientes em valor total de vendas?

```sql
SELECT
    c.nome_cliente,
    SUM(p.total) AS total_vendas
FROM pedidos AS p
INNER JOIN clientes AS c
    ON p.id_cliente = c.id_cliente
GROUP BY
    c.nome_cliente
ORDER BY
    total_vendas DESC,
    c.nome_cliente ASC
LIMIT 3;
```

| nome_cliente | total_vendas |
|---|---:|
| Alice Brown | 640.00 |
| Jane Smith | 500.00 |
| John Doe | 500.00 |

> Jane Smith e John Doe têm o mesmo total. `c.nome_cliente ASC` desempata em ordem alfabética; sem esse critério, a ordem entre eles pode variar.

---

# SQL-12 · Avaliação de Conclusão de Módulo — Consultas de vendas

Avaliação final do módulo de SQL. O cenário é o de um conjunto de dados de vendas armazenado em um banco SQL, com detalhes dos pedidos, dos clientes e dos produtos. A tarefa é analisar esses dados para obter insights sobre o desempenho de vendas, usando todos os conceitos vistos até aqui.

## 📌 Sobre a avaliação

A avaliação usa o banco **`vendas_lab2_db`**, criado no Lab 02 (SQL-08), com as tabelas `pedidos`, `clientes` e `produtos`. Cada uma das 6 tarefas fica em um arquivo próprio, escrito do zero:

| Arquivo | Tarefa |
|---|---|
| `Avaliacao_SQL_12/1.sql` | Pedidos de produtos com preço acima de R$ 25 |
| `Avaliacao_SQL_12/2.sql` | Quantidade total pedida por cliente |
| `Avaliacao_SQL_12/3.sql` | Total de vendas por produto e classificação da receita |
| `Avaliacao_SQL_12/4.sql` | Clientes com pelo menos 2 pedidos qualificados em dez/2023 |
| `Avaliacao_SQL_12/5.sql` | Pedidos com nome do cliente abreviado |
| `Avaliacao_SQL_12/6.sql` | Quantidade pedida por produto, com nome em minúsculas |

Os nomes das colunas do resultado seguem exatamente os do resultado esperado, usando apelidos com `AS`.

## 🎯 Conceitos praticados

- Filtros com `WHERE` e `BETWEEN`
- `INNER JOIN` entre duas e três tabelas
- Agregações com `SUM` e `COUNT`
- Agrupamento com `GROUP BY` e filtro de grupos com `HAVING`
- Classificação condicional com `CASE WHEN`
- Funções de texto: `SUBSTRING` e `LOWER`
- Ordenação com `ORDER BY`

## 🚀 Como executar a Avaliação

Primeiro, garanta que o banco do Lab 02 existe (execute a Parte 0 do arquivo `Lab_SQL_2`, se necessário). Depois, no **MySQL Command Line Client**:

```sql
USE vendas_lab2_db;
source /caminho/para/Avaliacao_SQL_12/1.sql;
```

Repita o comando `source` para `2.sql` até `6.sql`.

## 📖 Dicionário de dados

As tabelas e colunas são as mesmas do [Lab 02](#-dicionário-de-dados-do-lab-02). Os apelidos (aliases) usados nos resultados são:

| Alias | Inglês (nome original) | Uso |
|---|---|---|
| `quantidade_total` | `TotalQuantity` | Tarefa 2: soma das quantidades pedidas por cliente, com `SUM`. |
| `total_vendas` | `TotalSales` | Tarefa 3: soma do valor dos pedidos por produto, com `SUM`. |
| `categoria_receita` | `RevenueCategory` | Tarefa 3: "Receita Alta" (acima de R$ 300) ou "Receita Baixa", com `CASE`. |
| `total_pedidos` | `OrderCount` | Tarefa 4: número de pedidos qualificados por cliente, com `COUNT`. |
| `nome_cliente_abreviado` | `ShortCustomerName` | Tarefa 5: três primeiros caracteres do nome do cliente, com `SUBSTRING`. |
| `nome_produto_minusculo` | `ProductNameLower` | Tarefa 6: nome do produto em minúsculas, com `LOWER`. |
| `quantidade_total_pedida` | `TotalQuantityOrdered` | Tarefa 6: soma das quantidades pedidas por produto, com `SUM`. |

Nomes dos produtos nos dados: Produto A (1001, R$ 20,00), Produto B (1002, R$ 30,00), Produto C (1003, R$ 40,00) e Produto D (1004, R$ 50,00).

## 📝 Tarefas da Avaliação

### Tarefa 1
Obter todos os pedidos de produtos que custam mais de R$ 25, exibindo `id_pedido`, `id_produto`, `quantidade` e `total`.

```sql
SELECT pedidos.id_pedido, pedidos.id_produto, pedidos.quantidade, pedidos.total
FROM pedidos
INNER JOIN produtos ON pedidos.id_produto = produtos.id_produto
WHERE produtos.preco > 25
ORDER BY pedidos.id_produto, pedidos.id_pedido;
```

| id_pedido | id_produto | quantidade | total |
|---:|---:|---:|---:|
| 2 | 1002 | 5 | 150.00 |
| 7 | 1002 | 6 | 180.00 |
| 4 | 1003 | 8 | 240.00 |
| 8 | 1003 | 10 | 400.00 |
| 6 | 1004 | 7 | 350.00 |

### Tarefa 2
Listar cada cliente e a quantidade total de produtos solicitados, ordenados pela maior quantidade total.

```sql
SELECT clientes.nome_cliente, SUM(pedidos.quantidade) AS quantidade_total
FROM pedidos
INNER JOIN clientes ON pedidos.id_cliente = clientes.id_cliente
GROUP BY clientes.id_cliente, clientes.nome_cliente
ORDER BY quantidade_total DESC, clientes.nome_cliente;
```

| nome_cliente | quantidade_total |
|---|---:|
| John Doe | 25 |
| Alice Brown | 18 |
| Jane Smith | 12 |
| Mary Davis | 12 |
| Bob Johnson | 9 |

> Jane Smith e Mary Davis empatam com 12; `clientes.nome_cliente` desempata em ordem alfabética.

### Tarefa 3
Exibir o nome de cada produto, seu total de vendas e classificá-lo como "Receita Alta" se o total de vendas exceder R$ 300; caso contrário, "Receita Baixa".

```sql
SELECT produtos.nome_produto,
       SUM(pedidos.total) AS total_vendas,
       CASE
           WHEN SUM(pedidos.total) > 300 THEN 'Receita Alta'
           ELSE 'Receita Baixa'
       END AS categoria_receita
FROM pedidos
INNER JOIN produtos ON pedidos.id_produto = produtos.id_produto
GROUP BY produtos.id_produto, produtos.nome_produto
ORDER BY produtos.nome_produto;
```

| nome_produto | total_vendas | categoria_receita |
|---|---:|---|
| Produto A | 800.00 | Receita Alta |
| Produto B | 330.00 | Receita Alta |
| Produto C | 640.00 | Receita Alta |
| Produto D | 350.00 | Receita Alta |

### Tarefa 4
Encontrar clientes que fizeram pelo menos dois pedidos em dezembro de 2023, com cada pedido totalizando mais de R$ 100. Exibir seus nomes e o número de pedidos qualificados.

```sql
SELECT clientes.nome_cliente, COUNT(pedidos.id_pedido) AS total_pedidos
FROM pedidos
INNER JOIN clientes ON pedidos.id_cliente = clientes.id_cliente
WHERE pedidos.data_pedido BETWEEN '2023-12-01' AND '2023-12-31'
  AND pedidos.total > 100
GROUP BY clientes.id_cliente, clientes.nome_cliente
HAVING COUNT(pedidos.id_pedido) >= 2
ORDER BY clientes.id_cliente;
```

| nome_cliente | total_pedidos |
|---|---:|
| John Doe | 2 |
| Jane Smith | 2 |
| Alice Brown | 2 |

> O `WHERE` filtra os pedidos antes da contagem (só dezembro de 2023 e acima de R$ 100); o `HAVING` mantém apenas os clientes com 2 ou mais pedidos qualificados. Bob Johnson fica de fora porque só um dos pedidos dele passa de R$ 100.

### Tarefa 5
Listar cada pedido com os três primeiros caracteres do nome do cliente, o nome do produto e o valor total do pedido.

```sql
SELECT pedidos.id_pedido,
       SUBSTRING(clientes.nome_cliente, 1, 3) AS nome_cliente_abreviado,
       produtos.nome_produto,
       pedidos.total
FROM pedidos
INNER JOIN clientes ON pedidos.id_cliente = clientes.id_cliente
INNER JOIN produtos ON pedidos.id_produto = produtos.id_produto
ORDER BY produtos.nome_produto, pedidos.id_pedido;
```

| id_pedido | nome_cliente_abreviado | nome_produto | total |
|---:|---|---|---:|
| 1 | Joh | Produto A | 200.00 |
| 3 | Bob | Produto A | 60.00 |
| 5 | Joh | Produto A | 300.00 |
| 9 | Mar | Produto A | 240.00 |
| 2 | Jan | Produto B | 150.00 |
| 7 | Bob | Produto B | 180.00 |
| 4 | Ali | Produto C | 240.00 |
| 8 | Ali | Produto C | 400.00 |
| 6 | Jan | Produto D | 350.00 |

### Tarefa 6
Agrupar os pedidos pelo nome do produto, converter os nomes dos produtos para minúsculas e mostrar a quantidade total pedida para cada produto, ordenando pelo nome do produto.

```sql
SELECT LOWER(produtos.nome_produto) AS nome_produto_minusculo,
       SUM(pedidos.quantidade) AS quantidade_total_pedida
FROM pedidos
INNER JOIN produtos ON pedidos.id_produto = produtos.id_produto
GROUP BY produtos.id_produto, produtos.nome_produto
ORDER BY produtos.nome_produto;
```

| nome_produto_minusculo | quantidade_total_pedida |
|---|---:|
| produto a | 40 |
| produto b | 11 |
| produto c | 18 |
| produto d | 7 |

> Nos arquivos `.sql` da avaliação, as consultas também trazem comentários explicando cada parte.

---

## 🛠️ Tecnologias

- MySQL
- MySQL Command Line Client

## 📚 Referências

- Repositório de referência do curso: [rafaelq80/mysql_ad — lab_01](https://github.com/rafaelq80/mysql_ad/tree/main/lab_01)
- [Documentação oficial do MySQL](https://dev.mysql.com/doc/)

---

Atividades do **Bootcamp de Análise de Dados — Generation Brasil**.