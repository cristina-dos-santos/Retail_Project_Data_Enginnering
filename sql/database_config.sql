-- criacao da Base de Dados
CREATE DATABASE retail 
	CHARACTER SET utf8mb4
	COLLATE utf8mb4_unicode_ci;

-- permite trabalhar dentro da BD
USE retalho;

-- Criacao das tabelas 
-- DROP TABLE IF EXISTS stores_raw;
CREATE TABLE stores_raw (
    store_id VARCHAR(50),
    store_name VARCHAR(50),
    city VARCHAR(50),
    region VARCHAR(50)
) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- DROP TABLE IF EXISTS sellers_raw;
CREATE TABLE sellers_raw (
    seller_id VARCHAR(50),
    seller_name VARCHAR(50),
    city VARCHAR(50)
) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- DROP TABLE IF EXISTS products_raw;
CREATE TABLE products_raw (
    product_id   VARCHAR(50),
    product_name VARCHAR(255),
    category     VARCHAR(100),
    unit_price   VARCHAR(50),
    status       VARCHAR(50)
) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- DROP TABLE IF EXISTS customers_raw;
CREATE TABLE customers_raw ( 
    customer_id VARCHAR(50),
    customer_name VARCHAR(50),
    email VARCHAR(50),
    city VARCHAR(50),
    country VARCHAR(50)
) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- DROP TABLE IF EXISTS sales_raw;
CREATE TABLE sales_raw (
    sale_id     VARCHAR(50),
    sale_date   VARCHAR(50),
    customer_id VARCHAR(50),
    product_id  VARCHAR(50),
    store_id    VARCHAR(50),
    seller_id   VARCHAR(50),
    quantity    VARCHAR(50),
    unit_price  VARCHAR(50),
    unit_cost   VARCHAR(50),
    status      VARCHAR(50)
) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- permite importar dados de ficheiros em tabelas em uma BD
SET GLOBAL local_infile = 1; 