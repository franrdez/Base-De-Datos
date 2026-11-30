USE TiendaOnline;

-- =====================================================
-- CONSULTAS RESUELTAS
-- =====================================================

-- Consulta sencilla: Mostrar el nombre y el precio de todos los productos.
SELECT nombre, precio
FROM productos;

-- Consulta con JOIN: Mostrar el id del pedido, el nombre del producto y la cantidad pedida.
SELECT detalle_pedido.id_pedido, productos.nombre, detalle_pedido.cantidad
FROM detalle_pedido
JOIN productos ON detalle_pedido.id_producto = productos.id_producto;

-- Consulta agrupada: Mostrar cuántos pedidos ha realizado cada cliente.
SELECT id_cliente, COUNT(*) AS total_pedidos
FROM pedidos
GROUP BY id_cliente;

-- Consulta con campo calculado: Mostrar el nombre del producto, su precio y el precio con descuento de 10 euros.
SELECT nombre, precio, precio - 10 AS precio_descuento
FROM productos;

-- =====================================================
-- ENUNCIADOS PARA EL ALUMNADO
-- =====================================================
-- 1. Mostrar los productos con precio mayor de 100 euros.
-- 2. Mostrar los clientes ordenados por nombre.
-- 3. Mostrar los pedidos realizados después del 6 de abril de 2026.
-- 4. Mostrar el nombre del cliente y la fecha del pedido.
-- 5. Mostrar el nombre del producto y la cantidad pedida.
-- 6. Mostrar cuántas veces aparece cada producto en detalle_pedido.
-- 7. Mostrar cuántos productos hay en total.
-- 8. Mostrar el precio medio de los productos.
-- 9. Mostrar el nombre del producto y su precio con IVA del 21%.
-- 10. Mostrar el nombre del producto y el precio para comprar 3 unidades.
