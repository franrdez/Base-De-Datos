USE PedidosComidaRapida;

-- =====================================================
-- CONSULTAS RESUELTAS
-- =====================================================

-- Consulta sencilla: Mostrar el nombre y el precio de todos los productos.
SELECT nombre, precio
FROM productos;

-- Consulta con JOIN: Mostrar el nombre del cliente, la fecha del pedido y el total.
SELECT clientes.nombre, pedidos.fecha, pedidos.total
FROM pedidos
JOIN clientes ON pedidos.id_cliente = clientes.id_cliente;

-- Consulta agrupada: Mostrar cuántos pedidos ha realizado cada cliente.
SELECT id_cliente, COUNT(*) AS total_pedidos
FROM pedidos
GROUP BY id_cliente;

-- Consulta con campo calculado: Mostrar el nombre del producto, su precio y el precio con IVA del 21%.
SELECT nombre, precio, precio * 1.21 AS precio_con_iva
FROM productos;

-- =====================================================
-- ENUNCIADOS PARA EL ALUMNADO
-- =====================================================
-- 1. Mostrar los productos con precio inferior a 6 euros.
-- 2. Mostrar los nombres de los clientes ordenados por nombre.
-- 3. Mostrar los pedidos realizados después del día 10 de abril de 2026.
-- 4. Mostrar el nombre del cliente y el total de su pedido.
-- 5. Mostrar el nombre del cliente y su teléfono junto a la fecha del pedido.
-- 6. Mostrar cuántos pedidos hay registrados.
-- 7. Mostrar el total gastado por cada cliente.
-- 8. Mostrar el precio medio de los productos.
-- 9. Mostrar el nombre del producto y el precio con un descuento del 15%.
-- 10. Mostrar el nombre del producto y el precio multiplicado por 2.
