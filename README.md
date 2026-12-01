# Laboratórios SQL · Bootcamp de Análise de Dados — Generation Brasil

Repositório com laboratórios de SQL do **Bootcamp de Análise de Dados da Generation Brasil**, feitos em MySQL. Os exercícios praticam consultas, filtros, agregações, agrupamentos e relacionamentos entre tabelas.

![MySQL](https://img.shields.io/badge/MySQL-4479A1?logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-consultas-blue)
![Generation Brasil](https://img.shields.io/badge/Generation-Brasil-orange)

---

## 🗂️ Estrutura do repositório

```text
.
├── Lab_SQL_1/
│   └── SQL-05_Lab_SQL_1_Arquivo_Unico_PT.sql
├── Lab_SQL_2/
│   └── SQL-08_Lab_SQL_2_Arquivo_Unico_PT.sql
└── README.md
```

Os arquivos SQL completos incluem a preparação do banco e as tarefas. As consultas deste README servem como referência; nos arquivos de exercício, complete as lacunas antes de executar as tarefas.

---

# SQL-05 · Lab SQL 1 — GenSocial

Laboratório de SQL do **Bootcamp de Análise de Dados da Generation Brasil**. Neste exercício, o papel é o de desenvolvedor(a) na **GenSocial**, uma empresa de mídia social, responsável por lidar com os dados dos usuários da rede. A partir de uma tabela existente, são escritas consultas SQL para **calcular, classificar, filtrar e resumir** os dados.

## 📌 Sobre o laboratório

O arquivo `SQL-05_Lab_SQL_1_Arquivo_Unico_PT.sql` substitui os arquivos `table_creation.sql` e `1.sql` a `8.sql` e é dividido em duas partes:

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
source /caminho/para/Lab_SQL_1/SQL-05_Lab_SQL_1_Arquivo_Unico_PT.sql;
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

# SQL-08 · Lab SQL 2 — Análise de vendas com JOIN

Neste laboratório, você trabalha com pedidos, clientes e produtos. As consultas usam `INNER JOIN` para relacionar as tabelas e funções de agregação para analisar vendas, quantidades e receitas.

## 📌 Sobre o laboratório

O arquivo `SQL-08_Lab_SQL_2_Arquivo_Unico_PT.sql` está dividido em duas partes:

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
source /caminho/para/Lab_SQL_2/SQL-08_Lab_SQL_2_Arquivo_Unico_PT.sql;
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

## 🛠️ Tecnologias

- MySQL
- MySQL Command Line Client

## 📚 Referências

- Repositório de referência do curso: [rafaelq80/mysql_ad — lab_01](https://github.com/rafaelq80/mysql_ad/tree/main/lab_01)
- [Documentação oficial do MySQL](https://dev.mysql.com/doc/)

---

Atividades do **Bootcamp de Análise de Dados — Generation Brasil**.
