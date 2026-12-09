-- =========================================
-- PROYECTO: QUANTIX S.A.C.
-- FASE 01: TABLAS MAESTRAS 
-- =========================================


-- TABLA: CATEGORIAS

CREATE TABLE comercial.categorias(
   id_categoria SERIAL PRIMARY KEY,
   nombre_categoria VARCHAR(100) NOT NULL UNIQUE,
   descripcion TEXT
);

-- TABLA: CLIENTES

CREATE TABLE comercial.clientes (
    id_cliente SERIAL PRIMARY KEY,
	nombres VARCHAR(100) NOT NULL,
	apellidos VARCHAR(100) NOT NULL,
	dni CHAR(8) UNIQUE,
	correo VARCHAR(150) UNIQUE,
	telefono VARCHAR(20),
	ciudad VARCHAR(100),
	fecha_registro DATE DEFAULT CURRENT_DATE	
);

-- TABLA: SUCURSALES

CREATE TABLE comercial.sucursales (
    id_sucursal SERIAL PRIMARY KEY,
	nombre_sucursal VARCHAR(100) NOT NULL,
	ciudad VARCHAR(100) NOT NULL,
	direccion VARCHAR(200),
    fecha_apertura DATE
);

-- TABLA: PRODUCTOS

CREATE TABLE comercial.productos (
    id_producto SERIAL PRIMARY KEY,
	nombre_producto VARCHAR(150) NOT NULL,
	id_categoria INT NOT NULL,
	precio DECIMAL(10,2) NOT NULL CHECK (precio >=0),
	stock INT NOT NULL DEFAULT 0 CHECK (stock >=0),
	estado BOOLEAN DEFAULT TRUE,

	CONSTRAINT fK_producto_categoria
	     FOREIGN KEY (id_categoria)
		 REFERENCES comercial.categorias(id_categoria)		 
);


-- =========================================
--  TABLAS TRANSACCIONALES
-- =========================================


-- TABLA: VENDEDORES

CREATE TABLE comercial.vendedores (
    id_vendedor SERIAL PRIMARY KEY,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    dni CHAR(8) UNIQUE,
    correo VARCHAR(150) UNIQUE,
    telefono VARCHAR(20),
    id_sucursal INT NOT NULL,
    fecha_contratacion DATE NOT NULL,
    salario DECIMAL(10,2) CHECK (salario >= 0),
    estado BOOLEAN DEFAULT TRUE,

    CONSTRAINT fk_vendedor_sucursal
        FOREIGN KEY (id_sucursal)
        REFERENCES comercial.sucursales(id_sucursal)
);

-- TABLA: VENTAS

CREATE TABLE comercial.ventas (
    id_venta SERIAL PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_vendedor INT NOT NULL,
    id_sucursal INT NOT NULL,
    fecha_venta TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    tipo_comprobante VARCHAR(30),
    numero_comprobante VARCHAR(30) UNIQUE,
    estado VARCHAR(20) DEFAULT 'COMPLETADA',

    CONSTRAINT fk_venta_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES comercial.clientes(id_cliente),

    CONSTRAINT fk_venta_vendedor
        FOREIGN KEY (id_vendedor)
        REFERENCES comercial.vendedores(id_vendedor),

    CONSTRAINT fk_venta_sucursal
        FOREIGN KEY (id_sucursal)
        REFERENCES comercial.sucursales(id_sucursal),

    CONSTRAINT chk_estado_venta
        CHECK (estado IN ('COMPLETADA', 'PENDIENTE', 'ANULADA'))
);

-- TABLA: DETALLE_VENTAS

CREATE TABLE comercial.detalle_ventas (
    id_detalle SERIAL PRIMARY KEY,
    id_venta INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL CHECK (cantidad > 0),
    precio_unitario DECIMAL(10,2) NOT NULL CHECK (precio_unitario >= 0),
    descuento DECIMAL(10,2) DEFAULT 0 CHECK (descuento >= 0),

    CONSTRAINT fk_detalle_venta
        FOREIGN KEY (id_venta)
        REFERENCES comercial.ventas(id_venta),

    CONSTRAINT fk_detalle_producto
        FOREIGN KEY (id_producto)
        REFERENCES comercial.productos(id_producto),

    CONSTRAINT uq_venta_producto
        UNIQUE (id_venta, id_producto)
);

-- TABLA: PAGOS

CREATE TABLE comercial.pagos (
    id_pago SERIAL PRIMARY KEY,
    id_venta INT NOT NULL,
    fecha_pago TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    monto DECIMAL(10,2) NOT NULL CHECK (monto > 0),
    metodo_pago VARCHAR(30) NOT NULL,
    estado_pago VARCHAR(20) DEFAULT 'CONFIRMADO',

    CONSTRAINT fk_pago_venta
        FOREIGN KEY (id_venta)
        REFERENCES comercial.ventas(id_venta),

    CONSTRAINT chk_metodo_pago
        CHECK (metodo_pago IN (
            'EFECTIVO',
            'TARJETA',
            'TRANSFERENCIA',
            'YAPE',
            'PLIN'
        )),

    CONSTRAINT chk_estado_pago
        CHECK (estado_pago IN (
            'CONFIRMADO',
            'PENDIENTE',
            'RECHAZADO'
        ))
);

-- =========================================
-- FASE 02: GENERACION E INSERCION DE DATOS
-- =========================================

-- CATEGORIAS

INSERT INTO comercial.categorias
(nombre_categoria, descripcion)
VALUES
('Tecnología', 'Equipos electrónicos y tecnológicos'),
('Informática', 'Computadoras y accesorios'),
('Electrodomésticos', 'Productos para el hogar'),
('Muebles', 'Mobiliario para oficina y hogar'),
('Telefonía', 'Dispositivos móviles'),
('Audio', 'Equipos de sonido'),
('Accesorios', 'Accesorios tecnológicos'),
('Oficina', 'Materiales y equipos de oficina');

-- SUCURSALES

