USE Cine;

-- UPDATE
UPDATE peliculas
SET genero = 'Acción'
WHERE id_pelicula = 1;

-- DELETE
DELETE FROM entradas
WHERE id_entrada = 3;

-- ALTER TABLE
ALTER TABLE clientes
ADD telefono VARCHAR(15);
