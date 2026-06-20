
--- Create DataBase ---
     CREATE DATABASE BD_NOTAS;

--- Apontar para o banco ---
         USE BD_NOTAS;

--- Criar tabelas ----

--- Tabela Filho
CREATE TABLE Tb_endereco (
Cod_end INT PRIMARY KEY,
Cidade_cliente VARCHAR (100),
Cod_cli INT,
UF_cli VARCHAR (100),
CEP_Cli INT,
Tipo_Logradouro VARCHAR (100),
Logradouro VARCHAR (100)
);

--- Tabela Pai
CREATE TABLE Tb_cliente (
Cod_cli INT PRIMARY KEY,
Nome_cli VARCHAR (100)
);

--- Registro Filho ---

INSERT INTO Tb_endereco (Cod_end, Cidade_cliente, Cod_cli, UF_cli, CEP_cli, Tipo_Logradouro, Logradouro)
            VALUES
                  (01, 'SaoPaulo', 1, 'SP', 2132, 'Rua', 'Alberto Carlos'), (06, 'SaoPaulo', 2, 'SP', 2132, 'Avenida', 'Tigre'),
                  (02, 'SaoPaulo', 1, 'SP', 2132, 'Rua', 'Uruguaina'), (07, 'SaoPaulo', 1, 'SP', 2132, 'Avenida', 'Macaco'),
                  (03, 'SaoPaulo', 1, 'SP', 2132, 'Rua', 'Roberto Mange'), (08, 'SaoPaulo', 19, 'SP', 2132, 'Avenida', 'Laranja'),
                  (04, 'SaoPaulo', 2, 'SP', 2132, 'Rua', 'Conquista'), (09, 'SaoPaulo', 1, 'SP', 2132, 'Avenida', 'Mora'),
                  (05, 'SaoPaulo', 20, 'SP', 2132, 'Rua', 'Cadeira'), (010, 'SaoPaulo', 1, 'SP', 2132, 'Avenida', 'Janela'),
                  -- 10
                  (011, 'Campinas', 3, 'SP', 2133, 'Avenida', 'Cabelo'), (016, 'Valinhos', 4, 'SP', 2134, 'Rua', 'Puerta'),
                  (012, 'Campinas', 3, 'SP', 2133, 'Avenida', 'Tela'), (017, 'Valinhos', 5, 'SP', 2134, 'Rua', 'Misa'),
                  (013, 'Campinas', 4, 'SP', 2133, 'Rua', 'Copo'), (018, 'Valinhos', 6, 'SP', 2134, 'Rua', 'Botella'),
                  (014, 'Campinas', 4, 'SP', 2133, 'Rua', 'Garrafa'), (019, 'Valinhos', 7, 'SP', 2134, 'Rua', 'Teclado'),
                  (015, 'Campinas', 4, 'SP', 2133, 'Rua', 'Tampa'), (020, 'Valinhos', 8, 'SP', 2134, 'Rua', 'Mouse'),
                  -- 20
                  (021, 'Hortolandia', 9, 'SP', 2135, 'Rua', 'Pared'), (026, 'Betim', 14, 'MG', 2232, 'Rua', 'Bolso'),
                  (022, 'Hortolandia', 10, 'SP', 2135, 'Avenida', 'Casa'), (027, 'Betim', 15, 'MG', 2232, 'Rua', 'Lentes'),
                  (023, 'Hortolandia', 11, 'SP', 2135, 'Avenida', 'Carro'), (028, 'Betim', 16, 'MG', 2232, 'Rua', 'Camiseta'),
                  (024, 'Hortolandia', 12, 'SP', 2135, 'Rua', 'Moto'), (029, 'Betim', 17, 'MG', 2232, 'Avenida', 'Estadual'),
                  (025, 'Hortolandia', 13, 'SP', 2135, 'Rua', 'Barco'), (030, 'Betim', 18, 'MG', 2232, 'Avenida', 'Bad Bunny');
                  -- 30

--- Registro Pai ---

