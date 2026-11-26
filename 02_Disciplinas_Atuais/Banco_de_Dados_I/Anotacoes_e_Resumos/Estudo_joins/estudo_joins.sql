-- Crie um database antes de rodar o código, e chame o de qualquer coisa por exemplo: teste

-- Estrutura inicial para testes de junção (sem FK propositalmente para simular registros órfãos)
CREATE TABLE clientes (
	id_cliente INTEGER NOT NULL PRIMARY KEY,
	nome VARCHAR(80) NOT NULL,
	cidade VARCHAR(50) NOT NULL
);

CREATE TABLE pedidos (
	id_pedido INTEGER NOT NULL PRIMARY KEY,
	id_cliente INTEGER NOT NULL,
	valor NUMERIC(8,2) NOT NULL
);

-- Insere dados nas tabelas
INSERT INTO clientes (id_cliente, nome, cidade)
VALUES
(1, 'Ana Lima', 'Brasília'),
(2, 'Bruno Alves', 'Goiânia'),
(3, 'Carla Souza', 'Brasília'),
(4, 'Diego Rocha', 'Anápolis');

INSERT INTO pedidos (id_pedido, id_cliente, valor)
VALUES
(101, 1, 150.00),
(102, 1, 89.90),
(103, 3, 240.00),
(104, 5, 60.00);

-- Consultar tabelas
SELECT *
FROM pedidos;

SELECT *
FROM clientes;

/* ========================================================================================= 
	CONCEITO: INNER JOIN
   - Retorna apenas registros que possuem correspondência em AMBAS as tabelas.
   - Sintaxe de apelido (alias): "clientes AS c" ou apenas "clientes c". 
   ========================================================================================= */
SELECT c.id_cliente, c.nome, p.id_pedido, p.valor	 
FROM clientes AS c 									
INNER JOIN pedidos AS p ON c.id_cliente = p.id_cliente;

/* ========================================================================================= 
	CONCEITO: LEFT JOIN (ou LEFT OUTER JOIN)
   - Prioriza a tabela da ESQUERDA (a que vem logo após o FROM).
   - Retorna TODOS os registros da tabela da esquerda, mesmo que não tenham 
     correspondência na tabela da direita.
   - Onde não houver correspondência, as colunas da direita vêm como NULL. 
   ========================================================================================= */
SELECT c.id_cliente, c.nome, p.id_pedido, p.valor	
FROM clientes AS c 									
LEFT JOIN pedidos AS p ON c.id_cliente = p.id_cliente;

/* ========================================================================================= 
	CONCEITO: RIGHT JOIN (ou RIGHT OUTER JOIN)
   - É o espelho exato do LEFT JOIN: prioriza a tabela da DIREITA (a que vem após o JOIN).
   - Retorna TODOS os registros da tabela da direita, mesmo que não tenham 
     correspondência na tabela da esquerda.
   - Onde não houver correspondência, as colunas da esquerda vêm como NULL. 
   ========================================================================================= */
SELECT c.id_cliente, c.nome, p.id_pedido, p.valor	
FROM clientes AS c 									
RIGHT JOIN pedidos AS p ON c.id_cliente = p.id_cliente;

/* ========================================================================================= 
	CONCEITO: FULL JOIN (ou FULL OUTER JOIN)
   - É a união completa do LEFT JOIN + RIGHT JOIN.
   - Retorna TODOS os registros de AMBAS as tabelas, tenham eles correspondência ou não.
   - Onde houver match, os dados aparecem combinados na mesma linha.
   - Onde não houver match, o lado faltante é preenchido com NULL. 
   ========================================================================================== */
SELECT c.id_cliente, c.nome, p.id_pedido, p.valor	
FROM clientes AS c 									
FULL JOIN pedidos AS p ON c.id_cliente = p.id_cliente;
