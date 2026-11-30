USE Gimnasio;

-- UPDATE
UPDATE clientes
SET edad = 30
WHERE id_cliente = 1;

-- DELETE
DELETE FROM inscripciones
WHERE id_inscripcion = 2;

-- ALTER TABLE
ALTER TABLE actividades
ADD monitor VARCHAR(50);