INSERT INTO Tb_cliente (Cod_cli, Nome_cli)
            VALUES
                  (1, 'Andres'), (11, 'Gabriela'),
                  (2, 'Juan'), (12, 'Luciano'),
                  (3, 'Diego'), (13, 'Pedro'),
                  (4, 'Camilo'), (14, 'Flora'),
                  (5, 'Janina'), (15, 'Gamora'),
                  (6, 'Arturo'), (16, 'Nebula'),
                  (7, 'Jaime'), (17, 'Thanos'),
                  (8, 'Carlos'), (18, 'Roger'),
                  (9, 'Ronaldo'), (19, 'Chris'),
                  (10, 'Messi'), (20, 'Grace');

--- JOIN TABELAS ---

SELECT *
FROM Tb_cliente INNER JOIN Tb_endereco
ON Tb_cliente.Cod_cli = Tb_endereco.Cod_cli;

--- JOIN AS TABELAS ---

SELECT Tb_cliente.Cod_cli AS Codigo_Cliente,
       Tb_cliente.Nome_cli AS Nome_Cliente,
       Tb_endereco.Cidade_cliente AS Cidade_Do_Cliente
   FROM Tb_cliente INNER JOIN Tb_endereco
   ON Tb_cliente.Cod_cli = Tb_endereco.Cod_cli;

-- CRIAR CONSTRAINT --

ALTER TABLE Tb_endereco
       ADD CONSTRAINT constraint_novo
       FOREIGN KEY (Cod_cli) REFERENCES Tb_cliente(Cod_cli)
       ON DELETE CASCADE;


-- EXERCÍCIOS --
   -- 1 - criar um select para retornar as informações do cliente e seu endereço --

   SELECT Tb_cliente.Cod_cli AS Codigo_Cliente,
       Tb_cliente.Nome_cli AS Nome_Cliente,
       Tb_endereco.Cidade_cliente AS Cidade_Do_Cliente,
       Tb_endereco.Tipo_Logradouro AS Tipo_Logradouro,
       Tb_endereco.Logradouro AS Logradouro
   FROM Tb_cliente INNER JOIN Tb_endereco
   ON Tb_cliente.Cod_cli = Tb_endereco.Cod_cli;

   -- 2 - criar um select que traga apenas o nome, o cpf e a cidade dos clientes --

   SELECT Tb_cliente.Nome_cli AS Nome_Cliente,
       Tb_cliente.Cod_cli AS CPF,
       Tb_endereco.Cidade_cliente AS Cidade
   FROM Tb_cliente INNER JOIN Tb_endereco
   ON Tb_cliente.Cod_cli = Tb_endereco.Cod_cli;

   -- 3 - criar um select que traga apenas o nome, o cpf e a cidade dos clientes, porem, utilizados ALIAS para renomear as colunas --

   SELECT Tb_cliente.Nome_cli AS Cliente_Name,
       Tb_cliente.Cod_cli AS Cliente_CPF,
       Tb_endereco.Cidade_cliente AS Cliente_City
   FROM Tb_cliente INNER JOIN Tb_endereco
   ON Tb_cliente.Cod_cli = Tb_endereco.Cod_cli;

   -- 4 - criar uma consulta SQl que exiba apenas as informação do cliente de interesse dos usuarios
   -- do sistema, omitindo os campos de id

   SELECT Tb_cliente.Nome_cli AS Cliente_Name,
       Tb_endereco.Cidade_cliente AS Cliente_City,
       Tb_endereco.UF_cli AS Cliente_UF,
       Tb_endereco.CEP_Cli AS Cliente_CEP,
       Tb_endereco.Tipo_Logradouro AS Cliente_Tipo_Logradouro,
       Tb_endereco.Logradouro AS Cliente_Logradouro
   FROM Tb_cliente INNER JOIN Tb_endereco
   ON Tb_cliente.Cod_cli = Tb_endereco.Cod_cli;

   -- 5 - criar uma consulta que traga os dados nome, CPF (que estão na tabela de clientes)
   -- e cidade, estado que estão na tabela tb_end_cli

   SELECT Tb_cliente.Nome_cli AS Cliente_Name,
       Tb_endereco.Cidade_cliente AS Cliente_City,
       Tb_cliente.Cod_cli AS Cliente_CPF
   FROM Tb_cliente INNER JOIN Tb_endereco
   ON Tb_cliente.Cod_cli = Tb_endereco.Cod_cli;

   -- 6 - criar uma consulta que traga dados nome, CPF (que estão na tabela de clientes)
   -- e cidade, estado que estão na tabela tb_end_cli dos clientes que  moram no bairro = CENTRO - essa informação pode ser usada,
   -- por exemplo, para calculo de fretes ou campanhas de marketing

      SELECT Tb_cliente.Nome_cli AS Cliente_Name,
       Tb_endereco.Cidade_cliente AS Cliente_City,
       Tb_cliente.Cod_cli AS Cliente_CPF
   FROM Tb_cliente INNER JOIN Tb_endereco
   ON Tb_cliente.Cod_cli = Tb_endereco.Cod_cli
   WHERE Tipo_Logradouro = 'Avenida';

   -- 7 - criar uma consulta que retorne os dados nome, CPF (que estão na tabela de clientes)
   -- e cidade, estado que estão na tabela tb_end_cli dos clientes que  moram
   -- no bairro = CENTRO e a cidade é são paulo

         SELECT Tb_cliente.Nome_cli AS Cliente_Name,
       Tb_endereco.Cidade_cliente AS Cliente_City,
       Tb_cliente.Cod_cli AS Cliente_CPF
   FROM Tb_cliente INNER JOIN Tb_endereco
   ON Tb_cliente.Cod_cli = Tb_endereco.Cod_cli
   WHERE Tipo_Logradouro = 'Avenida'and Cidade_cliente = 'Campinas';

   -- 8 - criar uma consulta onde é feita uma contagem de quantos clientes moram no centro de sao paulo

         SELECT count (*)  AS Total
         FROM Tb_cliente INNER JOIN Tb_endereco
         ON Tb_cliente.Cod_cli = Tb_endereco.Cod_cli
         WHERE Tipo_Logradouro = 'Rua';