INSERT INTO comercial.sucursales
(nombre_sucursal, ciudad, direccion, fecha_apertura)
VALUES
('Sucursal Central', 'Lima', 'Av. Arequipa 450', '2020-01-15'),
('Sucursal Ica', 'Ica', 'Av. San Martin 320', '2021-03-10'),
('Sucursal Arequipa', 'Arequipa', 'Av. Ejército 120', '2021-08-20'),
('Sucursal Cusco', 'Cusco', 'Av. Cultura 550', '2022-02-12'),
('Sucursal Trujillo', 'Trujillo', 'Av. España 230', '2022-06-18');

-- PRODUCTOS

INSERT INTO comercial.productos
(nombre_producto, id_categoria, precio, stock)
VALUES
('Laptop Lenovo IdeaPad', 2, 2500.00, 30),
('Laptop HP Pavilion', 2, 3200.00, 25),
('Mouse Logitech', 7, 65.00, 100),
('Teclado Mecánico', 7, 180.00, 60),
('Monitor Samsung 24', 1, 750.00, 40),
('Smartphone Samsung A55', 5, 1600.00, 35),
('iPhone 15', 5, 3500.00, 20),
('Audífonos Sony', 6, 450.00, 50),
('Impresora Epson', 8, 850.00, 25),
('Escritorio Ejecutivo', 4, 650.00, 15),
('Refrigeradora LG', 3, 2800.00, 12),
('Parlante JBL', 6, 380.00, 45);

-- CLIENTES

INSERT INTO comercial.clientes
(nombres, apellidos, dni, correo, telefono, ciudad)
VALUES
('Carlos', 'Ramirez Torres', NULL, 'carlos@gmail.com', NULL, 'Ica'),
('Maria', 'Lopez Fernandez', NULL, 'maria@gmail.com', NULL, 'Lima'),
('Jose', 'Mendoza Ruiz', NULL, 'jose@gmail.com', NULL, 'Arequipa'),
('Ana', 'Castillo Perez', NULL, 'ana@gmail.com', NULL, 'Cusco'),
('Luis', 'Vargas Flores', NULL, 'luis@gmail.com', NULL, 'Trujillo'),
('Sofia', 'Gutierrez Diaz', NULL, 'sofia@gmail.com', NULL, 'Ica'),
('Pedro', 'Torres Silva', NULL, 'pedro@gmail.com', NULL, 'Lima'),
('Lucia', 'Herrera Ramos', NULL, 'lucia@gmail.com', NULL, 'Arequipa'),
('Miguel', 'Quispe Rojas', NULL, 'miguel@gmail.com', NULL, 'Ica'),
('Valeria', 'Morales Castro', NULL, 'valeria@gmail.com', NULL, 'Cusco');

-- =========================================
--  GENERACION DE DATOS TRANSACCIONALES  
-- =========================================

-- VENDEDORES

INSERT INTO comercial.vendedores
(nombres, apellidos, dni, correo, telefono,
 id_sucursal, fecha_contratacion, salario)
VALUES
('Andres', 'Gonzales Ruiz', NULL, 'andres@quantix.com', NULL, 1, '2022-01-10', 1800),
('Daniela', 'Perez Lopez', NULL, 'daniela@quantix.com', NULL, 2, '2022-03-15', 1900),
('Fernando', 'Castro Diaz', NULL, 'fernando@quantix.com', NULL, 3, '2022-05-20', 2000),
('Gabriela', 'Torres Silva', NULL, 'gabriela@quantix.com', NULL, 4, '2022-07-12', 1850),
('Ricardo', 'Mendoza Flores', NULL, 'ricardo@quantix.com', NULL, 5, '2022-09-18', 2100),
('Valentina', 'Rojas Perez', NULL, 'valentina@quantix.com', NULL, 1, '2023-01-10', 1900),
('Jorge', 'Vargas Ramos', NULL, 'jorge@quantix.com', NULL, 2, '2023-02-15', 1800),
('Camila', 'Herrera Ruiz', NULL, 'camila@quantix.com', NULL, 3, '2023-04-20', 1950),
('Diego', 'Morales Castro', NULL, 'diego@quantix.com', NULL, 4, '2023-06-12', 2000),
('Luciana', 'Flores Diaz', NULL, 'luciana@quantix.com', NULL, 5, '2023-08-18', 1850),
('Alberto', 'Ramirez Silva', NULL, 'alberto@quantix.com', NULL, 1, '2023-10-10', 2100),
('Patricia', 'Lopez Torres', NULL, 'patricia@quantix.com', NULL, 2, '2024-01-15', 1900),
('Sebastian', 'Quispe Mendoza', NULL, 'sebastian@quantix.com', NULL, 3, '2024-03-20', 1800),
('Mariana', 'Castillo Rojas', NULL, 'mariana@quantix.com', NULL, 4, '2024-05-12', 1950),
('Gabriel', 'Silva Herrera', NULL, 'gabriel@quantix.com', NULL, 5, '2024-07-18', 2000),
('Alejandra', 'Ruiz Morales', NULL, 'alejandra@quantix.com', NULL, 1, '2024-09-10', 1850),
('Martin', 'Diaz Gonzales', NULL, 'martin@quantix.com', NULL, 2, '2025-01-15', 2100),
('Carolina', 'Perez Vargas', NULL, 'carolina@quantix.com', NULL, 3, '2025-03-20', 1900),
('Eduardo', 'Torres Ramirez', NULL, 'eduardo@quantix.com', NULL, 4, '2025-05-12', 1800),
('Natalia', 'Mendoza Lopez', NULL, 'natalia@quantix.com', NULL, 5, '2025-07-18', 1950);

-- VENTAS 

INSERT INTO comercial.ventas
(
    id_cliente,
    id_vendedor,
    id_sucursal,
    fecha_venta,
    tipo_comprobante,
    numero_comprobante,
    estado
)
SELECT
    FLOOR(RANDOM() * 10 + 1)::INT,
    FLOOR(RANDOM() * 20 + 1)::INT,
    FLOOR(RANDOM() * 5 + 1)::INT,
    TIMESTAMP '2024-01-01'
        + RANDOM() * (TIMESTAMP '2026-12-01' - TIMESTAMP '2024-01-01'),
    CASE
        WHEN RANDOM() < 0.5 THEN 'BOLETA'
        ELSE 'FACTURA'
    END,
    'QTX-' || LPAD(n::TEXT, 6, '0'),
    CASE
        WHEN RANDOM() < 0.90 THEN 'COMPLETADA'
        WHEN RANDOM() < 0.95 THEN 'PENDIENTE'
        ELSE 'ANULADA'
    END
