/* =====================================================================
   SQL-05 - Lab SQL - 1  |  GenSocial
   Arquivo único (substitui table_creation.sql e 1.sql a 8.sql)
   ---------------------------------------------------------------------
   Contexto:
   Você trabalha como desenvolvedor(a) na GenSocial, uma empresa de mídia
   social, lidando com dados dos usuários da rede. Neste laboratório são
   escritas consultas SQL para calcular, classificar, filtrar e resumir
   os dados da tabela dados_usuarios.

   Estrutura do arquivo:
   - PARTE 0 - Preparação: cria o banco, a tabela dados_usuarios e
     insere os dados dos usuários (não precisa alterar nada).
   - PARTE 1 - Tarefas: 8 tarefas, com as lacunas (___) já completadas.
     Cada tarefa traz o resultado esperado conforme o guia do laboratório.

   Como executar (MySQL Command Line Client):
   source <caminho>\SQL-05_Lab_SQL_1_Arquivo_Unico_PT.sql
   Exemplo:
   source C:\Pasta Exemplo 1\Pasta Exemplo 2\SQL-05_Lab_SQL_1_Arquivo_Unico_PT.sql
   (atualize o caminho de acordo com a localização do arquivo no seu
   dispositivo)
   ===================================================================== */


/* =====================================================================
   PARTE 0 - PREPARAÇÃO (não precisa completar nada aqui)
   ===================================================================== */

CREATE DATABASE IF NOT EXISTS midia_social_db;
USE midia_social_db;

-- Tabela com os dados dos usuários da GenSocial
DROP TABLE IF EXISTS dados_usuarios;

CREATE TABLE dados_usuarios (
    id_usuario     INT AUTO_INCREMENT PRIMARY KEY,  -- identificador único do usuário
    nome_conta     VARCHAR(100),                    -- nome da conta (@) na rede social
    nome_usuario   VARCHAR(100),                    -- nome completo da pessoa
    idade          INT,                             -- idade em anos
    genero         VARCHAR(10),                     -- Feminino, Masculino ou Outro
    data_ingresso  DATE,                            -- data de entrada na rede (AAAA-MM-DD)
    publicacoes    INT,                             -- quantidade de publicações feitas
    curtidas       INT,                             -- quantidade de curtidas recebidas
    seguidores     INT,                             -- quantidade de seguidores
    seguindo       INT                              -- quantidade de contas que o usuário segue
);

INSERT INTO dados_usuarios (id_usuario, nome_conta, nome_usuario, idade, genero, data_ingresso, publicacoes, curtidas, seguidores, seguindo)
VALUES
(1, 'starlight_dancer', 'Emma Johnson',  28, 'Feminino',  '2020-05-15', 120, 450, 200, 150),
(2, 'zen_master',       'Chris Roberts', 30, 'Masculino', '2019-12-20',  80, 300, 150, 180),
(3, 'neon_ninja',       'Jordan Lee',    25, 'Outro',     '2021-02-10',  95, 600, 250, 220),
(4, 'sky_wanderer',     'Alex Smith',    32, 'Masculino', '2018-11-04', 200, 900, 350, 300),
(5, 'sunset_lover',     'Taylor Brown',  27, 'Feminino',  '2017-09-01', 150, 800, 400, 380);

-- Conferir se os dados foram carregados (opcional)
SELECT * FROM dados_usuarios;


/* =====================================================================
   PARTE 1 - TAREFAS
   ===================================================================== */

-- ---------------------------------------------------------------------
-- Tarefa 1
-- Escreva uma consulta para obter todos os nomes de contas de usuários
-- e seu número de seguidores, classificados em ordem decrescente pelo
-- número de seguidores.
--
-- Resultado esperado:
-- nome_conta         seguidores
-- sunset_lover       400
-- sky_wanderer       350
-- neon_ninja         250
-- starlight_dancer   200
-- zen_master         150
-- ---------------------------------------------------------------------
SELECT nome_conta, seguidores
FROM dados_usuarios
ORDER BY seguidores DESC;


-- ---------------------------------------------------------------------
-- Tarefa 2
-- Escreva uma consulta para recuperar os nomes de contas das usuárias
-- do gênero feminino que ingressaram antes de 2020.
--
-- Resultado esperado:
-- nome_conta
-- sunset_lover
-- ---------------------------------------------------------------------
SELECT nome_conta
FROM dados_usuarios
WHERE genero = 'Feminino' AND data_ingresso < '2020-01-01';


-- ---------------------------------------------------------------------
-- Tarefa 3
-- Escreva uma consulta para encontrar todos os usuários que tenham mais
-- de 100 publicações e menos de 500 curtidas.
--
-- Resultado esperado:
-- nome_conta         publicacoes  curtidas
-- starlight_dancer   120          450
-- ---------------------------------------------------------------------
SELECT nome_conta, publicacoes, curtidas
FROM dados_usuarios
WHERE publicacoes > 100 AND curtidas < 500;


-- ---------------------------------------------------------------------
-- Tarefa 4
-- Escreva uma consulta para contar o número de usuários que ingressaram
-- após 1º de janeiro de 2020.
--
-- Resultado esperado:
-- total_usuarios
-- 2
-- ---------------------------------------------------------------------
SELECT COUNT(id_usuario) AS total_usuarios
FROM dados_usuarios
WHERE data_ingresso > '2020-01-01';


-- ---------------------------------------------------------------------
-- Tarefa 5
-- Escreva uma consulta para agrupar usuários por gênero e mostrar o
-- número total de curtidas por gênero.
--
-- Resultado esperado:
-- genero      total_curtidas
-- Feminino    1250
-- Masculino   1200
-- Outro       600
-- ---------------------------------------------------------------------
SELECT genero, SUM(curtidas) AS total_curtidas
FROM dados_usuarios
GROUP BY genero;


-- ---------------------------------------------------------------------
-- Tarefa 6
-- Escreva uma consulta para encontrar o número total de postagens
-- feitas por todos os usuários combinados.
--
-- Resultado esperado:
-- total_publicacoes
-- 645
-- ---------------------------------------------------------------------
SELECT SUM(publicacoes) AS total_publicacoes
FROM dados_usuarios;


-- ---------------------------------------------------------------------
-- Tarefa 7
-- Escreva uma consulta para encontrar o número médio de curtidas para
-- usuários com mais de 200 seguidores.
--
-- Observação: a consulta já agrupa os resultados por seguidores
-- (GROUP BY), por isso o resultado traz uma média para cada valor de
-- seguidores.
--
-- Resultado esperado:
-- media_curtidas
-- 600.0000
-- 900.0000
-- 800.0000
-- ---------------------------------------------------------------------
SELECT AVG(curtidas) AS media_curtidas
FROM dados_usuarios
WHERE seguidores > 200
GROUP BY seguidores;


-- ---------------------------------------------------------------------
-- Tarefa 8
-- Escreva uma consulta para obter os nomes das contas e as curtidas dos
-- três principais usuários com mais curtidas.
--
-- Resultado esperado:
-- nome_conta     curtidas
-- sky_wanderer   900
-- sunset_lover   800
-- neon_ninja     600
-- ---------------------------------------------------------------------
SELECT nome_conta, curtidas
FROM dados_usuarios
ORDER BY curtidas DESC
LIMIT 3;
