USE fincasImperator;

-- UPDATE
UPDATE pagos
SET pagado = 'Sí'
WHERE id_pago = 2;

-- DELETE
DELETE FROM propietarios
WHERE id_comunidad = 1;

-- ALTER TABLE
ALTER TABLE comunidad
ADD ciudad VARCHAR(50);
