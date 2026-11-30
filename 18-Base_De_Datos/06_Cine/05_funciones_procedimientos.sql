USE Cine;

-- Función 1: duración en horas aproximadas
DELIMITER //
CREATE FUNCTION duracion_horas(minutos INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN minutos / 60;
END //
DELIMITER ;

-- Uso:
SELECT titulo, duracion, duracion_horas(duracion) AS horas
FROM peliculas;

-- Procedimiento 1: mostrar películas
DELIMITER //
CREATE PROCEDURE mostrar_peliculas()
BEGIN
    SELECT * FROM peliculas;
END //
DELIMITER ;

-- Uso:
CALL mostrar_peliculas();

-- Procedimiento 2: entradas de un cliente
DELIMITER //
CREATE PROCEDURE entradas_cliente(IN p_id_cliente INT)
BEGIN
    SELECT *
    FROM entradas
    WHERE id_cliente = p_id_cliente;
END //
DELIMITER ;

-- Uso:
CALL entradas_cliente(1);