FROM generate_series(1, 1000) AS n;

-- DETALLES DE VENTAS

INSERT INTO comercial.detalle_ventas
(
    id_venta,
    id_producto,
    cantidad,
    precio_unitario,
    descuento
)
SELECT
    v.id_venta,
    p.id_producto,
    FLOOR(RANDOM() * 4 + 1)::INT,
    p.precio,
    CASE
        WHEN RANDOM() < 0.20 THEN ROUND((p.precio * 0.05)::NUMERIC, 2)
        ELSE 0
    END
FROM comercial.ventas v
CROSS JOIN LATERAL (
    SELECT id_producto, precio
    FROM comercial.productos
    ORDER BY RANDOM()
    LIMIT FLOOR(RANDOM() * 4 + 1)::INT
) p;

-- PAGOS

INSERT INTO comercial.pagos
(
    id_venta,
    fecha_pago,
    monto,
    metodo_pago,
    estado_pago
)
SELECT
    v.id_venta,
    v.fecha_venta + INTERVAL '1 hour',
    ROUND(
        SUM(d.cantidad * d.precio_unitario - d.descuento)::NUMERIC,
        2
    ),
    CASE FLOOR(RANDOM() * 5)::INT
        WHEN 0 THEN 'EFECTIVO'
        WHEN 1 THEN 'TARJETA'
        WHEN 2 THEN 'TRANSFERENCIA'
        WHEN 3 THEN 'YAPE'
        ELSE 'PLIN'
    END,
    'CONFIRMADO'
FROM comercial.ventas v
JOIN comercial.detalle_ventas d
    ON v.id_venta = d.id_venta
WHERE v.estado = 'COMPLETADA'
GROUP BY v.id_venta, v.fecha_venta;


-- =========================================
--  FASE 03: CONSULTAS SQL
--  PREGUNTAS PRINCIPALES DE LA EMPRESA 
-- =========================================

-- PARTE 01

-- ¿Quiénes son nuestros clientes?
SELECT * FROM comercial.clientes;

-- ¿Cuáles son nuestros productos más caros?
SELECT nombre_producto, precio
FROM comercial.productos
ORDER BY precio DESC;

-- ¿En qué ciudades tenemos clientes?
SELECT DISTINCT ciudad FROM comercial.clientes;

-- PARTE 02

-- ¿Cuál es el precio promedio de nuestros productos?
SELECT
    ROUND(AVG(precio), 2) AS precio_promedio
FROM comercial.productos;

-- ¿Cuántos productos tenemos en cada categoría?
SELECT
    c.nombre_categoria,
    COUNT(p.id_producto) AS cantidad_productos
FROM comercial.categorias c
INNER JOIN comercial.productos p
    ON c.id_categoria = p.id_categoria
GROUP BY c.nombre_categoria
ORDER BY cantidad_productos DESC;

-- ¿Cómo evolucionaron las operaciones comerciales?
SELECT
    EXTRACT(YEAR FROM fecha_venta) AS anio,
    COUNT(*) AS cantidad_ventas
FROM comercial.ventas
GROUP BY anio
ORDER BY anio;

-- Clasificamos productos por precio
SELECT
    nombre_producto,
    precio,
    CASE
        WHEN precio < 200 THEN 'ECONOMICO'
        WHEN precio < 1000 THEN 'INTERMEDIO'
        ELSE 'PREMIUM'
    END AS clasificacion
FROM comercial.productos
ORDER BY precio DESC;

-- SUCURSALES CON MAS DE 150 VENTAS
SELECT
    s.nombre_sucursal,
    COUNT(v.id_venta) AS cantidad_ventas
FROM comercial.sucursales s
INNER JOIN comercial.ventas v
    ON s.id_sucursal = v.id_sucursal
GROUP BY s.nombre_sucursal
HAVING COUNT(v.id_venta) > 150
ORDER BY cantidad_ventas DESC;

-- PARTE 03

-- VENTAS CON INFORMACION DE CLIENTES
SELECT
    v.id_venta,
    v.fecha_venta,
    c.nombres,
    c.apellidos,
    v.estado
FROM comercial.ventas v
INNER JOIN comercial.clientes c
    ON v.id_cliente = c.id_cliente
ORDER BY v.fecha_venta DESC;

-- VENTAS CON VENDEDORES Y SUCURSALES
SELECT
    v.id_venta,
    ve.nombres AS vendedor,
    s.nombre_sucursal,
    v.fecha_venta,
    v.estado
FROM comercial.ventas v
INNER JOIN comercial.vendedores ve
    ON v.id_vendedor = ve.id_vendedor
INNER JOIN comercial.sucursales s
    ON v.id_sucursal = s.id_sucursal;

-- DETALLES COMPLETOS DE LAS VENTAS
SELECT
    v.id_venta,
    v.fecha_venta,
    c.nombres || ' ' || c.apellidos AS cliente,
    p.nombre_producto,
    d.cantidad,
    d.precio_unitario,
    d.descuento,
    (d.cantidad * d.precio_unitario - d.descuento) AS subtotal
FROM comercial.ventas v
INNER JOIN comercial.clientes c
    ON v.id_cliente = c.id_cliente
INNER JOIN comercial.detalle_ventas d
    ON v.id_venta = d.id_venta
INNER JOIN comercial.productos p
    ON d.id_producto = p.id_producto
ORDER BY v.id_venta;

-- DINERO GENERADO POR NUESTRA EMPRESA

-- NOTA: estamos calculando el importe de las ventas completadas,
-- no la suma de los pagos. Son conceptos distintos.

SELECT
    COUNT(DISTINCT v.id_venta) AS ventas_completadas,
    SUM(d.cantidad) AS unidades_vendidas,
    ROUND(
        SUM(d.cantidad * d.precio_unitario - d.descuento),
        2
    ) AS ingresos_totales
