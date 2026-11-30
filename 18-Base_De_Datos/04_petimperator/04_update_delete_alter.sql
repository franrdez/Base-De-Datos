USE petimperator;

-- UPDATE
UPDATE mascota
SET animal = 'Perro'
WHERE id_mascota = 2;

-- DELETE
DELETE FROM pagos
WHERE id_pago = 4;

-- ALTER TABLE
ALTER TABLE dueno
ADD direccion VARCHAR(100);
