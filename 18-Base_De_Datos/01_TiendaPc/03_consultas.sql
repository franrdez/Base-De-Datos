USE TiendaPc;

-- =====================================================
-- CONSULTAS RESUELTAS
-- =====================================================

-- Consulta sencilla: Mostrar el nombre de todos los clientes.
SELECT nombre
FROM clientes;

-- Consulta con JOIN: Mostrar el nombre del cliente, el nombre del producto y la fecha de cada venta.
SELECT clientes.nombre, productos.nombre, ventas.fecha
FROM ventas
JOIN clientes ON ventas.id_cliente = clientes.id_cliente
JOIN productos ON ventas.id_producto = productos.id_producto;

-- Consulta agrupada: Mostrar cuántas ventas ha realizado cada cliente.
SELECT id_cliente, COUNT(*) AS total_ventas
FROM ventas
GROUP BY id_cliente;

-- Consulta con campo calculado: Mostrar el nombre del producto, su precio y el precio con IVA del 21%.
SELECT nombre, precio, precio * 1.21 AS precio_con_iva
FROM productos;

-- =====================================================
-- ENUNCIADOS PARA EL ALUMNADO
-- =====================================================
-- 1. Mostrar todos los productos con un precio mayor de 50 euros.
-- 2. Mostrar los nombres de los clientes ordenados alfabéticamente.
-- 3. Mostrar las ventas realizadas después del 2 de abril de 2026.
-- 4. Mostrar el nombre del cliente y la fecha de sus ventas.
-- 5. Mostrar el nombre del producto vendido en cada venta.
-- 6. Mostrar cuántas veces se ha vendido cada producto.
-- 7. Mostrar el precio medio de los productos.
-- 8. Mostrar el producto más caro.
-- 9. Mostrar el nombre del producto y el precio con un descuento del 10%.
-- 10. Mostrar el nombre del producto y cuánto costaría si se le suman 5 euros.