FROM comercial.ventas v
INNER JOIN comercial.detalle_ventas d
    ON v.id_venta = d.id_venta
WHERE v.estado = 'COMPLETADA';


-- CONSULTAS PERSONALES 

-- VENDEDORES DE LA SUCURSAL DE ICA
SELECT v.id_vendedor,v.nombres,v.apellidos,
v.correo,s.nombre_sucursal,s.ciudad 
FROM  comercial.vendedores v
INNER JOIN comercial.sucursales s 
ON v.id_sucursal = s.id_sucursal
WHERE s.ciudad='Ica'

-- LOS TRES PRODUCTOS MAS BARATOS
SELECT id_producto,
nombre_producto,
precio
FROM comercial.productos
ORDER BY precio ASC
LIMIT 3;

-- CANTIDAD DE CLIENTES POR CIUDAD
SELECT ciudad, COUNT(*) AS cantidad_clientes
FROM comercial.clientes 
GROUP BY ciudad ORDER BY
cantidad_clientes DESC;

-- SALARIO PROMEDIO DE NUESTROS VENDEDORES
SELECT 
   ROUND(AVG(SALARIO),2) AS salario_promedio,
   MIN(salario) AS salario_minimo,
   MAX(salario) AS salario_maximo,
   COUNT(*) AS total_vendedores
FROM comercial.vendedores;

-- VENDEDOR CON MAS VENTAS O SEA EL MAS CHAMBA
SELECT ve.id_vendedor,ve.nombres,
   ve.apellidos, COUNT(v.id_venta) AS total_ventas
FROM comercial.vendedores ve
INNER JOIN comercial.ventas v
     ON ve.id_vendedor= v.id_vendedor 
GROUP BY
    ve.id_vendedor,
	ve.nombres,
	ve.apellidos
ORDER BY total_ventas DESC
LIMIT 1;
   

-- =========================================
--  FASE 04: CONSULTAS MÁS COMPLEJAS
--  PREGUNTAS PRINCIPALES DE LA EMPRESA 
-- =========================================

-- SUBCONSULTAS (SUBQUERIES)
-- La gerencia quiere identificar que productos tienen
-- precios superiores al precio promedio del catálogo

SELECT nombre_producto,precio
FROM comercial.productos
WHERE precio > (
    SELECT AVG(precio)
    FROM comercial.productos)
ORDER BY precio DESC;

-- Necesitamos identficar a los clientes que tienen al menos
-- una venta completada
SELECT id_cliente, nombres, apellidos, ciudad
FROM comercial.clientes
WHERE id_cliente IN (
    SELECT id_cliente
    FROM comercial.ventas
    WHERE estado = 'COMPLETADA'
);

-- La gerencia necesita identificar a los vendedores que registraron
-- mas operaciones que el promedio de operaciones por vendedor

SELECT  ve.id_vendedor, ve.nombres, ve.apellidos,
 COUNT(v.id_venta) AS total_ventas
FROM comercial.vendedores ve
INNER JOIN comercial.ventas v
 ON ve.id_vendedor = v.id_vendedor
GROUP BY
    ve.id_vendedor, ve.nombres, ve.apellidos
HAVING COUNT(v.id_venta) > (
    SELECT AVG(total_ventas)
    FROM (
        SELECT COUNT(*) AS total_ventas
        FROM comercial.ventas
        GROUP BY id_vendedor
    ) AS promedio
)
ORDER BY total_ventas DESC;

-- CTE (COMMON TABLE EXPRESSIONS)
-- La gerencia necesita conocer cuánto dinero genera cada 
-- vendedor mediante ventas completadas

WITH ingresos_vendedor AS (
    SELECT
        ve.id_vendedor,
        ve.nombres,
        ve.apellidos,
        SUM(
            d.cantidad * d.precio_unitario - d.descuento
        ) AS ingresos
    FROM comercial.vendedores ve
    INNER JOIN comercial.ventas v
        ON ve.id_vendedor = v.id_vendedor
    INNER JOIN comercial.detalle_ventas d
        ON v.id_venta = d.id_venta
    WHERE v.estado = 'COMPLETADA'
    GROUP BY
        ve.id_vendedor,
        ve.nombres,
        ve.apellidos
)
SELECT *,
    ROUND(ingresos, 2) AS ingresos_redondeados
FROM ingresos_vendedor
ORDER BY ingresos DESC;

-- QUEREMOS COMO EVOLUCIONARON LOS INGRESOS DE LA EMPRESA
-- DURANTE LOS DIFERENTES MESES

WITH ventas_mensuales AS (
    SELECT
        DATE_TRUNC('month', v.fecha_venta) AS mes,
        SUM(
            d.cantidad * d.precio_unitario - d.descuento
        ) AS ingresos
    FROM comercial.ventas v
    INNER JOIN comercial.detalle_ventas d
        ON v.id_venta = d.id_venta
    WHERE v.estado = 'COMPLETADA'
    GROUP BY DATE_TRUNC('month', v.fecha_venta)
)

SELECT
    TO_CHAR(mes, 'YYYY-MM') AS periodo,
    ROUND(ingresos, 2) AS ingresos_mensuales
FROM ventas_mensuales
ORDER BY mes;

-- WINDOW FUNCTIONS

-- La gerencia quiere clasificar a sus vendedores segun la 
-- cantidad de ventas registradas
SELECT ve.id_vendedor,ve.nombres, ve.apellidos,
    COUNT(v.id_venta) AS total_ventas,

    RANK() OVER (
        ORDER BY COUNT(v.id_venta) DESC
    ) AS ranking

FROM comercial.vendedores ve

INNER JOIN comercial.ventas v
    ON ve.id_vendedor = v.id_vendedor

GROUP BY
    ve.id_vendedor,
    ve.nombres,
    ve.apellidos

ORDER BY ranking;

-- Clasificamos por Ranking de productos por ingresos
SELECT p.nombre_producto,
 SUM( d.cantidad * d.precio_unitario - d.descuento ) AS ingresos,
 DENSE_RANK() OVER (
        ORDER BY SUM(
            d.cantidad * d.precio_unitario - d.descuento
        ) DESC
    ) AS posicion
