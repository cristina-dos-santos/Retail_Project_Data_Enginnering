-- verificar total de linhas das tabelas
SELECT count(*) as total_stores from stores_raw; -- 31 linhas
SELECT count(*) as total_sellers from sellers_raw; -- 101 linhas
SELECT count(*) as total_products from products_raw; -- 501 linhas
SELECT count(*) as total_customers from customers_raw; -- 5001 linhas
SELECT count(*) as total_sales from sales_raw; -- 100100 linhas

-- verificar estrutura das tabelas
DESCRIBE sales_raw; -- todos os dados estao em varchar
DESCRIBE customers_raw; -- todos os dados estao em varchar
DESCRIBE products_raw; -- todos os dados estao em varchar
DESCRIBE sellers_raw; -- todos os dados estao em varchar
DESCRIBE stores_raw; -- todos os dados estao em varchar

-- verificar tipos de dados, colunas que aceitam nulos e as campos que sao chaves
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE,
    COLUMN_KEY
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = DATABASE()
AND TABLE_NAME IN (
    'sales_raw',
    'customers_raw',
    'products_raw',
    'sellers_raw',
    'stores_raw'
)
ORDER BY TABLE_NAME, ORDINAL_POSITION; 

-- possiveis chaves e relacoes entre tabelas / todas as tabelas estao sem chave 
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = DATABASE()
AND TABLE_NAME IN (
    'sales_raw',
    'customers_raw',
    'products_raw',
    'sellers_raw',
    'stores_raw'
);

/*
*   I) Metricas:
*       Na tabela sales_raw, podemos identificar:
*       Quantidade vendida -> quantity
*       Valor bruto da venda -> quantity * unit_price
*       Custo da venda -> quantity * unit_cost
*       Margem bruta -> (quantity * unit_price) - (quantity * unit_cost)
*/

/*
*   II) Dimensoes:
*       Clientes -> (customers_raw) - permite analisar as vendas realizadas por cada cliente e identificar aqueles que apresentam maior valor de compras.
*       Produtos -> (products_raw) - permite analisar a quantidade de produtos vendidos e o valor das vendas por produto e categoria.
*       Vendedores -> (sellers_raw) - permite analisar a quantidade de produtos vendidos e o valor das vendas por produto e categoria.
*       Lojas -> (stores_raw) - permite comparar o desempenho das diferentes lojas, identificando aquelas que apresentam maior faturacao.
*/

-- analisar a granularidade dos dados
-- sales_raw: uma linha por venda de um produto
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT sale_id) AS unique_sales
FROM sales_raw; -- encontradas 100 linhas duplicadas

-- customers_raw: uma linha por cliente
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM customers_raw; -- encontrada 1 linha duplicada

-- products_raw: uma linha por produto
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT product_id) AS unique_products
FROM products_raw; -- encontrada 1 linha duplicada

-- sellers_raw: uma linha por vendedor
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT seller_id) AS unique_sellers
FROM sellers_raw; -- encontrada 1 linha duplicada

-- stores_raw: uma linha por loja
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT store_id) AS unique_stores
FROM stores_raw; -- encontrada 1 linha duplicada