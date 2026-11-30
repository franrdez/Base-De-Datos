USE Cine;

-- =====================================================
-- CONSULTAS RESUELTAS
-- =====================================================

-- Consulta sencilla: Mostrar el título y el género de todas las películas.
SELECT titulo, genero
FROM peliculas;

-- Consulta con JOIN: Mostrar el nombre del cliente, el título de la película y la fecha de la entrada.
SELECT clientes.nombre, peliculas.titulo, entradas.fecha
FROM entradas
JOIN clientes ON entradas.id_cliente = clientes.id_cliente
JOIN peliculas ON entradas.id_pelicula = peliculas.id_pelicula;

-- Consulta agrupada: Mostrar cuántas entradas se han vendido por película.
SELECT id_pelicula, COUNT(*) AS total_entradas
FROM entradas
GROUP BY id_pelicula;

-- Consulta con campo calculado: Mostrar el título de la película y su duración en horas aproximadas.
SELECT titulo, duracion, duracion / 60 AS duracion_horas
FROM peliculas;

-- =====================================================
-- ENUNCIADOS PARA EL ALUMNADO
-- =====================================================
-- 1. Mostrar todas las películas del género Drama.
-- 2. Mostrar las películas cuya duración sea mayor de 120 minutos.
-- 3. Mostrar los nombres de los clientes ordenados alfabéticamente.
-- 4. Mostrar el nombre del cliente y el asiento de su entrada.
-- 5. Mostrar el título de la película y el asiento reservado.
-- 6. Mostrar cuántas entradas ha comprado cada cliente.
-- 7. Mostrar cuántas películas hay de cada género.
-- 8. Mostrar la duración media de las películas.
-- 9. Mostrar el título de la película y cuánto duraría si se añaden 10 minutos extra.
-- 10. Mostrar el título de la película y la mitad de su duración.
