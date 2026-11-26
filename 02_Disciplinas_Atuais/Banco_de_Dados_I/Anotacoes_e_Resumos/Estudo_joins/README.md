# 📝 Anotações e Resumos — Banco de Dados I

Este diretório reúne scripts SQL comentados e exemplos práticos desenvolvidos durante os estudos da disciplina de **Banco de Dados I**, utilizando **PostgreSQL** e **pgAdmin 4**.

## 📂 Conteúdo

### [`estudo_joins.sql`](./estudo_joins.sql)
Script prático demonstrando o comportamento dos quatro principais tipos de junção em SQL a partir de um cenário controlado (clientes sem pedidos e pedidos órfãos sem cliente cadastrado):

* **`INNER JOIN`**: Retorna apenas os registros que possuem correspondência em ambas as tabelas.
* **`LEFT JOIN`**: Prioriza a tabela da esquerda, retornando todos os seus registros e preenchendo com `NULL` onde não há correspondência à direita.
* **`RIGHT JOIN`**: Prioriza a tabela da direita, retornando todos os seus registros e preenchendo com `NULL` onde não há correspondência à esquerda.
* **`FULL JOIN`**: Retorna a união completa de ambas as tabelas, mantendo todos os registros com ou sem correspondência.

## 🚀 Como executar os scripts

1. Abra o **pgAdmin 4** (ou outro cliente PostgreSQL de sua preferência).
2. Crie um banco de dados vazio para testes (ex.: `teste`).
3. Abra a **Query Tool** conectada ao banco criado.
4. Copie o conteúdo do arquivo `.sql` desejado, cole no editor e execute (`F5`).

## 🛠️ Tecnologias utilizadas
* **SGBD:** PostgreSQL
* **Ferramenta:** pgAdmin 4