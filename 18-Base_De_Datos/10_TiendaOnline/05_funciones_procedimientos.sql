USE TiendaOnline;

-- Función 1: precio para 3 unidades
DELIMITER //
CREATE FUNCTION precio_tres_unidades(precio DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN precio * 3;
END //
DELIMITER ;

-- Uso:
SELECT nombre, precio, precio_tres_unidades(precio) AS total_3_unidades
FROM productos;

-- Procedimiento 1: mostrar productos
DELIMITER //
CREATE PROCEDURE mostrar_productos_online()
BEGIN
    SELECT * FROM productos;
END //
DELIMITER ;

-- Uso:
CALL mostrar_productos_online();

-- Procedimiento 2: detalle de un pedido
DELIMITER //
CREATE PROCEDURE detalle_de_pedido(IN p_id_pedido INT)
BEGIN
    SELECT *
    FROM detalle_pedido
    WHERE id_pedido = p_id_pedido;
END //
DELIMITER ;

-- Uso:
CALL detalle_de_pedido(1);
