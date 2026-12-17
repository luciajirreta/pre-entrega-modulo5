-- PRE-ENTREGA MODULO 5
-- Analisis avanzado de ventas con Window Functions
-- Base de datos: tienda
-- Se consideran unicamente los pedidos completados.

-- CTE 1: Calcular las ventas totales por mes y categoria.
WITH ventas_mensuales AS (
    SELECT
        DATE_TRUNC('month', p.fecha_pedido) AS mes,
        c.nombre_categoria AS categoria,
        SUM(dp.subtotal) AS venta_total
    FROM pedidos AS p
    INNER JOIN detalle_pedidos AS dp
        ON p.pedido_id = dp.pedido_id
    INNER JOIN productos AS pr
        ON dp.producto_id = pr.producto_id
    INNER JOIN categorias AS c
        ON pr.categoria_id = c.categoria_id
    WHERE p.estado = 'Completado'
    GROUP BY
        DATE_TRUNC('month', p.fecha_pedido),
        c.nombre_categoria
),

-- CTE 2: Calcular ranking, acumulado y promedio historico.
metricas_ventana AS (
    SELECT
        mes,
        categoria,
        venta_total,

        -- Ranking de categorias dentro de cada mes.
        RANK() OVER (
            PARTITION BY mes
            ORDER BY venta_total DESC
        ) AS ranking,

        -- Ventas acumuladas por categoria.
        SUM(venta_total) OVER (
            PARTITION BY categoria
            ORDER BY mes ASC
        ) AS venta_acumulada,

        -- Promedio mensual historico de cada categoria.
        AVG(venta_total) OVER (
            PARTITION BY categoria
        ) AS promedio_historico

    FROM ventas_mensuales
)

-- Consulta final: clasificar el rendimiento mensual.
SELECT
    mes,
    categoria,
    venta_total,
    ranking,
    venta_acumulada,
    CASE
        WHEN venta_total >= promedio_historico
            THEN 'Exitoso'
        ELSE 'Bajo el promedio'
    END AS rendimiento
FROM metricas_ventana
ORDER BY mes ASC, ranking ASC, categoria ASC;
