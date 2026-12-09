# QUANTIX S.A.C. | Dashboard de Análisis de Ventas

### Inteligencia Comercial | PostgreSQL + Power BI

Proyecto de análisis de datos comerciales desarrollado mediante PostgreSQL y Microsoft Power BI, orientado a transformar datos de ventas en información útil para la toma de decisiones empresariales.

---

## Descripción del proyecto

QUANTIX S.A.C. es un proyecto de inteligencia comercial que integra una base de datos relacional en PostgreSQL con un dashboard interactivo desarrollado en Power BI.

El proyecto permite analizar el comportamiento de las ventas, identificar productos destacados, evaluar el rendimiento comercial y examinar los principales indicadores del negocio.

Se utiliza un conjunto de datos de demostración para representar las operaciones comerciales de una empresa.

## Objetivos

- Diseñar e implementar una base de datos relacional en PostgreSQL.
- Aplicar consultas SQL para la extracción y análisis de información.
- Integrar PostgreSQL con Power BI.
- Construir indicadores clave de rendimiento (KPI).
- Desarrollar visualizaciones interactivas para el análisis comercial.
- Facilitar la interpretación de resultados mediante dashboards.

## Tecnologías utilizadas

| Tecnología | Aplicación |
|---|---|
| PostgreSQL 18 | Gestión de la base de datos |
| pgAdmin 4 | Administración y consultas SQL |
| Microsoft Power BI | Desarrollo del dashboard |
| SQL | Consultas, funciones, procedimientos y vistas |
| DAX | Indicadores y cálculos en Power BI |

## Arquitectura del proyecto

El flujo de trabajo se organiza de la siguiente manera:

**PostgreSQL → Consultas SQL → Conexión de datos → Power BI → Dashboard interactivo**

PostgreSQL almacena y organiza la información comercial. Posteriormente, Power BI se conecta a la base de datos para construir indicadores y visualizaciones.

## Base de datos

La base de datos utilizada es:

`db_ventas_comercial`

Se organiza en tres esquemas principales:

| Esquema | Descripción |
|---|---|
| comercial | Almacena la información de las operaciones comerciales |
| auditoria | Registra cambios relevantes en los datos |
| analisis | Contiene vistas destinadas al análisis empresarial |

### Principales tablas

- categorias
- clientes
- sucursales
- productos
- vendedores
- ventas
- detalle_ventas
- pagos

### Componentes SQL implementados

- Consultas SQL.
- JOIN y subconsultas.
- Common Table Expressions (CTE).
- Funciones.
- Procedimientos almacenados.
- Triggers.
- Vistas de análisis.
- Índices.

## Dashboard de Power BI

El dashboard está compuesto por cuatro páginas:

### 1. Resumen Ejecutivo

Presenta una visión general del comportamiento comercial mediante indicadores como:

- Ingresos totales.
- Total de ventas.
- Clientes activos.
- Unidades vendidas.
- Ticket promedio.

Incluye filtros por año, mes, sucursal, categoría y vendedor.

### 2. Productos y Clientes

Permite analizar:

- Productos más vendidos.
- Ingresos por producto.
- Mejores clientes.
- Distribución de clientes por ciudad.

### 3. Rendimiento Comercial

Permite evaluar el desempeño de vendedores y sucursales mediante:

- Ventas completadas por vendedor.
- Ingresos generados por vendedor.
- Ingresos por sucursal.
- Unidades vendidas por sucursal.

### 4. Base de Datos

Presenta indicadores sobre los registros comerciales y visualizaciones relacionadas con:

- Distribución de ventas por estado.
- Distribución de métodos de pago.
- Productos registrados por categoría.
- Ingresos por método de pago.

---

## Estructura del repositorio

```text
QUANTIX-SAC-Dashboard-Ventas/
│
├── README.md
│
├── database/
│   └── Ventas_Comerciales.sql
│
├── powerbi/
│   └── QUANTIX_Dashboard.pbix
│
├── documentation/
│
├── screenshots/
│   ├── 01_Resumen_Ejecutivo.png
│   ├── 02_Productos_Clientes.png
│   ├── 03_Rendimiento_Comercial.png
│   └── 04_Base_Datos.png
│
└── LICENSE
```

## Instalación y ejecución

### Requisitos

- PostgreSQL 18.
- pgAdmin 4.
- Microsoft Power BI Desktop.

### Paso 1. Crear la base de datos

Crear una base de datos llamada:

`db_ventas_comercial`

### Paso 2. Crear los esquemas

Ejecutar en PostgreSQL:

```sql
CREATE SCHEMA comercial;
CREATE SCHEMA auditoria;
CREATE SCHEMA analisis;
```

### Paso 3. Ejecutar el script SQL

Abrir `Ventas_Comerciales.sql` desde pgAdmin 4 y ejecutar el script para crear las estructuras y cargar los datos.

### Paso 4. Conectar Power BI

Desde Power BI Desktop:

1. Seleccionar Obtener datos.
2. Elegir Base de datos PostgreSQL.
3. Servidor: `localhost`.
4. Base de datos: `db_ventas_comercial`.
5. Seleccionar las tablas y vistas necesarias.
6. Cargar los datos.

### Paso 5. Abrir el dashboard

Abrir el archivo `QUANTIX_Dashboard.pbix` para explorar las visualizaciones.

---

## Resultados del proyecto

El proyecto integra una base de datos relacional con una solución de inteligencia comercial que permite:

- Centralizar información de ventas.
- Analizar el comportamiento de los clientes.
- Identificar productos destacados.
- Evaluar el rendimiento de vendedores y sucursales.
- Visualizar indicadores comerciales.
- Explorar información mediante filtros interactivos.

## Autor

**Ricardo Manuel Vargas Quispe**

Estudiante de Estadística  
Universidad Nacional San Luis Gonzaga de Ica  
Ica, Perú | 2026

**Área de interés:** Data Analytics | Business Intelligence | Data Visualization

---

*QUANTIX S.A.C. — Inteligencia Comercial.*