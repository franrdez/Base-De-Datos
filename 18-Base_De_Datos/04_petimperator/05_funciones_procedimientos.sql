USE petimperator;

-- Función 1: precio duplicado
DELIMITER //
CREATE FUNCTION doble_precio(precio DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN precio * 2;
END //
DELIMITER ;

-- Uso:
SELECT descripcion_trabajo, precio, doble_precio(precio) AS precio_doble
FROM pagos;

-- Procedimiento 1: mostrar mascotas
DELIMITER //
CREATE PROCEDURE mostrar_mascotas()
BEGIN
    SELECT * FROM mascota;
END //
DELIMITER ;

-- Uso:
CALL mostrar_mascotas();

-- Procedimiento 2: buscar mascotas de un dueño
DELIMITER //
CREATE PROCEDURE mascotas_dueno(IN p_id_dueno INT)
BEGIN
    SELECT *
    FROM mascota
    WHERE id_dueno = p_id_dueno;
END //
DELIMITER ;

-- Uso:
CALL mascotas_dueno(2);
