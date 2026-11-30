USE TiendaPc;

-- Función 1: calcular IVA de un precio
DELIMITER //
CREATE FUNCTION iva_producto(precio DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN precio * 1.21;
END //
DELIMITER ;

-- Uso:
SELECT nombre, precio, iva_producto(precio) AS precio_con_iva
FROM productos;

-- Procedimiento 1: mostrar todos los clientes
DELIMITER //
CREATE PROCEDURE mostrar_clientes()
BEGIN
    SELECT * FROM clientes;
END //
DELIMITER ;

-- Uso:
CALL mostrar_clientes();

-- Procedimiento 2: buscar un producto por id
DELIMITER //
CREATE PROCEDURE buscar_producto(IN p_id INT)
BEGIN
    SELECT *
    FROM productos
    WHERE id_producto = p_id;
END //
DELIMITER ;

-- Uso:
CALL buscar_producto(1);
