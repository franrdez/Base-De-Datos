USE Biblioteca;

-- Función 1: antigüedad de un libro
DELIMITER //
CREATE FUNCTION antiguedad_libro(anio INT)
RETURNS INT
DETERMINISTIC
BEGIN
    RETURN 2026 - anio;
END //
DELIMITER ;

-- Uso:
SELECT titulo, anio_publicacion, antiguedad_libro(anio_publicacion) AS antiguedad
FROM libros;

-- Procedimiento 1: mostrar autores
DELIMITER //
CREATE PROCEDURE mostrar_autores()
BEGIN
    SELECT * FROM autores;
END //
DELIMITER ;

-- Uso:
CALL mostrar_autores();

-- Procedimiento 2: mostrar préstamos de un libro
DELIMITER //
CREATE PROCEDURE buscar_prestamo_libro(IN p_id_libro INT)
BEGIN
    SELECT *
    FROM prestamos
    WHERE id_libro = p_id_libro;
END //
DELIMITER ;

-- Uso:
CALL buscar_prestamo_libro(1);
