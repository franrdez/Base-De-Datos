USE Biblioteca;

-- UPDATE
UPDATE libros
SET anio_publicacion = 2000
WHERE id_libro = 1;

-- DELETE
DELETE FROM prestamos
WHERE id_prestamo = 2;

-- ALTER TABLE
ALTER TABLE autores
ADD edad INT;