FROM comercial.productos p
INNER JOIN comercial.detalle_ventas d
    ON p.id_producto = d.id_producto
INNER JOIN comercial.ventas v
    ON d.id_venta = v.id_venta
WHERE v.estado = 'COMPLETADA'
GROUP BY p.id_producto, p.nombre_producto
ORDER BY posicion;

--Queremos identificar al mejor vendedor de cada sucursak
WITH rendimiento AS (
    SELECT
        s.nombre_sucursal,
        ve.nombres,
        ve.apellidos,
        COUNT(v.id_venta) AS total_ventas,
        RANK() OVER (
            PARTITION BY s.id_sucursal
            ORDER BY COUNT(v.id_venta) DESC
        ) AS posicion
    FROM comercial.vendedores ve
    INNER JOIN comercial.sucursales s
        ON ve.id_sucursal = s.id_sucursal
    INNER JOIN comercial.ventas v
        ON ve.id_vendedor = v.id_vendedor
    GROUP BY
        s.id_sucursal,
        s.nombre_sucursal,
        ve.id_vendedor,
        ve.nombres,
        ve.apellidos
)
SELECT *
FROM rendimiento
WHERE posicion = 1
ORDER BY nombre_sucursal;

-- LA GERENCIA QUIERE SABER SI LOS INGRESOS AUMENTARON O
-- DISMINUYERON RESPECTO AL MES ANTERIOR
WITH ventas_mensuales AS (
    SELECT
        DATE_TRUNC('month', v.fecha_venta) AS mes,
        SUM(d.cantidad * d.precio_unitario - d.descuento ) AS ingresos
    FROM comercial.ventas v
    INNER JOIN comercial.detalle_ventas d
        ON v.id_venta = d.id_venta
    WHERE v.estado = 'COMPLETADA'
    GROUP BY DATE_TRUNC('month', v.fecha_venta)
),
comparacion AS (
    SELECT
        mes,
        ingresos,
        LAG(ingresos) OVER (
            ORDER BY mes
        ) AS ingresos_mes_anterior
    FROM ventas_mensuales
)
SELECT
    TO_CHAR(mes, 'YYYY-MM') AS periodo,
    ROUND(ingresos, 2) AS ingresos_actuales,
    ROUND(ingresos_mes_anterior, 2) AS ingresos_anterior,
    ROUND(ingresos - ingresos_mes_anterior,2 ) AS variacion
FROM comparacion
ORDER BY mes;

-- REALIZAMOS LO CONTRARIO COMPARAR CADA MES CON EL SIGUIENTE
WITH ventas_mensuales AS (
    SELECT
        DATE_TRUNC('month', v.fecha_venta) AS mes,
        SUM(
            d.cantidad * d.precio_unitario - d.descuento
        ) AS ingresos
    FROM comercial.ventas v
    INNER JOIN comercial.detalle_ventas d
        ON v.id_venta = d.id_venta
    WHERE v.estado = 'COMPLETADA'
    GROUP BY DATE_TRUNC('month', v.fecha_venta))
SELECT
    TO_CHAR(mes, 'YYYY-MM') AS periodo,
    ROUND(ingresos, 2) AS ingresos_actuales,
    ROUND(
        LEAD(ingresos) OVER (ORDER BY mes),2 ) 
		AS ingresos_siguiente_mes
FROM ventas_mensuales
ORDER BY mes;

-- QUEREMOS CONOCER QUE PORCENTAJE DE LOS INGRESOS DE LA EMPRESA
-- CORRESPONDE A CADA SUCURSAL
WITH ingresos_sucursales AS (
    SELECT
        s.id_sucursal,s.nombre_sucursal,
        SUM( d.cantidad * d.precio_unitario - d.descuento
        ) AS ingresos
    FROM comercial.sucursales s
    INNER JOIN comercial.ventas v
        ON s.id_sucursal = v.id_sucursal
    INNER JOIN comercial.detalle_ventas d
        ON v.id_venta = d.id_venta
    WHERE v.estado = 'COMPLETADA'
    GROUP BY
        s.id_sucursal,
        s.nombre_sucursal)
SELECT
    nombre_sucursal,
    ROUND(ingresos, 2) AS ingresos,
    ROUND(
        ingresos * 100.0 / SUM(ingresos) OVER (),2
    ) AS porcentaje_participacion
FROM ingresos_sucursales
ORDER BY porcentaje_participacion DESC;

-- La empresa quiere detectar los meses en los que la facturacion
-- disminuyó respecto al mes anterior
WITH ingresos_mensuales AS (
    SELECT
        DATE_TRUNC('month', v.fecha_venta) AS mes,
        SUM(
            d.cantidad * d.precio_unitario - d.descuento
        ) AS ingresos
    FROM comercial.ventas v
    INNER JOIN comercial.detalle_ventas d
        ON v.id_venta = d.id_venta
    WHERE v.estado = 'COMPLETADA'
    GROUP BY DATE_TRUNC('month', v.fecha_venta)
),
comparacion AS (
    SELECT
        mes,
        ingresos,
        LAG(ingresos) OVER (
            ORDER BY mes
        ) AS ingresos_mes_anterior
    FROM ingresos_mensuales
)
SELECT
    TO_CHAR(mes, 'YYYY-MM') AS periodo,
    ROUND(ingresos, 2) AS ingresos_actuales,
    ROUND(ingresos_mes_anterior, 2) AS ingresos_anterior,
    ROUND(
        ingresos - ingresos_mes_anterior,2
    ) AS variacion,
    ROUND(
        (ingresos - ingresos_mes_anterior)
        * 100.0 / NULLIF(ingresos_mes_anterior, 0), 2
    ) AS variacion_porcentual
FROM comparacion
WHERE ingresos < ingresos_mes_anterior
ORDER BY mes;


-- =========================================
--  FASE 05: AUTOMATIZACION DE OPERACIONES
--  FUNCIONES,PROC ALMACENADOS Y TRIGGERS
-- =========================================