-- PARTE 2 ----------------------------------------------------------------------------------------
   
   -- CREATE TABLE PEDIDOS --
   CREATE TABLE Tb_pedidos (
   Cod_pedido INT PRIMARY KEY,
   DT_pedido DATE,
   Qtd INT
   );

   -- CREATE TABLE ITEMS --
   CREATE TABLE Tb_items (
   Cod_item INT PRIMARY KEY,
   id_pedido int,
   Fragancia VARCHAR(50),
   Volumetria VARCHAR(50),
   Qtd INT
   );

   drop table tb_items;
   -- POPULATE TABLE ITEMS --
   INSERT INTO Tb_items (Cod_item, id_pedido, Fragancia, Volumetria)
          VALUES
          (123, 1, 'Tanjiro', 100),
          (124, 2, 'Zenitsu', 40),
          (125, 3, 'Inosuke', 200),
          (126, 4, 'Tomyoka', 80),
          (127, 5, 'Shinobu', 150),
          (128, 6, 'Muzan', 120);

   -- POPULATE TABLE PEDIDOS --
   INSERT INTO Tb_pedidos (Cod_pedido, DT_pedido, Qtd)
          VALUES
          (1, '25-02-2003', 1),
          (2, '25-02-2003', 4),
          (3, '26-02-2003', 2),
          (4, '27-02-2003', 8),
          (5, '27-02-2003', 15),
          (6, '27-02-2003', 15),
          (7, '28-02-2003', 5),
          (8, '01-03-2003', 5),
          (9, '01-03-2003', 15),
          (10, '02-03-2003', 2);

UPDATE Tb_items
       SET
       Cod_pedido = 7
       WHERE Cod_item = 128;
       SELECT * FROM Tb_items;


