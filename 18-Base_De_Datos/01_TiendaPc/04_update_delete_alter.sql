USE TiendaPc;

-- UPDATE
UPDATE clientes
SET nombre = 'Juan Pérez Modificado'
WHERE id_cliente = 1;

-- DELETE
DELETE FROM ventas
WHERE id_ventas = 1;

-- ALTER TABLE
ALTER TABLE clientes
ADD telefono VARCHAR(15);
