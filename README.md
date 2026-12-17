# Pre-entrega-modulo5
Objetivo

Realizar un análisis avanzado de ventas mediante consultas SQL que permitan evaluar el rendimiento mensual de las categorías de productos, identificar las categorías con mayores ventas y analizar su evolución a lo largo del tiempo.

Herramientas utilizadas

PostgreSQL

pgAdmin 4

GitHub

Base de datos

Se utiliza la base de datos tienda, trabajando con las siguientes tablas:

pedidos

detalle_pedidos

productos

categorias

Para el análisis se consideran únicamente los pedidos completados.

Desarrollo del análisis

El script se estructura en dos CTEs:

1. ventas_mensuales

Calcula las ventas totales por mes y categoría mediante INNER JOIN, DATE_TRUNC, SUM y GROUP BY.

2. metricas_ventana

Utiliza funciones de ventana para calcular:

Ranking mensual de categorías mediante RANK().

Ventas acumuladas por categoría mediante SUM() OVER().

Promedio histórico mensual por categoría mediante AVG() OVER().

3. Consulta final

Utiliza CASE WHEN para comparar las ventas mensuales de cada categoría con su promedio histórico, clasificando su rendimiento en:

Exitoso: ventas iguales o superiores al promedio.

Bajo el promedio: ventas inferiores al promedio.

Conceptos aplicados

Common Table Expressions (CTEs).

Window Functions.

PARTITION BY.

ORDER BY.

Running Total.

Funciones de agregación.

Manejo de fechas.

Lógica condicional con CASE WHEN.

JOINs entre múltiples tablas.

Archivo de entrega

preentrega_analisis_avanzado.sql

Instrucciones de ejecución

Abrir pgAdmin 4.

Conectarse a la base de datos tienda.

Abrir el archivo preentrega_analisis_avanzado.sql.

Ejecutar el script completo.

Visualizar el reporte de ventas generado.

Conclusión

El análisis permite transformar los datos de ventas en información relevante para la toma de decisiones de negocio, facilitando la identificación de las categorías con mejor rendimiento y el seguimiento de su evolución mensual.
