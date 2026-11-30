USE GestionHotelera;

-- UPDATE
UPDATE habitaciones
SET precio_noche = 90
WHERE id_habitacion = 2;

-- DELETE
DELETE FROM reservas
WHERE id_reserva = 1;

-- ALTER TABLE
ALTER TABLE clientes
ADD dni VARCHAR(20);
