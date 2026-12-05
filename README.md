# RetailPro | Pre-entrega 4
## Extrayendo métricas clave con SQL

### Descripción del proyecto

Esta pre-entrega corresponde al Módulo 4 del proyecto **RetailPro**, desarrollado para el curso Data Analytics Comisión #91095.

El objetivo de esta etapa es utilizar SQL para responder preguntas de negocio reales a partir de la base de datos **Ventas_Tech_DB**, generando métricas, rankings y análisis que permitan transformar datos en información útil para la toma de decisiones.

Las consultas desarrolladas constituyen el primer paso del proceso de análisis de datos y servirán como base para la construcción de visualizaciones y dashboards en Power BI durante las próximas etapas del proyecto.

---

## Objetivos de la entrega

- Obtener métricas comerciales mediante consultas SQL.
- Aplicar funciones de agregación como `SUM()`, `COUNT()` y `AVG()`.
- Utilizar `GROUP BY` y `HAVING` para resumir información.
- Construir rankings de productos según facturación.
- Identificar clientes recurrentes.
- Comparar el desempeño de los productos respecto al promedio general de ventas.
- Generar información útil para la toma de decisiones comerciales.

---

## Estructura del repositorio

```text
RetailPro/
│
├── ventas_tech_db.sql
├── m4_consultas_negocio.sql
└── README.md
```

### Archivos incluidos

#### ventas_tech_db.sql

Contiene la creación de la base de datos **Ventas_Tech_DB**, incluyendo tablas, relaciones y datos de ejemplo utilizados durante el proyecto.

#### m4_consultas_negocio.sql

Archivo principal de esta entrega.

Incluye las cuatro consultas de negocio solicitadas en la consigna:

1. Resumen ejecutivo mensual.
2. Ranking de productos por facturación.
3. Clientes recurrentes.
4. Productos por encima o por debajo del promedio de facturación.

Además, incorpora un bloque final con hallazgos obtenidos a partir de los resultados generados por las consultas.

#### README.md

Documento de referencia que describe el proyecto, la estructura del repositorio y las instrucciones necesarias para ejecutar el trabajo.

---

## Base de datos utilizada

**Base de datos:** `Ventas_Tech_DB`

**Tabla analizada:** `ventas`

Campos utilizados:

- `id_cliente`
- `id_producto`
- `cantidad`
- `precio_unitario`
- `fecha_venta`

---

## Consultas desarrolladas

### Consulta 1. Resumen ejecutivo mensual

Permite conocer:

- Total facturado.
- Cantidad de pedidos realizados.
- Ticket promedio de venta.

Agrupado por mes utilizando la fecha de venta.

### Consulta 2. Ranking de productos

Obtiene el Top 5 de productos según:

- Unidades vendidas.
- Facturación total generada.

Permite identificar los productos con mejor desempeño comercial.

### Consulta 3. Clientes recurrentes

Identifica los clientes que realizaron más de un pedido mostrando:

- Cantidad de pedidos.
- Total gastado.

Facilita el análisis de fidelización de clientes.

### Consulta 4. Productos por encima o por debajo del promedio

Calcula la facturación total por producto y la compara con el promedio general de facturación por producto mediante el uso de:

- `WITH`
- Subconsultas
- `CASE WHEN`

Cada producto queda clasificado como:

- **Por encima**
- **Por debajo**

del promedio de facturación.

---

## Instrucciones de ejecución

### Requisitos

- Microsoft SQL Server.
- SQL Server Management Studio (SSMS) o una herramienta compatible.

### Paso 1: Crear la base de datos

Abrir y ejecutar el archivo:

```sql
ventas_tech_db.sql
```

Este script creará la base de datos **Ventas_Tech_DB** junto con sus tablas y datos de ejemplo.

### Paso 2: Ejecutar las consultas de negocio

Abrir el archivo:

```sql
m4_consultas_negocio.sql
```

Seleccionar la base de datos:

```sql
USE Ventas_Tech_DB;
GO
```

Ejecutar el script completo o cada consulta de forma individual.

### Paso 3: Analizar los resultados

El script devolverá:

- Resumen mensual de ventas.
- Ranking de productos.
- Listado de clientes recurrentes.
- Comparación de productos respecto al promedio de facturación.

Finalmente, se podrán registrar conclusiones y hallazgos de negocio en el bloque de comentarios incluido al final del archivo SQL.

---

## Herramientas utilizadas

- SQL Server
- SQL Server Management Studio (SSMS)
- GitHub

---

## Autora

**Lismar Moreno**

---

## Estado del proyecto

✅ Base de datos desarrollada (M3)

✅ Consultas de negocio implementadas (M4)

✅ Repositorio público en GitHub

✅ Documentación incorporada mediante README

✅ Proyecto preparado para futuras integraciones con Power BI
