USE fincasImperator;

-- Función 1: sumar recargo al recibo
DELIMITER //
CREATE FUNCTION recibo_con_recargo(recibo DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN recibo + 5;
END //
DELIMITER ;

-- Uso:
SELECT recibo, recibo_con_recargo(recibo) AS total_recargo
FROM pagos;

-- Procedimiento 1: mostrar comunidades
DELIMITER //
CREATE PROCEDURE mostrar_comunidades()
BEGIN
    SELECT * FROM comunidad;
END //
DELIMITER ;

-- Uso:
CALL mostrar_comunidades();

-- Procedimiento 2: buscar propietarios de una comunidad
DELIMITER //
CREATE PROCEDURE propietarios_comunidad(IN p_id_comunidad INT)
BEGIN
    SELECT *
    FROM propietarios
    WHERE id_comunidad = p_id_comunidad;
END //
DELIMITER ;

-- Uso:
CALL propietarios_comunidad(1);
