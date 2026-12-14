-- importacao dos dados dos arquivos brutos
LOAD DATA LOCAL INFILE 'C:/Users/chris/Documentos/GitHub/Retail_Project_Data_Enginnering/data/stores_raw.csv'
INTO TABLE stores_raw
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

LOAD DATA LOCAL INFILE 'C:/Users/chris/Documentos/GitHub/Retail_Project_Data_Enginnering/data/sellers_raw.csv'
INTO TABLE sellers_raw
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

LOAD DATA LOCAL INFILE 'C:/Users/chris/Documentos/GitHub/Retail_Project_Data_Enginnering/data/products_raw.csv'
INTO TABLE products_raw
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

LOAD DATA LOCAL INFILE 'C:/Users/chris/Documentos/GitHub/Retail_Project_Data_Enginnering/data/customers_raw.csv'
INTO TABLE customers_raw
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

LOAD DATA LOCAL INFILE 'C:/Users/chris/Documentos/GitHub/Retail_Project_Data_Enginnering/data/sales_raw.csv'
INTO TABLE sales_raw
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;