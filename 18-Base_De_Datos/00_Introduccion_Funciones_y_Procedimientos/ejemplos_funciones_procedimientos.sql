-- =====================================================
-- EJERCICIOS CON FUNCIONES Y PROCEDIMIENTOS
-- =====================================================

-- -----------------------------------------------------
-- 1.7.5. Funciones de texto
-- -----------------------------------------------------

-- Convertir a mayúsculas
SELECT UPPER(nombre)
FROM clientes;

-- Convertir a minúsculas
SELECT LOWER(nombre)
FROM clientes;

-- Longitud de una cadena
SELECT nombre, LENGTH(nombre)
FROM clientes;

-- Concatenar textos
SELECT CONCAT(nombre, ' - ', clientes.telefono)
FROM clientes;


-- -----------------------------------------------------
-- 1.7.6. Funciones numéricas
-- -----------------------------------------------------

SELECT ROUND(149.987, 2);
-- Resultado: 149.99

SELECT ABS(-25);
-- Resultado: 25

-- Formatear
SELECT FORMAT(10.345, 2);


-- -----------------------------------------------------
-- 1.7.7. Funciones de fecha
-- -----------------------------------------------------

SELECT CURRENT_DATE;

SELECT YEAR(pedidos.fecha)
FROM pedidos;

SELECT MONTH(fecha)
FROM pedidos;

SELECT DAY(fecha)
FROM pedidos;

-- Dependiendo del SGBD, algunas funciones cambian ligeramente


-- =====================================================
-- APRENDIENDO A PROGRAMAR (SESIONES)
-- =====================================================

-- -----------------------------------------------------
-- SESIÓN 1: ¿Qué es una función?
-- "Una función recibe un dato y devuelve un resultado"
-- -----------------------------------------------------
DELIMITER //
CREATE FUNCTION doble(numero INT)
RETURNS INT
DETERMINISTIC
BEGIN
    RETURN numero * 2;
END //
DELIMITER ;

-- Uso:
SELECT doble(5);

-- Ejercicio alumno:
-- Crear una función que reciba un número y devuelva el triple.


-- -----------------------------------------------------
-- SESIÓN 2: Función con tablas
-- -----------------------------------------------------
DELIMITER //
CREATE FUNCTION precio_con_iva(precio DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN precio * 1.21;
END //
DELIMITER ;

-- Uso:
SELECT nombre, precio, precio_con_iva(precio)
FROM productos;

-- Ejercicio alumno:
-- Crear función que reciba precio y devuelva precio con descuento del 10%.


-- -----------------------------------------------------
-- SESIÓN 3: ¿Qué es un procedimiento?
-- "Un procedimiento hace cosas, pero no devuelve un valor directamente"
-- -----------------------------------------------------
DELIMITER //
CREATE PROCEDURE mostrar_clientes()
BEGIN
    SELECT * FROM clientes;
END //
DELIMITER ;

-- Uso:
CALL mostrar_clientes();

-- Ejercicio alumno:
-- Crear procedimiento que muestre todos los productos.


-- -----------------------------------------------------
-- SESIÓN 4: Procedimientos con parámetros
-- -----------------------------------------------------
DELIMITER //
CREATE PROCEDURE buscar_cliente(id INT)
BEGIN
    SELECT * FROM clientes
    WHERE id_cliente = id;
END //
DELIMITER ;

-- Uso:
CALL buscar_cliente(1);
