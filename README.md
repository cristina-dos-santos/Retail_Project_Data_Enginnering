# Transformação e Modelação Analítica em SQL

> **Mini-projeto** da Pós-Graduação em **Modern Data Engineering**, unidade curricular de *Transformação e Modelação Analítica*, da **Universidade Europeia Online**.

## Sobre este repositório

Este repositório contém a minha resolução do mini-projeto proposto no âmbito da unidade curricular. O enunciado foi elaborado pela docente. Decidi publicá-lo no GitHub para documentar o que desenvolvi e partilhar a abordagem seguida para resolver o problema.

> Trata-se de um trabalho académico. A solução reflete as minhas decisões de modelação e de tratamento de dados, e não é a única possível.

---

## O problema

Uma empresa de retalho opera através de uma rede de lojas físicas, onde uma equipa de vendedores atende clientes e vende um catálogo de produtos organizado por categorias. Cada venda gera informação sobre **quem comprou, o que foi comprado, em que loja, por que vendedor, em que data e por que valor**.

Os dados chegam em formato bruto, sem qualquer tratamento prévio, e podem conter **nulos, duplicados, formatos inconsistentes e referências inválidas** entre tabelas.

### Objetivo

Desenvolver, **exclusivamente em SQL**, uma solução de análise de dados que:

1. limpe e transforme os dados brutos;
2. os organize segundo a **Medallion Architecture** (Bronze → Silver → Gold);
3. construa um **Star Schema** na camada Gold;
4. responda a um conjunto de questões de negócio e calcule KPIs.

---

## Dados de origem

Cinco tabelas em formato bruto:

| Tabela | Descrição | Colunas |
|---|---|---|
| `sales_raw` | Transações de venda | `sale_id`, `sale_date`, `customer_id`, `product_id`, `store_id`, `seller_id`, `quantity`, `unit_price`, `unit_cost`, `status` |
| `customers_raw` | Clientes | `customer_id`, `customer_name`, `email`, `city`, `country` |
| `products_raw` | Produtos | `product_id`, `product_name`, `category`, `unit_price`, `status` |
| `sellers_raw` | Vendedores | `seller_id`, `seller_name`, `city` |
| `stores_raw` | Lojas | `store_id`, `store_name`, `city`, `region` |

### Atenção ao significado de `unit_price` e `unit_cost`

| Coluna | Tabela | Significado |
|---|---|---|
| `unit_price` | `products_raw` | Preço de catálogo (preço de referência do produto) |
| `unit_price` | `sales_raw` | Preço a que se vendeu uma unidade nessa venda (pode ter desconto, logo pode ser inferior ao de catálogo) |
| `unit_cost` | `sales_raw` | Custo de uma unidade para a empresa nessa venda (varia de venda para venda, mesmo no mesmo produto) |

---

## Arquitetura de dados: Bronze → Silver → Gold

Organização conceptual do processo de transformação (não é obrigatório implementar três bases de dados distintas):

| Camada | Conteúdo | Processos |
|---|---|---|
| **Bronze** | Dados originais, tal como recebidos (`*_raw`) | Ingestão sem alterações |
| **Silver** | Dados limpos e padronizados | Tratamento de nulos, duplicados, valores inválidos, inconsistências, formatos e chaves/relações |
| **Gold** | Dados prontos para análise | Modelo dimensional em Star Schema, métricas e KPIs |

---

## Modelo analítico (Star Schema)

A venda é o evento central, descrito pelas dimensões cliente, produto, loja, vendedor e data.

- **Tabela de factos:** vendas
- **Dimensões:** `dim_cliente`, `dim_produto`, `dim_loja`, `dim_vendedor` e `dim_data` (ano, trimestre, mês, dia da semana)
- **Requisitos mínimos:** pelo menos 4 dimensões e 1 tabela de factos, com chaves primárias e estrangeiras, métricas adequadas e granularidade claramente definida

O diagrama do Star Schema encontra-se em `docs/`.

---

## Qualidade de dados

Problemas identificados e tratados, tabela a tabela, sempre via SQL e com justificação:

- valores nulos
- valores duplicados
- valores inválidos
- inconsistências
- problemas nas chaves e relações
- formatos incorretos

---

## Conceitos de SQL utilizados

| Categoria | Utilização |
|---|---|
| **DDL** | Criação e definição das tabelas |
| **DML** | Inserção e transformação dos dados |
| **DQL** | Consulta e análise |
| **Outros** | `JOIN`, funções de agregação, `GROUP BY` / `HAVING`, `CASE`, subqueries e CTEs |

---

## Questões de negócio

O modelo foi usado para responder a:

1. Qual foi o valor total de vendas por mês?
2. Quais são os 5 produtos com maior receita?
3. Qual é a categoria de produtos com maior receita?
4. Qual é a loja com maior volume de vendas?
5. Qual é o valor médio por venda?
6. Quais são os 10 clientes que mais gastaram?
7. Qual é o vendedor com maior receita gerada?
8. Qual é a evolução mensal da margem de lucro?
9. Qual é a categoria com maior quantidade de produtos vendidos?
10. Qual é a receita por cidade dos clientes?

Para cada questão: consulta SQL, resultado obtido e conclusão principal.

### KPIs adicionais

Foram definidos **2 KPIs** à escolha:

|  KPIs | Nome
|---|---|
| KPI 1 | Margem bruta por categoria (%)
| KPI 2 | Vendas com margem negativa por categoria (%)

---

## Estrutura do repositório

```
.
├── README.md
├── sql/
│   └── projeto.sql        # Código completo: DDL, DML, DQL, KPIs
├── docs/
│   └── star_schema.png    # Diagrama do Star Schema
└── data/                  # Dados de origem 
```

---

## Como executar

1. Criar uma base de dados no SGBD utilizado: **MySQL**.
2. Carregar as tabelas de origem (`*_raw`).
3. Executar o ficheiro `sql/projeto.sql` por ordem.

---

## Autor

**Cristina M. dos Santos**
Pós-Graduação em Modern Data Engineering, Universidade Europeia Online

## Créditos

Enunciado e dataset: **Universidade Europeia Online**.
