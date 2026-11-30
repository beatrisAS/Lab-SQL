# SQL-05 · Lab SQL 1 — GenSocial

Laboratório de SQL do **Bootcamp de Análise de Dados da Generation Brasil**. Neste exercício, o papel é o de desenvolvedor(a) na **GenSocial**, uma empresa de mídia social, responsável por lidar com os dados dos usuários da rede. A partir de uma tabela existente, são escritas consultas SQL para **calcular, classificar, filtrar e resumir** os dados.

![MySQL](https://img.shields.io/badge/MySQL-4479A1?logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-consultas-blue)
![Generation Brasil](https://img.shields.io/badge/Generation-Brasil-orange)

---

## 📌 Sobre o laboratório

O arquivo `SQL-05_Lab_SQL_1_Arquivo_Unico_PT.sql` substitui os arquivos `table_creation.sql` e `1.sql` a `8.sql` e é dividido em duas partes:

| Parte | Conteúdo |
|---|---|
| **Parte 0 — Preparação** | Cria o banco `midia_social_db`, a tabela `dados_usuarios` e insere os dados dos usuários. Nada precisa ser alterado. |
| **Parte 1 — Tarefas** | 8 tarefas, cada uma com a consulta completa e o resultado esperado conforme o guia do laboratório. |

## 🎯 Conceitos praticados

- Seleção de colunas com `SELECT`
- Ordenação com `ORDER BY` (`DESC`)
- Filtros com `WHERE` e operadores lógicos (`AND`)
- Funções de agregação: `COUNT`, `SUM` e `AVG`
- Agrupamento com `GROUP BY`
- Limitação de resultados com `LIMIT`

## 🗂️ Estrutura do repositório

```
.
├── SQL-05_Lab_SQL_1_Arquivo_Unico_PT.sql
└── README.md
```

## 🚀 Como executar

1. No **MySQL Command Line Client**, o banco `midia_social_db` é criado e selecionado pelos comandos `CREATE DATABASE` e `USE` da Parte 0 do arquivo.
2. Execute o arquivo com o comando:

   ```sql
   source <caminho>\SQL-05_Lab_SQL_1_Arquivo_Unico_PT.sql
   ```

   Exemplo:

   ```sql
   source C:\Pasta Exemplo 1\Pasta Exemplo 2\SQL-05_Lab_SQL_1_Arquivo_Unico_PT.sql
   ```

   > Atualize o caminho de acordo com a localização do arquivo no seu dispositivo.

## 📖 Dicionário de dados

### Banco de dados e tabela

| Português (usado no lab) | Inglês (nome original) | Descrição |
|---|---|---|
| `midia_social_db` | `social_media_db` | Banco de dados da GenSocial, que armazena os dados do laboratório. |
| `dados_usuarios` | `user_data` | Tabela com um registro (linha) para cada usuário da rede social. |

### Colunas da tabela `dados_usuarios`

| Coluna | Inglês | Tipo | Descrição |
|---|---|---|---|
| `id_usuario` | `User_ID` | `INT` (PK, auto incremento) | Identificador único do usuário. |
| `nome_conta` | `Account_Name` | `VARCHAR(100)` | Nome da conta (@) do usuário na rede social. |
| `nome_usuario` | `User_Name` | `VARCHAR(100)` | Nome completo da pessoa. |
| `idade` | `Age` | `INT` | Idade do usuário, em anos. |
| `genero` | `Gender` | `VARCHAR(10)` | Gênero do usuário: `Feminino`, `Masculino` ou `Outro`. |
| `data_ingresso` | `Date_Joined` | `DATE` | Data de ingresso na rede social (AAAA-MM-DD). |
| `publicacoes` | `Posts` | `INT` | Quantidade de publicações (postagens) feitas pelo usuário. |
| `curtidas` | `Likes` | `INT` | Quantidade de curtidas recebidas pelo usuário. |
| `seguidores` | `Followers` | `INT` | Quantidade de pessoas que seguem o usuário. |
| `seguindo` | `Following` | `INT` | Quantidade de contas que o usuário segue. |

### Valores da coluna `genero`

| Português | Inglês | Descrição |
|---|---|---|
| `Feminino` | `Female` | Usuária do gênero feminino. |
| `Masculino` | `Male` | Usuário do gênero masculino. |
| `Outro` | `Other` | Usuário de outro gênero. |

### Apelidos (aliases) usados nos resultados

| Alias | Inglês | Uso |
|---|---|---|
| `total_usuarios` | `User_Count` | Tarefa 4: total de usuários contados com `COUNT`. |
| `total_curtidas` | `Total_Likes` | Tarefa 5: soma de curtidas por gênero, com `SUM`. |
| `total_publicacoes` | `Total_Posts` | Tarefa 6: soma de todas as publicações, com `SUM`. |
| `media_curtidas` | `Avg_Likes` | Tarefa 7: média de curtidas, com `AVG`. |

## 📝 Tarefas

### Tarefa 1
Obter todos os nomes de contas de usuários e seu número de seguidores, classificados em ordem decrescente pelo número de seguidores.

```sql
SELECT nome_conta, seguidores
FROM dados_usuarios
ORDER BY seguidores DESC;
```

| nome_conta | seguidores |
|---|---|
| sunset_lover | 400 |
| sky_wanderer | 350 |
| neon_ninja | 250 |
| starlight_dancer | 200 |
| zen_master | 150 |

### Tarefa 2
Recuperar os nomes de contas das usuárias do gênero feminino que ingressaram antes de 2020.

```sql
SELECT nome_conta
FROM dados_usuarios
WHERE genero = 'Feminino' AND data_ingresso < '2020-01-01';
```

| nome_conta |
|---|
| sunset_lover |

### Tarefa 3
Encontrar todos os usuários que tenham mais de 100 publicações e menos de 500 curtidas.

```sql
SELECT nome_conta, publicacoes, curtidas
FROM dados_usuarios
WHERE publicacoes > 100 AND curtidas < 500;
```

| nome_conta | publicacoes | curtidas |
|---|---|---|
| starlight_dancer | 120 | 450 |

### Tarefa 4
Contar o número de usuários que ingressaram após 1º de janeiro de 2020.

```sql
SELECT COUNT(id_usuario) AS total_usuarios
FROM dados_usuarios
WHERE data_ingresso > '2020-01-01';
```

| total_usuarios |
|---|
| 2 |

### Tarefa 5
Agrupar usuários por gênero e mostrar o número total de curtidas por gênero.

```sql
SELECT genero, SUM(curtidas) AS total_curtidas
FROM dados_usuarios
GROUP BY genero;
```

| genero | total_curtidas |
|---|---|
| Feminino | 1250 |
| Masculino | 1200 |
| Outro | 600 |

### Tarefa 6
Encontrar o número total de postagens feitas por todos os usuários combinados.

```sql
SELECT SUM(publicacoes) AS total_publicacoes
FROM dados_usuarios;
```

| total_publicacoes |
|---|
| 645 |

### Tarefa 7
Encontrar o número médio de curtidas para usuários com mais de 200 seguidores.

```sql
SELECT AVG(curtidas) AS media_curtidas
FROM dados_usuarios
WHERE seguidores > 200
GROUP BY seguidores;
```

| media_curtidas |
|---|
| 600.0000 |
| 900.0000 |
| 800.0000 |

> **Observação:** a consulta já agrupa os resultados por seguidores (`GROUP BY`), por isso o resultado traz uma média para cada valor de seguidores.

### Tarefa 8
Obter os nomes das contas e as curtidas dos três principais usuários com mais curtidas.

```sql
SELECT nome_conta, curtidas
FROM dados_usuarios
ORDER BY curtidas DESC
LIMIT 3;
```

| nome_conta | curtidas |
|---|---|
| sky_wanderer | 900 |
| sunset_lover | 800 |
| neon_ninja | 600 |

## 🛠️ Tecnologias

- MySQL
- MySQL Command Line Client

## 📚 Referências

- Repositório de referência do curso: [rafaelq80/mysql_ad — lab_01](https://github.com/rafaelq80/mysql_ad/tree/main/lab_01)
- [Documentação oficial do MySQL](https://dev.mysql.com/doc/)

---

Atividade realizada no **Bootcamp de Análise de Dados — Generation Brasil**.
