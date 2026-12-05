/* =====================================================
   PRE-ENTREGA 4
   Motor utilizado: SQL Server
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
)

SELECT
    fp.id_producto,
    fp.total_facturado,
    CASE
        WHEN fp.total_facturado > (
            SELECT AVG(total_facturado)
            FROM facturacion_producto
        )
        THEN 'Por encima'
        ELSE 'Por debajo'
    END AS comparacion_promedio
FROM facturacion_producto fp
ORDER BY fp.total_facturado DESC;
GO

/* =====================================================
   HALLAZGOS DE NEGOCIO
   ===================================================== */

-- Hallazgo 1 — Concentración de facturación
-- El producto 1 lidera la facturación con $3.600, representando el 55,87% 
-- de los ingresos totales. Junto con el producto 3, concentra el 76,82% de la facturación.
-- Fuente: resultado de consultas 1, 2 y 4.

-- Hallazgo 2 — Comportamiento de clientes
-- Los cinco clientes registrados realizaron dos compras cada uno. 
-- El cliente 1 lidera el gasto acumulado con $2.640, equivalente al 40,97% 
-- de la facturación total.
-- Fuente: resultado de consulta 3.

-- Hallazgo 3 — Distribución de ingresos por producto
-- Solo dos de los seis productos superan el promedio de facturación de $1.074. 
-- Los cuatro restantes se encuentran por debajo, lo que evidencia una concentración 
-- de ingresos en pocos productos.
-- Fuente: resultado de consulta 4.