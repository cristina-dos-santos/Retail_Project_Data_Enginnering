-- criacao da camada Silver
CREATE TABLE products_silver LIKE products_raw;
INSERT INTO products_silver SELECT * FROM products_raw;

CREATE TABLE customers_silver LIKE customers_raw;
INSERT INTO customers_silver SELECT * FROM customers_raw;

CREATE TABLE sales_silver LIKE sales_raw;
INSERT INTO sales_silver SELECT * FROM sales_raw;

CREATE TABLE sellers_silver LIKE sellers_raw;
INSERT INTO sellers_silver SELECT * FROM sellers_raw;

CREATE TABLE stores_silver LIKE stores_raw;
INSERT INTO stores_silver SELECT * FROM stores_raw;

