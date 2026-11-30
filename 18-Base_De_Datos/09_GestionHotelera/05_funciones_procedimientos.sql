USE GestionHotelera;

-- Función 1: precio para 3 noches
DELIMITER //
CREATE FUNCTION tres_noches(precio DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN precio * 3;
END //
DELIMITER ;

-- Uso:
SELECT numero, precio_noche, tres_noches(precio_noche) AS total_3_noches
FROM habitaciones;

-- Procedimiento 1: mostrar habitaciones
DELIMITER //
CREATE PROCEDURE mostrar_habitaciones()
BEGIN
    SELECT * FROM habitaciones;
END //
DELIMITER ;

-- Uso:
CALL mostrar_habitaciones();

-- Procedimiento 2: reservas de un cliente
DELIMITER //
CREATE PROCEDURE reservas_cliente(IN p_id_cliente INT)
BEGIN
    SELECT *
    FROM reservas
    WHERE id_cliente = p_id_cliente;
END //
DELIMITER ;

-- Uso:
CALL reservas_cliente(1);