-- QUEREMOS CALCULAR AUTOMÁTICAMENTE EL IMPORTE TOTAL DE UNA VENTA
-- UTILIZANDO SU IDENTIFICADOR
CREATE OR REPLACE FUNCTION comercial.calcular_total_venta( p_id_venta INT)
RETURNS NUMERIC(12,2)
LANGUAGE plpgsql
AS $$
DECLARE
    v_total NUMERIC(12,2);
BEGIN
    SELECT
        COALESCE(
            SUM(cantidad * precio_unitario - descuento), 0 )
    INTO v_total
    FROM comercial.detalle_ventas
    WHERE id_venta = p_id_venta;
    RETURN v_total;
END;
$$;

-- LA EJECUTAMOS
SELECT comercial.calcular_total_venta(1);


--FUNCIONES CON MÚLTIPLES PARAMETROS
-- LA EMPRESA QUIERE CALCULAR AUTOMATICAMENTE DESCUENTOS SEGUN
-- EL PRECIO Y EL PORCENTAJE ESTABLECIDO
CREATE OR REPLACE FUNCTION comercial.calcular_descuento( p_precio NUMERIC, p_porcentaje NUMERIC)
RETURNS NUMERIC(12,2)
LANGUAGE plpgsql
AS $$
DECLARE
    v_descuento NUMERIC(12,2);
BEGIN
    v_descuento := p_precio * (p_porcentaje / 100);
    RETURN ROUND(v_descuento, 2);
END;
$$;

-- LA EJECUTAMOS
SELECT comercial.calcular_descuento(2500, 10);


-- FUNCIONES QUE DEVUELVEN TABLAS
-- LA EMPRESA QUIERE CONOCER TODAS LAS OPERACIONES DE UN 
-- CLIENTE UTILIZANDO SU IDENTIFICADOR
CREATE OR REPLACE FUNCTION comercial.ventas_por_cliente( p_id_cliente INT)
RETURNS TABLE (
    id_venta INT,
    fecha_venta TIMESTAMP,
    estado VARCHAR(20),
    total_venta NUMERIC(12,2))
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN QUERY
    SELECT
        v.id_venta,
        v.fecha_venta,
        v.estado,
        comercial.calcular_total_venta(v.id_venta)

    FROM comercial.ventas v
    WHERE v.id_cliente = p_id_cliente;
END;
$$;

-- LA EJECUTAMOS
SELECT * FROM comercial.ventas_por_cliente(1);


-- LA EMPRESA QUIERE MODIFICAR EL PRECIO DE UN PRODUCTO SIN ESCRIBIR
-- DIRECTAMENTE UN UPDATE CADA VEZ.

CREATE OR REPLACE PROCEDURE comercial.actualizar_precio_producto(
    p_id_producto INT, p_nuevo_precio NUMERIC)
LANGUAGE plpgsql
AS $$
BEGIN
    IF p_nuevo_precio < 0 THEN
        RAISE EXCEPTION 'El precio no puede ser negativo';
    END IF;
    UPDATE comercial.productos
    SET precio = p_nuevo_precio
    WHERE id_producto = p_id_producto;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'El producto no existe';
    END IF;
    RAISE NOTICE 'Precio actualizado correctamente';
END;
$$;

-- LA EJECUTAMOS CON CALL
CALL comercial.actualizar_precio_producto(1, 2700);

SELECT *
FROM comercial.productos
WHERE id_producto = 1;


-- TRIGGERS
-- Queremos registrar automáticamente los cambios de precios 
-- de nuestros productos.
CREATE TABLE auditoria.historial_precios (
    id_auditoria SERIAL PRIMARY KEY,
    id_producto INT NOT NULL,
    precio_anterior NUMERIC(10,2),
    precio_nuevo NUMERIC(10,2),
    fecha_modificacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    usuario_bd VARCHAR(100)
);

--Creamos la funcion del trigger
CREATE OR REPLACE FUNCTION auditoria.registrar_cambio_precio()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO auditoria.historial_precios (
        id_producto,
        precio_anterior,
        precio_nuevo,
        usuario_bd
    )
    VALUES (
        OLD.id_producto,
        OLD.precio,
        NEW.precio,
        CURRENT_USER
    );
    RETURN NEW;
END;
$$;

-- Creamos el trigger
CREATE TRIGGER trg_auditoria_precios
AFTER UPDATE OF precio
ON comercial.productos
FOR EACH ROW
WHEN (OLD.precio IS DISTINCT FROM NEW.precio)
EXECUTE FUNCTION auditoria.registrar_cambio_precio();

-- Probamos
UPDATE comercial.productos
SET precio = 2800
WHERE id_producto = 1;

-- Consultamos la auditoría
SELECT * FROM auditoria.historial_precios
ORDER BY fecha_modificacion DESC;

-- INTERPRETACIÓN: ACABAMOS DE CREAR UN REGISTRO AUTOMÁTICO
-- DE MODIFICACIONES!!


-- =========================================
--  FASE 06: OPTIMIZACIÓN Y ADMINISTRACIÓN DE POSTGRES
-- =========================================

-- VISTAS (CREATE VIEW)
-- QUEREMOS TENER UNA CONSULTA QUE REÚNA INFORMACIÓN DE VENTAS,
-- CLIENTES, VENDEDORES Y PRODUCTOS
CREATE OR REPLACE VIEW analisis.vista_ventas_detalladas AS
SELECT
    v.id_venta, v.fecha_venta,
    c.nombres || ' ' || c.apellidos AS cliente,
    ve.nombres || ' ' || ve.apellidos AS vendedor,
    s.nombre_sucursal,p.nombre_producto, d.cantidad,
    d.precio_unitario,d.descuento,ROUND(
   (d.cantidad * d.precio_unitario - d.descuento)::NUMERIC, 2) AS subtotal,
    v.estado FROM comercial.ventas v
INNER JOIN comercial.clientes c
    ON v.id_cliente = c.id_cliente
INNER JOIN comercial.vendedores ve
    ON v.id_vendedor = ve.id_vendedor
INNER JOIN comercial.sucursales s
    ON v.id_sucursal = s.id_sucursal
INNER JOIN comercial.detalle_ventas d
    ON v.id_venta = d.id_venta
