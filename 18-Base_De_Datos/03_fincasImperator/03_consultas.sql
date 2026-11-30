USE fincasImperator;

-- =====================================================
-- CONSULTAS RESUELTAS
-- =====================================================

-- Consulta sencilla: Mostrar el nombre de todos los propietarios.
SELECT nombre
FROM propietarios;

-- Consulta con JOIN: Mostrar el nombre del propietario, su piso y la dirección de su comunidad.
SELECT propietarios.nombre, propietarios.piso, comunidad.direccion
FROM propietarios
JOIN comunidad ON propietarios.id_comunidad = comunidad.id_comunidad;

-- Consulta agrupada: Mostrar cuántos propietarios hay en cada comunidad.
SELECT id_comunidad, COUNT(*) AS total_propietarios
FROM propietarios
GROUP BY id_comunidad;

-- Consulta con campo calculado: Mostrar el recibo, y el recibo con un recargo de 5 euros.
SELECT recibo, recibo + 5 AS recibo_con_recargo
FROM pagos;

-- =====================================================
-- ENUNCIADOS PARA EL ALUMNADO
-- =====================================================
-- 1. Mostrar todas las comunidades con su dirección y presidente.
-- 2. Mostrar los propietarios del piso 1A o 2B.
-- 3. Mostrar los pagos que están marcados como "No".
-- 4. Mostrar el nombre del propietario y el importe de su recibo.
-- 5. Mostrar el nombre del propietario, su piso y si ha pagado o no.
-- 6. Mostrar cuántos propietarios hay por comunidad.
-- 7. Mostrar la suma total de los recibos.
-- 8. Mostrar el recibo medio pagado por los propietarios.
-- 9. Mostrar el recibo y el importe con un descuento de 10 euros.
-- 10. Mostrar el recibo y el importe anual suponiendo que se paga 12 veces al año.
