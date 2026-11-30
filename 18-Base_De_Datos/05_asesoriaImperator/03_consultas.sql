USE asesoriaImperator;

-- =====================================================
-- CONSULTAS RESUELTAS
-- =====================================================

-- Consulta sencilla: Mostrar el nombre y el email de todos los clientes.
SELECT nombre, email
FROM clientes;

-- Consulta con JOIN: Mostrar el nombre del cliente y la descripción del servicio contratado.
SELECT clientes.nombre, servicios.descripcion
FROM facturas
JOIN clientes ON facturas.id_cliente = clientes.id_cliente
JOIN servicios ON facturas.id_servicio = servicios.id_servicio;

-- Consulta agrupada: Mostrar cuántas facturas tiene cada cliente.
SELECT id_cliente, COUNT(*) AS total_facturas
FROM facturas
GROUP BY id_cliente;

-- Consulta con campo calculado: Mostrar la descripción del servicio, su precio y el precio con IVA del 21%.
SELECT descripcion, precio, precio * 1.21 AS precio_con_iva
FROM servicios;

-- =====================================================
-- ENUNCIADOS PARA EL ALUMNADO
-- =====================================================
-- 1. Mostrar todos los clientes ordenados por nombre.
-- 2. Mostrar los servicios con precio superior a 100 euros.
-- 3. Mostrar las facturas no pagadas.
-- 4. Mostrar el nombre del cliente y si su factura está pagada.
-- 5. Mostrar el nombre del cliente, el servicio y su precio.
-- 6. Mostrar cuántos servicios distintos aparecen en las facturas.
-- 7. Mostrar cuántas facturas hay pagadas y cuántas no.
-- 8. Mostrar el precio medio de los servicios.
-- 9. Mostrar la descripción del servicio y su precio con un descuento del 20%.
-- 10. Mostrar la descripción del servicio y el precio anual si se contratara 12 veces.