INNER JOIN comercial.productos p
    ON d.id_producto = p.id_producto;

--CONSULTAMOS NUESTRA VISTA
SELECT * FROM analisis.vista_ventas_detalladas
LIMIT 20;


-- LA GERENCIA QUIERE CONOCER EL RENDIMIENTO 
-- COMERCIAL DE CADA SEDE
CREATE OR REPLACE VIEW analisis.vista_rendimiento_sucursales AS
SELECT
    s.id_sucursal, s.nombre_sucursal,
    COUNT(DISTINCT v.id_venta) AS total_ventas,
    COALESCE(SUM(d.cantidad), 0) AS unidades_vendidas,
    ROUND(
        COALESCE(
            SUM(d.cantidad * d.precio_unitario - d.descuento),0), 2 ) AS ingresos_totales
FROM comercial.sucursales s
LEFT JOIN comercial.ventas v
    ON s.id_sucursal = v.id_sucursal
    AND v.estado = 'COMPLETADA'
LEFT JOIN comercial.detalle_ventas d
    ON v.id_venta = d.id_venta
GROUP BY
    s.id_sucursal,
    s.nombre_sucursal;

-- CONSULTAMOS
SELECT * FROM analisis.vista_rendimiento_sucursales
ORDER BY ingresos_totales DESC;

-- FINALMENTE CONSTRUIREMOS UNA VISTA PARA IDENTIFICAR A NUESTROS
-- CLIENTES MAS IMPORTANTES
CREATE OR REPLACE VIEW analisis.vista_mejores_clientes AS
SELECT
    c.id_cliente,
    c.nombres || ' ' || c.apellidos AS cliente,
    c.ciudad,
    COUNT(DISTINCT v.id_venta) AS cantidad_compras,
    ROUND( SUM(d.cantidad * d.precio_unitario - d.descuento), 2
    ) AS total_gastado
FROM comercial.clientes c
INNER JOIN comercial.ventas v
    ON c.id_cliente = v.id_cliente
INNER JOIN comercial.detalle_ventas d
    ON v.id_venta = d.id_venta
WHERE v.estado = 'COMPLETADA'
GROUP BY
    c.id_cliente,
    c.nombres,
    c.apellidos,
    c.ciudad;

--CONSULTAMOS
SELECT * FROM analisis.vista_mejores_clientes
ORDER BY total_gastado DESC
LIMIT 10;


-- ÍNDICES ( CREATE INDEX)

-- ÍNDICE POR FECHA DE VENTA
CREATE INDEX idx_ventas_fecha
ON comercial.ventas(fecha_venta);

-- ÍNDICE POR CLIENTE
CREATE INDEX idx_ventas_cliente
ON comercial.ventas(id_cliente);

-- ÍNDICE POR VENDEDOR
CREATE INDEX idx_ventas_vendedor
ON comercial.ventas(id_vendedor);

-- ÍNDICE POR PRODUCTO
CREATE INDEX idx_detalle_producto
ON comercial.detalle_ventas(id_producto);

-- ÍNDICE POR CATEGORÍA
CREATE INDEX idx_productos_categoria
ON comercial.productos(id_categoria);

-- COMPROBAMOS LOS ÍNDICES
SELECT tablename,indexname,indexdef
FROM pg_indexes WHERE schemaname = 'comercial'
ORDER BY tablename;

--  COMPROBAMOS LAS VISTAS
SELECT table_schema, table_name
FROM information_schema.views
WHERE table_schema = 'analisis'
ORDER BY table_name;


-- =========================================
--  FASE FINAL: ANALISIS COMERCIAL FINAL 
-- CONSTRUIREMOS EL ANALISIS EMPRESARIAL QUE 
-- SERVIRÁ COMO BASE PARA NUESTRO DASHBOARD
-- =========================================

-- 1.INDICADORES PRINCIPALES (KPI)

-- INGRESOS TOTALES, VENTAS COMPLETADAS ,TICKET PROMEDIO,
-- UNIDADES VENDIDAS, CLIENTES ACTIVOS, PRECIO PROMEDIO

SELECT COUNT(DISTINCT v.id_venta) AS ventas_completadas,
    COUNT(DISTINCT v.id_cliente) AS clientes_activos,
    SUM(d.cantidad) AS unidades_vendidas,
    ROUND( SUM(d.cantidad * d.precio_unitario - d.descuento),2) 
	AS ingresos_totales,ROUND(
    SUM(d.cantidad * d.precio_unitario - d.descuento)
     / NULLIF(COUNT(DISTINCT v.id_venta), 0),2) 
	AS ticket_promedio
FROM comercial.ventas v
INNER JOIN comercial.detalle_ventas d
    ON v.id_venta = d.id_venta
WHERE v.estado = 'COMPLETADA';

-- 2.ANALISIS DE VENTAS POR AÑO
--¿CÓMO EVOLUCIONARON LOS INGRESOS DURANTE 2024, 2025, 2026?

SELECT  EXTRACT(YEAR FROM v.fecha_venta)::INT AS anio,
    COUNT(DISTINCT v.id_venta) AS cantidad_ventas,
    SUM(d.cantidad) AS unidades_vendidas,
    ROUND(SUM(d.cantidad * d.precio_unitario - d.descuento),2 )
	AS ingresos
FROM comercial.ventas v
INNER JOIN comercial.detalle_ventas d
    ON v.id_venta = d.id_venta
WHERE v.estado = 'COMPLETADA'
GROUP BY EXTRACT(YEAR FROM v.fecha_venta)
ORDER BY anio;

-- 3.ANÁLISIS DE VENTAS POR MES
SELECT  DATE_TRUNC('month', v.fecha_venta)::DATE AS periodo,
    COUNT(DISTINCT v.id_venta) AS ventas,
    ROUND( SUM(d.cantidad * d.precio_unitario - d.descuento),2) 
	AS ingresos
FROM comercial.ventas v
INNER JOIN comercial.detalle_ventas d
    ON v.id_venta = d.id_venta
WHERE v.estado = 'COMPLETADA'
GROUP BY DATE_TRUNC('month', v.fecha_venta)
ORDER BY periodo;

