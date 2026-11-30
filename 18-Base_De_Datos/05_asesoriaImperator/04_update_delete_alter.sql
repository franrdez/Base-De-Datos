USE asesoriaImperator;

-- UPDATE
UPDATE facturas
SET pagado = 'Sí'
WHERE id_factura = 2;

-- DELETE
DELETE FROM servicios
WHERE id_servicio = 3;

-- ALTER TABLE
ALTER TABLE clientes
ADD empresa VARCHAR(50);
