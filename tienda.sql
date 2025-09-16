-- TABLAS Y RELACIONES EN SQLITE - COMPATIBLE CON DBEAVER

-- 1. Crear tabla 'clientes'
CREATE TABLE clientes (
    id_cliente INTEGER PRIMARY KEY,
    nombre TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    ciudad TEXT
);

-- 2. Crear tabla 'productos'
CREATE TABLE productos (
    id_producto INTEGER PRIMARY KEY,
    nombre TEXT NOT NULL,
    precio REAL NOT NULL,
    categoria TEXT
);

-- 3. Crear tabla 'pedidos' (con FKs)
CREATE TABLE pedidos (
    id_pedido INTEGER PRIMARY KEY,
    id_cliente INTEGER NOT NULL,
    id_producto INTEGER NOT NULL,
    cantidad INTEGER NOT NULL DEFAULT 1,
    fecha_pedido DATE,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);

-- Insertar datos en 'clientes' (3 registros)
INSERT INTO clientes (nombre, email, ciudad) VALUES
('Ana García', 'ana.garcia@email.com', 'Madrid'),
('Carlos Ruiz', 'carlos.ruiz@email.com', 'Barcelona'),
('Lucía Morales', 'lucia.morales@email.com', 'Valencia');

-- Insertar datos en 'productos' (3 registros)
INSERT INTO productos (nombre, precio, categoria) VALUES
('Laptop Dell XPS', 1200.00, 'Electrónica'),
('Mouse inalámbrico', 25.50, 'Accesorios'),
('Teclado mecánico', 89.99, 'Accesorios');

-- Insertar datos en 'pedidos' (5 registros)
INSERT INTO pedidos (id_cliente, id_producto, cantidad, fecha_pedido) VALUES
(1, 1, 1, '2025-04-01'),
(1, 2, 2, '2025-04-02'),
(2, 1, 1, '2025-04-03'),
(2, 3, 1, '2025-04-04'),
(3, 2, 1, '2025-04-05');


SELECT 
    p.id_pedido AS "ID Pedido",
    c.nombre AS "Cliente",
    c.email AS "Email Cliente",
    c.ciudad AS "Ciudad",
    pr.nombre AS "Producto Comprado",
    pr.precio AS "Precio Unitario",
    p.cantidad AS "Cantidad",
    (pr.precio * p.cantidad) AS "Total Pagado",
    p.fecha_pedido AS "Fecha de Compra"
FROM pedidos p
JOIN clientes c ON p.id_cliente = c.id_cliente
JOIN productos pr ON p.id_producto = pr.id_producto
ORDER BY p.fecha_pedido;