-- 4.ANÁLISIS DE PRODUCTOS
SELECT
    p.id_producto,
    p.nombre_producto,
    c.nombre_categoria,
    SUM(d.cantidad) AS unidades_vendidas,
    ROUND(SUM(d.cantidad * d.precio_unitario - d.descuento),2 ) 
	AS ingresos
FROM comercial.productos p
INNER JOIN comercial.categorias c
    ON p.id_categoria = c.id_categoria
INNER JOIN comercial.detalle_ventas d
    ON p.id_producto = d.id_producto
INNER JOIN comercial.ventas v
    ON d.id_venta = v.id_venta
WHERE v.estado = 'COMPLETADA'
GROUP BY p.id_producto,p.nombre_producto,c.nombre_categoria
ORDER BY ingresos DESC;

-- 5.ANÁLISIS POR CATEGORÍAS
-- ¿QUÉ CATEGORÍAS GENERAN MAYORES INGRESOS?
SELECT
    c.nombre_categoria,
    COUNT(DISTINCT p.id_producto) AS productos,
    SUM(d.cantidad) AS unidades_vendidas,
    ROUND( SUM(d.cantidad * d.precio_unitario - d.descuento),2 ) 
	AS ingresos
FROM comercial.categorias c
INNER JOIN comercial.productos p
    ON c.id_categoria = p.id_categoria
INNER JOIN comercial.detalle_ventas d
    ON p.id_producto = d.id_producto
INNER JOIN comercial.ventas v
    ON d.id_venta = v.id_venta
WHERE v.estado = 'COMPLETADA'
GROUP BY c.id_categoria, c.nombre_categoria
ORDER BY ingresos DESC;

-- 6.RENDIMIENTO DE SUCURSALES
-- ¿QUÉ SUCURSAL GENERA MÁS INGRESOS?
SELECT
    s.nombre_sucursal,
    COUNT(DISTINCT v.id_venta) AS ventas_completadas,
    SUM(d.cantidad) AS unidades_vendidas,
    ROUND(SUM(d.cantidad * d.precio_unitario - d.descuento), 2)
	AS ingresos
FROM comercial.sucursales s
INNER JOIN comercial.ventas v
    ON s.id_sucursal = v.id_sucursal
INNER JOIN comercial.detalle_ventas d
    ON v.id_venta = d.id_venta
WHERE v.estado = 'COMPLETADA'
GROUP BY s.id_sucursal, s.nombre_sucursal
ORDER BY ingresos DESC;

-- 7.RENDIMIENTO DE VENDEDORES
-- ¿QUIENES SON LOS VENDEDORES CON MEJORES RESULTADOS?
SELECT
    ve.id_vendedor,
    ve.nombres || ' ' || ve.apellidos AS vendedor,
    s.nombre_sucursal,
    COUNT(DISTINCT v.id_venta) AS ventas_completadas,
    ROUND( SUM(d.cantidad * d.precio_unitario - d.descuento), 2)
	AS ingresos
FROM comercial.vendedores ve
INNER JOIN comercial.sucursales s
    ON ve.id_sucursal = s.id_sucursal
INNER JOIN comercial.ventas v
    ON ve.id_vendedor = v.id_vendedor
INNER JOIN comercial.detalle_ventas d
    ON v.id_venta = d.id_venta
WHERE v.estado = 'COMPLETADA'
GROUP BY
    ve.id_vendedor,
    ve.nombres,
    ve.apellidos,
    s.nombre_sucursal
ORDER BY ingresos DESC;

-- 8.ANÁLISIS DE CLIENTES
SELECT  c.id_cliente, c.nombres || ' ' || c.apellidos AS cliente, c.ciudad,
    COUNT(DISTINCT v.id_venta) AS cantidad_compras,
    ROUND( SUM(d.cantidad * d.precio_unitario - d.descuento), 2
    ) AS total_gastado
FROM comercial.clientes c
INNER JOIN comercial.ventas v
    ON c.id_cliente = v.id_cliente
INNER JOIN comercial.detalle_ventas d
    ON v.id_venta = d.id_venta
WHERE v.estado = 'COMPLETADA'
GROUP BY
    c.id_cliente,
    c.nombres,
    c.apellidos,
    c.ciudad
ORDER BY total_gastado DESC;

-- 9.ANÁLISIS DE MÉTODOS DE PAGO
SELECT p.metodo_pago,
   COUNT(*) AS cantidad_pagos,
    ROUND(SUM(p.monto), 2) AS monto_total
FROM comercial.pagos p
INNER JOIN comercial.ventas v
    ON p.id_venta = v.id_venta
WHERE p.estado_pago = 'CONFIRMADO'
AND v.estado = 'COMPLETADA'
GROUP BY p.metodo_pago
ORDER BY monto_total DESC;

-- 10.ANÁLISIS DE ESTADOS DE VENTAS
-- ¿QUÉ % DE NUESTRAS OPERACIONES ESTÁN COMPLETADAS,
-- PENDIENTES O ANULADAS?
SELECT estado, COUNT(*) AS cantidad_ventas,
    ROUND( COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2 ) 
	AS porcentaje
FROM comercial.ventas
GROUP BY estado
ORDER BY cantidad_ventas DESC;


-- 11.PREPARACIÓN DE LAS CONSULTAS PARA POWER BI

CREATE OR REPLACE VIEW analisis.kpi_generales AS
SELECT
    COUNT(DISTINCT v.id_venta) AS ventas_completadas,
    COUNT(DISTINCT v.id_cliente) AS clientes_activos,
    SUM(d.cantidad) AS unidades_vendidas,
    ROUND(
        SUM(d.cantidad * d.precio_unitario - d.descuento), 2 )
		AS ingresos_totales,
    ROUND(
        SUM(d.cantidad * d.precio_unitario - d.descuento)
        / NULLIF(COUNT(DISTINCT v.id_venta), 0),2) 
		AS ticket_promedio
FROM comercial.ventas v
INNER JOIN comercial.detalle_ventas d
    ON v.id_venta = d.id_venta
WHERE v.estado = 'COMPLETADA';

--INDICADORES
SELECT * FROM analisis.kpi_generales;






