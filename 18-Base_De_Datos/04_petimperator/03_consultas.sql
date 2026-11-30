USE petimperator;

-- =====================================================
-- CONSULTAS RESUELTAS
-- =====================================================

-- Consulta sencilla: Mostrar el nombre y el animal de todas las mascotas.
SELECT nombre, animal
FROM mascota;

-- Consulta con JOIN: Mostrar el nombre de la mascota y el nombre de su dueño.
SELECT mascota.nombre, dueno.nombre
FROM mascota
JOIN dueno ON mascota.id_dueno = dueno.id_dueno;

-- Consulta agrupada: Mostrar cuántas mascotas tiene cada dueño.
SELECT id_dueno, COUNT(*) AS total_mascotas
FROM mascota
GROUP BY id_dueno;

-- Consulta con campo calculado: Mostrar la descripción del trabajo, el precio y el precio con IVA del 21%.
SELECT descripcion_trabajo, precio, precio * 1.21 AS precio_con_iva
FROM pagos;

-- =====================================================
-- ENUNCIADOS PARA EL ALUMNADO
-- =====================================================
-- 1. Mostrar todas las mascotas que sean perros.
-- 2. Mostrar las mascotas cuya raza sea Persa.
-- 3. Mostrar los dueños ordenados por nombre.
-- 4. Mostrar el nombre de la mascota y el teléfono de su dueño.
-- 5. Mostrar el nombre del dueño y el trabajo realizado.
-- 6. Mostrar cuántos pagos hay marcados como "Sí".
-- 7. Mostrar el precio medio de los trabajos realizados.
-- 8. Mostrar cuántas mascotas hay de cada tipo de animal.
-- 9. Mostrar el precio y el precio con un descuento del 15%.
-- 10. Mostrar el precio y cuánto costaría si se repite el trabajo dos veces.
