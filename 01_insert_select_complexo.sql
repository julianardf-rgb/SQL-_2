---01_insert_select_complexo.sql

CREATE DATABASE db1410_vendas;
GO

USE db1410_vendas;
GO


--idempotencia
DROP TABLE IF EXISTS clientes;
CREATE TABLE clientes (
	cliente_id INT PRIMARY KEY IDENTITY (1,1),
	nome_cliente VARCHAR(100),
	email_cliente VARCHAR(100)
);

DROP TABLE IF EXISTS produtos;
CREATE TABLE produtos (
	produto_id INT PRIMARY KEY IDENTITY (1,1),
	nome_produto VARCHAR(100),
	preco DECIMAL (10,2)
);


DROP TABLE IF EXISTS vendas;
CREATE TABLE vendas (
	venda_id INT PRIMARY KEY IDENTITY (1,1),
	cliente_id INT,
	produto_id INT,
	quantidade INT,
	data_venda DATE,
	FOREIGN KEY (cliente_id) REFERENCES clientes(cliente_id),
	FOREIGN KEY (produto_id) REFERENCES produtos(produto_id)
  );

  INSERT INTO clientes ( nome_cliente, email_cliente)
  VALUES
  ('Caio', 'caio@gmail.com'),
  ('Juliana','Juliana.com'),
  ('Gustavo','gustavo@gmail.com'),
  ('Rafael','Rafael@gmail.com'),
  ('Rodrigo','Rodrigo@gmail.com');

  INSERT INTO produtos (nome_produto, preco)
  VALUES
  ('laptop',3600.40),
  ('notebook',2400.30),
  ('smartphone',900.20),
  ('cadeira_gamer',1400.10)

  INSERT INTO vendas (cliente_id, produto_id,quantidade, data_venda)
  VALUES

  (1,1,2,'2005-03-01'),
  (2,1,2,'2005-03-02'),
  (3,2,2,'2005-03-03'),
  (4,3,2,'2005-03-04'),
  (5,4,2,'2005-03-05');


  DROP TABLE IF EXISTS relatorio_vendas_clientes;
  CREATE TABLE relatorio_vendas_clientes(
	cliente_id INT,
	nome_cliente VARCHAR(100),
	produto_id INT,
	nome_produto VARCHAR(100),
	total_gasto DECIMAL(10,2)
  );

 INSERT INTO relatorio_vendas_clientes
 (cliente_id, nome_cliente, produto_id, nome_produto, total_gasto)
 SELECT
 c.cliente_id,
 c.nome_cliente,
 p.produto_id,
 p.nome_produto,
 SUM(v.quantidade *p.preco) AS total_gasto
 FROM vendas v

	JOIN clientes c ON v.cliente_id = c.cliente_id
	JOIN produtos p ON v.produto_id = p.produto_id

 GROUP BY c.cliente_id, c.nome_cliente, p.produto_id, p.nome_produto
 HAVING SUM(v.quantidade * p.preco) > 3000;


 Select* from relatorio_vendas_clientes
