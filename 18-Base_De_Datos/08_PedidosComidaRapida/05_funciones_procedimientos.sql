USE PedidosComidaRapida;

-- Función 1: precio con IVA
DELIMITER //
CREATE FUNCTION precio_iva(precio DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN precio * 1.21;
END //
DELIMITER ;

-- Uso:
SELECT nombre, precio, precio_iva(precio) AS precio_con_iva
FROM productos;

-- Procedimiento 1: mostrar pedidos
DELIMITER //
CREATE PROCEDURE mostrar_pedidos()
BEGIN
    SELECT * FROM pedidos;
END //
DELIMITER ;

-- Uso:
CALL mostrar_pedidos();

-- Procedimiento 2: pedidos de un cliente
DELIMITER //
CREATE PROCEDURE pedidos_cliente(IN p_id_cliente INT)
BEGIN
    SELECT *
    FROM pedidos
    WHERE id_cliente = p_id_cliente;
END //
DELIMITER ;

-- Uso:
CALL pedidos_cliente(2);
