USE Gimnasio;

-- Función 1: edad dentro de 5 años
DELIMITER //
CREATE FUNCTION edad_futura(edad INT)
RETURNS INT
DETERMINISTIC
BEGIN
    RETURN edad + 5;
END //
DELIMITER ;

-- Uso:
SELECT nombre, edad, edad_futura(edad) AS edad_en_5_anios
FROM clientes;

-- Procedimiento 1: mostrar actividades
DELIMITER //
CREATE PROCEDURE mostrar_actividades()
BEGIN
    SELECT * FROM actividades;
END //
DELIMITER ;

-- Uso:
CALL mostrar_actividades();

-- Procedimiento 2: inscripciones de un cliente
DELIMITER //
CREATE PROCEDURE inscripciones_cliente(IN p_id_cliente INT)
BEGIN
    SELECT *
    FROM inscripciones
    WHERE id_cliente = p_id_cliente;
END //
DELIMITER ;

-- Uso:
CALL inscripciones_cliente(1);
