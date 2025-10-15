USE db1410_vendas
GO

--insere a coluna de valor total que falta na tabela de venda
ALTER TABLE vendas
ADD valor_total DECIMAL (10,2);7

--a logica aqui é realizar multiplas insercoes de forma controlada, usando variaveis para armazenar os dados

--iniciar a transacao
BEGIN TRANSACTION;


DECLARE @cliente_id INT = 1; -- CLIENTE PARA O PEDIDO CAIO
DECLARE @produto_id INT = 2; -- Produto comprado (not)
DECLARE @quantidade_id INT = 3 -- qt comprada (3 unidades)
DECLARE valor_total DECIMAL (10,2); -- valor total do pedido
DECLARE @data_venda DATETIME = GETDATE (); -- data atual da venda
DECLARE @status_transacao VARCHAR (50);  


