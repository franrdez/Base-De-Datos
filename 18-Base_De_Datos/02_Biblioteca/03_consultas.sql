USE Biblioteca;

-- =====================================================
-- CONSULTAS RESUELTAS
-- =====================================================

-- Consulta sencilla: Mostrar el título y el año de publicación de todos los libros.
SELECT titulo, anio_publicacion
FROM libros;

-- Consulta con JOIN: Mostrar el título del libro y el nombre de su autor.
SELECT libros.titulo, autores.nombre
FROM libros
JOIN autores ON libros.id_autor = autores.id_autor;

-- Consulta agrupada: Mostrar cuántos libros tiene cada autor.
SELECT id_autor, COUNT(*) AS total_libros
FROM libros
GROUP BY id_autor;

-- Consulta con campo calculado: Mostrar el título del libro y los años transcurridos desde su publicación hasta 2026.
SELECT titulo, anio_publicacion, 2026 - anio_publicacion AS antiguedad
FROM libros;

-- =====================================================
-- ENUNCIADOS PARA EL ALUMNADO
-- =====================================================
-- 1. Mostrar todos los autores de España.
-- 2. Mostrar los libros publicados antes del año 1900.
-- 3. Mostrar los nombres de los lectores de la tabla préstamos.
-- 4. Mostrar el título del libro y el nombre del lector que lo tiene prestado.
-- 5. Mostrar el título del libro, el autor y el país del autor.
-- 6. Mostrar cuántos préstamos hay registrados.
-- 7. Mostrar cuántos libros tiene cada autor.
-- 8. Mostrar el año medio de publicación de los libros.
-- 9. Mostrar el título del libro y cuántos años tenía en 2020.
-- 10. Mostrar el título del libro y un campo calculado llamado "siglo" aproximado dividiendo el año entre 100.
