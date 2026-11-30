USE asesoriaImperator;

-- Función 1: aplicar descuento
DELIMITER //
CREATE FUNCTION descuento_servicio(precio DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN precio - (precio * 0.20);
END //
DELIMITER ;

-- Uso:
SELECT descripcion, precio, descuento_servicio(precio) AS precio_descuento
FROM servicios;

-- Procedimiento 1: mostrar clientes
DELIMITER //
CREATE PROCEDURE mostrar_clientes_asesoria()
BEGIN
    SELECT * FROM clientes;
END //
DELIMITER ;

-- Uso:
CALL mostrar_clientes_asesoria();

-- Procedimiento 2: buscar facturas de un cliente
DELIMITER //
CREATE PROCEDURE facturas_cliente(IN p_id_cliente INT)
BEGIN
    SELECT *
    FROM facturas
    WHERE id_cliente = p_id_cliente;
END //
DELIMITER ;

-- Uso:
CALL facturas_cliente(1);