SELECT Tb_cliente.Nome_cli AS Nome_Cliente,
       Tb_endereco.Cidade_cliente AS Cidade_Do_Cliente,
       Tb_pedidos.data_pedido AS Data_Pedido,
       Tb_pedidos.total AS Quantidade_Pedidos,
       Tb_items.Fragancia AS Fragancia
   FROM Tb_cliente
   INNER JOIN Tb_endereco
   ON Tb_cliente.Cod_cli = Tb_endereco.Cod_cli
   INNER JOIN Tb_pedidos
   ON Tb_cliente.Cod_cli = Tb_pedidos.Cod_cli
   INNER JOIN Tb_items
   ON Tb_pedidos.id_pedido = Tb_items.cod_item;
   


--- MOSTRAR TABELAS ------------------------------------------

SELECT * FROM Tb_cliente;
SELECT * FROM Tb_pedidos;
SELECT * FROM Tb_endereco;
SELECT * FROM Tb_items;

-- inner join de 3 tabelas (falta item)

  SELECT Tb_cliente.Nome_cli AS Cliente_Name,
       Tb_endereco.Cidade_cliente AS Cliente_City,
       Tb_cliente.Cod_cli AS Cliente_CPF,
       tb_pedidos.data_pedido as data_pedido
   FROM Tb_cliente INNER JOIN Tb_endereco
   ON Tb_cliente.Cod_cli = Tb_endereco.Cod_cli
    INNER JOIN tb_pedidos
     on Tb_cliente.Cod_cli = tb_pedidos.Cod_cli

     -- inner join das 4 tabelas - tb_cliente > Nome | tb_endereco > Cidade | tb_pedidos > data pedido | tb_items > fragancia

       SELECT Tb_cliente.Nome_cli AS Cliente_Name,
       Tb_endereco.Cidade_cliente AS Cliente_City,
       Tb_cliente.Cod_cli AS Cliente_CPF,
       tb_pedidos.data_pedido as data_pedido,
       tb_items.Fragancia as Fragancia
   FROM Tb_cliente INNER JOIN Tb_endereco
   ON Tb_cliente.Cod_cli = Tb_endereco.Cod_cli
    INNER JOIN tb_pedidos
     on Tb_cliente.Cod_cli = tb_pedidos.Cod_cli
     INNER JOIN tb_items
     on tb_pedidos.id_pedido = Tb_items.id_pedido

     -- Criando tabela de estoque

   CREATE TABLE Tb_estoque (
   Cod_prod INT PRIMARY KEY,
   cod_item INT,
   quantidade INT,
   Valor Float
   );

      INSERT INTO tb_estoque (Cod_prod, Cod_item,quantidade, valor)
          VALUES
          (1, 123, 500, 500),
          (2, 124, 600, 399),
          (3, 125, 950, 720),
          (4, 126, 10000, 10),
          (5, 127, 6, 25),
          (6, 128, 33, 120);

          --- MOSTRAR TABELAS ------------------------------------------

SELECT * FROM Tb_cliente;
SELECT * FROM Tb_pedidos;
SELECT * FROM Tb_endereco;
SELECT * FROM Tb_items;
select * from tb_estoque;


     -- inner join das 5 tabelas - tb_cliente > Nome | tb_endereco > Cidade | tb_pedidos > data pedido | tb_items > fragancia | tb_estoque > quantidade, valor

       SELECT Tb_cliente.Nome_cli AS Cliente_Name,
       Tb_endereco.Cidade_cliente AS Cliente_City,
       Tb_cliente.Cod_cli AS Cliente_CPF,
       tb_pedidos.data_pedido as data_pedido,
       tb_items.Fragancia as Fragancia,
       tb_estoque.quantidade as Quantidade_estoque,
       tb_estoque.valor as Valor_item
   FROM Tb_cliente INNER JOIN Tb_endereco
   ON Tb_cliente.Cod_cli = Tb_endereco.Cod_cli
    INNER JOIN tb_pedidos
     on Tb_cliente.Cod_cli = tb_pedidos.Cod_cli
     INNER JOIN tb_items
     on tb_pedidos.id_pedido = Tb_items.id_pedido
     INNER JOIN tb_estoque
     on tb_estoque.cod_item = tb_items.cod_item