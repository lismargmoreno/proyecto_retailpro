/* =====================================================
   PRE-ENTREGA 4
   Archivo: m4_consultas_negocio.sql
   Base de datos: Ventas_Tech_DB
   ===================================================== */

USE Ventas_Tech_DB;
GO

/* =====================================================
   CONSULTA 1 - RESUMEN EJECUTIVO MENSUAL
   Total facturado, cantidad de pedidos y ticket promedio
   agrupados por mes
   ===================================================== */

SELECT
    MONTH(fecha_venta) AS mes,
    SUM(cantidad * precio_unitario) AS total_facturado,
    COUNT(*) AS cantidad_pedidos,
    AVG(cantidad * precio_unitario) AS ticket_promedio
FROM ventas
GROUP BY MONTH(fecha_venta)
ORDER BY mes;
GO

/* =====================================================
   CONSULTA 2 - RANKING DE PRODUCTOS
   Top 5 productos por total facturado
   ===================================================== */

SELECT TOP 5
    id_producto,
    SUM(cantidad) AS unidades_vendidas,
    SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY total_facturado DESC;
GO

/* =====================================================
   CONSULTA 3 - CLIENTES RECURRENTES
   Clientes con más de un pedido
   ===================================================== */

SELECT
    id_cliente,
    COUNT(*) AS cantidad_pedidos,
    SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1
ORDER BY total_gastado DESC;
GO

/* =====================================================
   CONSULTA 4 - PRODUCTOS POR ENCIMA / DEBAJO
   DEL PROMEDIO DE FACTURACIÓN
   ===================================================== */

WITH facturacion_producto AS (
    SELECT
        id_producto,
        SUM(cantidad * precio_unitario) AS total_facturado
    FROM ventas
    GROUP BY id_producto
),
promedio_facturacion AS (
    SELECT
        AVG(total_facturado) AS promedio_general
    FROM facturacion_producto
)

SELECT
    fp.id_producto,
    fp.total_facturado,
    CASE
        WHEN fp.total_facturado > pg.promedio_general
            THEN 'Por encima'
        ELSE 'Por debajo'
    END AS comparacion_promedio
FROM facturacion_producto fp
CROSS JOIN promedio_facturacion pg
ORDER BY fp.total_facturado DESC;
GO

/* =====================================================
   HALLAZGOS DE NEGOCIO
   (Actualizar según los resultados obtenidos al ejecutar
   las consultas sobre tu base de datos)
   ===================================================== */

-- Hallazgo 1:
-- El producto con mayor facturación lidera claramente
-- las ventas y representa una parte significativa
-- de los ingresos totales.

-- Hallazgo 2:
-- Existen clientes recurrentes que realizaron más
-- de un pedido y generan una proporción importante
-- de la facturación.

-- Hallazgo 3:
-- La facturación se concentra en pocos productos,
-- mientras que varios quedan por debajo del promedio
-- de ingresos por producto.