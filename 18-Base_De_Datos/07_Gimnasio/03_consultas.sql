USE Gimnasio;

-- =====================================================
-- CONSULTAS RESUELTAS
-- =====================================================

-- Consulta sencilla: Mostrar el nombre y la edad de todos los clientes.
SELECT nombre, edad
FROM clientes;

-- Consulta con JOIN: Mostrar el nombre del cliente, el nombre de la actividad y la fecha de inscripción.
SELECT clientes.nombre, actividades.nombre, inscripciones.fecha
FROM inscripciones
JOIN clientes ON inscripciones.id_cliente = clientes.id_cliente
JOIN actividades ON inscripciones.id_actividad = actividades.id_actividad;

-- Consulta agrupada: Mostrar cuántos clientes hay inscritos en cada actividad.
SELECT id_actividad, COUNT(*) AS total_inscritos
FROM inscripciones
GROUP BY id_actividad;

-- Consulta con campo calculado: Mostrar el nombre del cliente y su edad dentro de 5 años.
SELECT nombre, edad, edad + 5 AS edad_en_5_anios
FROM clientes;

-- =====================================================
-- ENUNCIADOS PARA EL ALUMNADO
-- =====================================================
-- 1. Mostrar los clientes mayores de 30 años.
-- 2. Mostrar las actividades cuyo horario contenga la palabra "Lunes".
-- 3. Mostrar los nombres de los clientes ordenados por edad.
-- 4. Mostrar el nombre del cliente y la actividad en la que está inscrito.
-- 5. Mostrar el nombre de la actividad y la fecha de inscripción.
-- 6. Mostrar cuántas inscripciones tiene cada cliente.
-- 7. Mostrar cuántas actividades hay registradas.
-- 8. Mostrar la edad media de los clientes.
-- 9. Mostrar el nombre del cliente y el doble de su edad.
-- 10. Mostrar el nombre del cliente y los años que le faltan para cumplir 40.
