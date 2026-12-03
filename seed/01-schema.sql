USE erp_lab;
CREATE TABLE produtos (id INT AUTO_INCREMENT PRIMARY KEY, nome VARCHAR(80), preco DECIMAL(10,2), estoque INT);
CREATE TABLE clientes (id INT AUTO_INCREMENT PRIMARY KEY, nome VARCHAR(80), telefone VARCHAR(20));
CREATE TABLE vendas (id INT AUTO_INCREMENT PRIMARY KEY, cliente_id INT, produto_id INT, qtd INT, data_venda DATE);
INSERT INTO produtos (nome, preco, estoque) VALUES ('Arroz 5kg',27.90,40),('Feijão 1kg',8.50,60),('Café 500g',18.90,35),('Pão francês kg',16.00,20),('Leite 1L',5.40,80);
INSERT INTO clientes (nome, telefone) VALUES ('Cliente Teste 1','11900000001'),('Cliente Teste 2','11900000002'),('Cliente Teste 3','11900000003');
INSERT INTO vendas (cliente_id, produto_id, qtd, data_venda) VALUES (1,1,1,'2026-11-20'),(1,2,2,'2026-11-21'),(2,3,1,'2026-11-22'),(2,4,1,'2026-11-23'),(3,5,6,'2026-11-24'),(3,1,2,'2026-11-25');
