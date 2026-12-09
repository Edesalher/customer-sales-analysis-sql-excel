# Superstore | Análisis de Ventas y Comportamiento de Clientes

**SQL Server · Excel · Data Storytelling**

Este proyecto analiza el comportamiento de compra de los clientes y la distribución de las ventas durante 2017, utilizando SQL Server para el análisis de datos y Excel para la visualización de resultados mediante un dashboard. Este es un caso educativo para el cual se ha utilizado un dataset de ordenes de compra proveniente de Kaggle.

## Pregunta de negocio

> ***¿Cómo se distribuyeron las ventas entre los clientes durante 2017 y qué oportunidades comerciales pueden identificarse a partir de su comportamiento de compra?***

## Metodología

- **Período analizado:** 1 de enero de 2017 – 30 de diciembre de 2017.
- **OS utilizado:** Ubuntu 24.04

El análisis se enfoca en la recurrencia de compra, la concentración de ingresos y la distribución de ventas entre los segmentos de clientes.

| **Name**                | **Detalle**                                                                                                    | **SQL**     |
|-------------------------|----------------------------------------------------------------------------------------------------------------|-------------|
| Preparación de datos    | Creé una base de datos para la superstore y una tabla de ordenes (dbo.raw_data) para cargar la data.             | <a href="https://github.com/Edesalher/customer-sales-analysis-sql-excel/blob/main/sql/01_database_table_creation.sql">01_database_table_creation</a> |
| Carga de datos          | Convertí el archivo csv a UTF-8 y cambié los saltos de línea de CRLF a LF para evitar errores en Linux y poder cargar la data a SQL Sever. | <a href="https://github.com/Edesalher/customer-sales-analysis-sql-excel/blob/main/sql/02_data_loading.sql">02_data_loading</a> |
| Transformación de datos | Convertí el tipo de dato de las columnas que lo necesitaban y almacené la data en una nueva tabla (dbo.orders) | <a href="https://github.com/Edesalher/customer-sales-analysis-sql-excel/blob/main/sql/03_data_transformation.sql">03_data_transformation</a> |
| Verificación de datos   | Verifiqué los años y período de fechas disponibles en el dataset.                                              | <a href="https://github.com/Edesalher/customer-sales-analysis-sql-excel/blob/main/sql/04_data_verification.sql">04_data_verification</a> |
| Analisis                | Realicé consultas para encontrar métricas con SQL Sever y luego crear el dashboard con Excel.                  | <a href="https://github.com/Edesalher/customer-sales-analysis-sql-excel/blob/main/sql/05_customer_analysis.sql">05_customer_analysis</a> |

## Hallazgos principales

### 📊 Dashboard Preview

![Customer Sales Analysis Dashboard](dashboard/dashboard_preview.png)

**1. Los clientes recurrentes generan la mayor parte de los ingresos**

- El **71.14%** de los clientes realizó más de un pedido durante 2017 y generó el **86.48%** de los ingresos totales.

**2. Los ingresos se concentran en los clientes de mayor valor**

- El **20% de los clientes con mayor gasto** aportó aproximadamente el **60.22%** de los ingresos totales.

**3. Consumer es el segmento que genera mayores ingresos**
 
 - Consumer aportó el **45.27%** de los ingresos, seguido de Corporate con **32.98%** y Home Office con **21.75%**.

## Conclusión y Recomendación

> Los resultados indican que los clientes recurrentes y el grupo que más gasta son una importante fuente de ingresos. Sin embargo, no permiten afirmar que los clientes que más gastaron o los que pertenecen al segmento Consumer sean necesariamente recurrentes

> Convendría evaluar una estrategia de fidelización piloto para incentivar la recurrencia de compra, dando seguimiento a los clientes recurrentes, midiendo su frecuencia de compra, así como sus ingresos generados. Esto permitirá determinar si la estrategia contribuye a incrementar las ventas antes de considerar aplicarla a mayor escala.

## Estructura del repositorio

```text
customer-sales-analysis-sql-excel/
│
├── sql/
│   ├── 01_database_table_creation.sql
│   ├── 02_data_loading.sql
│   ├── 03_data_transformation.sql
│   ├── 04_data_verification.sql
│   └── 05_customer_analysis.sql
│
├── dashboard/
│   ├── customer_sales_analysis_dashboard.xlsx
│   └── dashboard_preview.png
│
├── .gitignore
├── README.md
```

## Fuente de datos

**Dataset:** [Superstore Dataset — Kaggle](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final)

El conjunto de datos contiene transacciones de ventas, información de clientes, detalles de productos y registros de pedidos correspondientes al período 2014–2017.
