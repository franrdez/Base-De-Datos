-- ============================================================================
-- BASE DE DATOS: TIENDA PRIMOR (PERFUMERÍA, COSMÉTICA Y PARAFARMACIA)
-- Motor objetivo: MySQL 8.0+ / MariaDB 10.4+
-- Contenido:
--   1. Creación de la base de datos y las 9 tablas con PK, FK y restricciones
--   2. Funciones almacenadas (UDF)
--   3. Triggers (disparadores) de negocio e integridad
--   4. Inserción de datos de ejemplo
--   5. Consultas y batería de pruebas para funciones y triggers
-- ============================================================================

DROP DATABASE IF EXISTS primor_db;
CREATE DATABASE primor_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE primor_db;

-- ============================================================================
-- 1. CREACIÓN DE TABLAS Y RELACIONES
-- ============================================================================

-- 1.1. Tabla Marca
CREATE TABLE Marca (
    id_marca INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    pais_origen VARCHAR(60) NULL,
    descripcion VARCHAR(255) NULL,
    activo BOOLEAN NOT NULL DEFAULT TRUE
) ENGINE=InnoDB;

-- 1.2. Tabla Categoria (permite jerarquía mediante id_categoria_padre)
CREATE TABLE Categoria (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    descripcion VARCHAR(255) NULL,
    id_categoria_padre INT NULL,
    CONSTRAINT fk_categoria_padre
        FOREIGN KEY (id_categoria_padre) REFERENCES Categoria(id_categoria)
        ON UPDATE CASCADE
        ON DELETE SET NULL
) ENGINE=InnoDB;

-- 1.3. Tabla Tiendas
CREATE TABLE Tiendas (
    id_tienda INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(120) NOT NULL,
    direccion VARCHAR(200) NOT NULL,
    ciudad VARCHAR(80) NOT NULL,
    codigo_postal VARCHAR(10) NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    email VARCHAR(100) NULL UNIQUE
) ENGINE=InnoDB;

-- 1.4. Tabla Productos (N:1 con Marca, N:1 con Categoria)
CREATE TABLE Productos (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    codigo_barras VARCHAR(20) NOT NULL UNIQUE,
    nombre VARCHAR(150) NOT NULL,
    descripcion TEXT NULL,
    precio DECIMAL(10, 2) NOT NULL,
    id_marca INT NOT NULL,
    id_categoria INT NOT NULL,
    activo BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT chk_producto_precio CHECK (precio >= 0),
    CONSTRAINT fk_producto_marca
        FOREIGN KEY (id_marca) REFERENCES Marca(id_marca)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_producto_categoria
        FOREIGN KEY (id_categoria) REFERENCES Categoria(id_categoria)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 1.5. Tabla Inventario (resuelve la relación N:M entre Tiendas y Productos)
CREATE TABLE Inventario (
    id_inventario INT AUTO_INCREMENT PRIMARY KEY,
    id_tienda INT NOT NULL,
    id_producto INT NOT NULL,
    stock_actual INT NOT NULL DEFAULT 0,
    stock_minimo INT NOT NULL DEFAULT 5,
    ultima_actualizacion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT uq_inventario_tienda_producto UNIQUE (id_tienda, id_producto),
    CONSTRAINT chk_inventario_stock_actual CHECK (stock_actual >= 0),
    CONSTRAINT chk_inventario_stock_minimo CHECK (stock_minimo >= 0),
    CONSTRAINT fk_inventario_tienda
        FOREIGN KEY (id_tienda) REFERENCES Tiendas(id_tienda)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_inventario_producto
        FOREIGN KEY (id_producto) REFERENCES Productos(id_producto)
        ON UPDATE CASCADE
        ON DELETE CASCADE
) ENGINE=InnoDB;

-- 1.6. Tabla Clientes
CREATE TABLE Clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    dni VARCHAR(15) NOT NULL UNIQUE,
    nombre VARCHAR(80) NOT NULL,
    apellidos VARCHAR(120) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    telefono VARCHAR(20) NULL,
    fecha_registro DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    puntos_fidelidad INT NOT NULL DEFAULT 0,
    CONSTRAINT chk_cliente_puntos CHECK (puntos_fidelidad >= 0)
) ENGINE=InnoDB;

-- 1.7. Tabla Empleados (N:1 con Tiendas)
CREATE TABLE Empleados (
    id_empleado INT AUTO_INCREMENT PRIMARY KEY,
    dni VARCHAR(15) NOT NULL UNIQUE,
    nombre VARCHAR(80) NOT NULL,
    apellidos VARCHAR(120) NOT NULL,
    puesto VARCHAR(60) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    telefono VARCHAR(20) NULL,
    salario DECIMAL(10, 2) NOT NULL,
    fecha_contratacion DATE NOT NULL,
    id_tienda INT NOT NULL,
    CONSTRAINT chk_empleado_salario CHECK (salario > 0),
    CONSTRAINT fk_empleado_tienda
        FOREIGN KEY (id_tienda) REFERENCES Tiendas(id_tienda)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 1.8. Tabla Ventas (N:1 con Tiendas, Clientes y Empleados)
CREATE TABLE Ventas (
    id_venta INT AUTO_INCREMENT PRIMARY KEY,
    fecha_venta DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_tienda INT NOT NULL,
    id_cliente INT NULL,
    id_empleado INT NOT NULL,
    metodo_pago ENUM('Efectivo', 'Tarjeta', 'Bizum', 'Tarjeta Regalo') NOT NULL DEFAULT 'Tarjeta',
    total DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    estado ENUM('Completada', 'Anulada', 'Pendiente') NOT NULL DEFAULT 'Completada',
    CONSTRAINT chk_venta_total CHECK (total >= 0),
    CONSTRAINT fk_venta_tienda
        FOREIGN KEY (id_tienda) REFERENCES Tiendas(id_tienda)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_venta_cliente
        FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT fk_venta_empleado
        FOREIGN KEY (id_empleado) REFERENCES Empleados(id_empleado)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 1.9. Tabla Detalle_ventas (N:1 con Ventas y Productos)
CREATE TABLE Detalle_ventas (
    id_detalle INT AUTO_INCREMENT PRIMARY KEY,
    id_venta INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    descuento DECIMAL(5, 2) NOT NULL DEFAULT 0.00,
    subtotal DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    CONSTRAINT chk_detalle_cantidad CHECK (cantidad > 0),
    CONSTRAINT chk_detalle_precio CHECK (precio_unitario >= 0),
    CONSTRAINT chk_detalle_descuento CHECK (descuento >= 0 AND descuento <= 100),
    CONSTRAINT chk_detalle_subtotal CHECK (subtotal >= 0),
    CONSTRAINT fk_detalle_venta
        FOREIGN KEY (id_venta) REFERENCES Ventas(id_venta)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_detalle_producto
        FOREIGN KEY (id_producto) REFERENCES Productos(id_producto)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;


-- ============================================================================
-- 2. FUNCIONES ALMACENADAS
-- ============================================================================

DELIMITER //

-- Función 1: Calcular precio con IVA (21% en España)
CREATE FUNCTION fn_precio_con_iva(p_precio DECIMAL(10, 2))
RETURNS DECIMAL(10, 2)
DETERMINISTIC
BEGIN
    RETURN ROUND(p_precio * 1.21, 2);
END //

-- Función 2: Calcular precio aplicando un descuento porcentual
CREATE FUNCTION fn_precio_con_descuento(
    p_precio DECIMAL(10, 2),
    p_descuento DECIMAL(5, 2)
)
RETURNS DECIMAL(10, 2)
DETERMINISTIC
BEGIN
    IF p_descuento < 0 THEN
        SET p_descuento = 0;
    ELSEIF p_descuento > 100 THEN
        SET p_descuento = 100;
    END IF;
    RETURN ROUND(p_precio * (1 - p_descuento / 100), 2);
END //

-- Función 3: Consultar el stock actual de un producto en una tienda concreta
CREATE FUNCTION fn_stock_producto_tienda(
    p_id_producto INT,
    p_id_tienda INT
)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE v_stock INT DEFAULT 0;

    SELECT COALESCE(stock_actual, 0)
    INTO v_stock
    FROM Inventario
    WHERE id_producto = p_id_producto
      AND id_tienda = p_id_tienda
    LIMIT 1;

    RETURN COALESCE(v_stock, 0);
END //

-- Función 4: Calcular el gasto total histórico de un cliente en ventas completadas
CREATE FUNCTION fn_total_gastado_cliente(p_id_cliente INT)
RETURNS DECIMAL(10, 2)
READS SQL DATA
BEGIN
    DECLARE v_total DECIMAL(10, 2) DEFAULT 0.00;

    SELECT COALESCE(SUM(total), 0.00)
    INTO v_total
    FROM Ventas
    WHERE id_cliente = p_id_cliente
      AND estado = 'Completada';

    RETURN v_total;
END //

-- Función 5: Clasificar el nivel de inventario según el stock mínimo
CREATE FUNCTION fn_estado_stock(
    p_stock_actual INT,
    p_stock_minimo INT
)
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
    IF p_stock_actual <= 0 THEN
        RETURN 'SIN STOCK';
    ELSEIF p_stock_actual <= p_stock_minimo THEN
        RETURN 'STOCK BAJO';
    ELSE
        RETURN 'OK';
    END IF;
END //

DELIMITER ;


-- ============================================================================
-- 3. TRIGGERS (DISPARADORES)
-- ============================================================================

DELIMITER //

-- Trigger 1 (BEFORE INSERT en Detalle_ventas):
--   - Verifica que la venta no esté anulada.
--   - Si no se indica precio_unitario (> 0), lo obtiene de la tabla Productos.
--   - Calcula automáticamente el subtotal aplicando el descuento.
--   - Comprueba que exista stock suficiente en el Inventario de la tienda.
CREATE TRIGGER trg_before_insert_detalle_venta
BEFORE INSERT ON Detalle_ventas
FOR EACH ROW
BEGIN
    DECLARE v_id_tienda INT;
    DECLARE v_estado_venta VARCHAR(20);
    DECLARE v_stock_disponible INT DEFAULT NULL;
    DECLARE v_precio_catalogo DECIMAL(10, 2);

    SELECT id_tienda, estado
    INTO v_id_tienda, v_estado_venta
    FROM Ventas
    WHERE id_venta = NEW.id_venta;

    IF v_id_tienda IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Error: La venta indicada no existe.';
    END IF;

    IF v_estado_venta = 'Anulada' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Error: No se pueden añadir productos a una venta anulada.';
    END IF;

    IF NEW.precio_unitario IS NULL OR NEW.precio_unitario <= 0 THEN
        SELECT precio INTO v_precio_catalogo
        FROM Productos
        WHERE id_producto = NEW.id_producto;

        IF v_precio_catalogo IS NULL THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'Error: El producto indicado no existe.';
        END IF;

        SET NEW.precio_unitario = v_precio_catalogo;
    END IF;

    SET NEW.subtotal = ROUND(NEW.cantidad * NEW.precio_unitario * (1 - NEW.descuento / 100), 2);

    SELECT stock_actual
    INTO v_stock_disponible
    FROM Inventario
    WHERE id_tienda = v_id_tienda
      AND id_producto = NEW.id_producto;

    IF v_stock_disponible IS NULL OR v_stock_disponible < NEW.cantidad THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Error: Stock insuficiente en el inventario de la tienda para realizar la venta.';
    END IF;
END //

-- Trigger 2 (AFTER INSERT en Detalle_ventas):
--   - Descuenta las unidades vendidas del Inventario de la tienda.
--   - Recalcula el total de la cabecera en Ventas.
--   - Suma puntos de fidelidad al cliente (1 punto por cada euro entero del subtotal).
CREATE TRIGGER trg_after_insert_detalle_venta
AFTER INSERT ON Detalle_ventas
FOR EACH ROW
BEGIN
    DECLARE v_id_tienda INT;
    DECLARE v_id_cliente INT;

    SELECT id_tienda, id_cliente
    INTO v_id_tienda, v_id_cliente
    FROM Ventas
    WHERE id_venta = NEW.id_venta;

    UPDATE Inventario
    SET stock_actual = stock_actual - NEW.cantidad
    WHERE id_tienda = v_id_tienda
      AND id_producto = NEW.id_producto;

    UPDATE Ventas
    SET total = (
        SELECT COALESCE(SUM(subtotal), 0.00)
        FROM Detalle_ventas
        WHERE id_venta = NEW.id_venta
    )
    WHERE id_venta = NEW.id_venta;

    IF v_id_cliente IS NOT NULL THEN
        UPDATE Clientes
        SET puntos_fidelidad = puntos_fidelidad + FLOOR(NEW.subtotal)
        WHERE id_cliente = v_id_cliente;
    END IF;
END //

-- Trigger 3 (AFTER DELETE en Detalle_ventas):
--   - Devuelve el stock al Inventario si se elimina una línea de venta (y la venta no estaba anulada).
--   - Recalcula el total de la venta.
--   - Descuenta los puntos de fidelidad correspondientes al cliente.
CREATE TRIGGER trg_after_delete_detalle_venta
AFTER DELETE ON Detalle_ventas
FOR EACH ROW
BEGIN
    DECLARE v_id_tienda INT;
    DECLARE v_id_cliente INT;
    DECLARE v_estado_venta VARCHAR(20);

    SELECT id_tienda, id_cliente, estado
    INTO v_id_tienda, v_id_cliente, v_estado_venta
    FROM Ventas
    WHERE id_venta = OLD.id_venta;

    IF v_estado_venta <> 'Anulada' THEN
        UPDATE Inventario
        SET stock_actual = stock_actual + OLD.cantidad
        WHERE id_tienda = v_id_tienda
          AND id_producto = OLD.id_producto;

        IF v_id_cliente IS NOT NULL THEN
            UPDATE Clientes
            SET puntos_fidelidad = GREATEST(0, puntos_fidelidad - FLOOR(OLD.subtotal))
            WHERE id_cliente = v_id_cliente;
        END IF;
    END IF;

    UPDATE Ventas
    SET total = (
        SELECT COALESCE(SUM(subtotal), 0.00)
        FROM Detalle_ventas
        WHERE id_venta = OLD.id_venta
    )
    WHERE id_venta = OLD.id_venta;
END //

-- Trigger 4 (AFTER UPDATE en Ventas):
--   - Si una venta pasa de estado 'Completada'/'Pendiente' a 'Anulada',
--     repone automáticamente el stock en Inventario y resta los puntos al cliente.
CREATE TRIGGER trg_after_update_venta_anulada
AFTER UPDATE ON Ventas
FOR EACH ROW
BEGIN
    DECLARE v_puntos_a_restar INT DEFAULT 0;

    IF OLD.estado <> 'Anulada' AND NEW.estado = 'Anulada' THEN
        UPDATE Inventario i
        INNER JOIN Detalle_ventas dv ON i.id_producto = dv.id_producto
        SET i.stock_actual = i.stock_actual + dv.cantidad
        WHERE dv.id_venta = NEW.id_venta
          AND i.id_tienda = NEW.id_tienda;

        IF NEW.id_cliente IS NOT NULL THEN
            SELECT COALESCE(SUM(FLOOR(subtotal)), 0)
            INTO v_puntos_a_restar
            FROM Detalle_ventas
            WHERE id_venta = NEW.id_venta;

            UPDATE Clientes
            SET puntos_fidelidad = GREATEST(0, puntos_fidelidad - v_puntos_a_restar)
            WHERE id_cliente = NEW.id_cliente;
        END IF;
    END IF;
END //

-- Trigger 5 (BEFORE UPDATE en Inventario):
--   - Impide que una actualización manual deje el stock por debajo de 0.
CREATE TRIGGER trg_before_update_inventario
BEFORE UPDATE ON Inventario
FOR EACH ROW
BEGIN
    IF NEW.stock_actual < 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Error: El stock actual en inventario no puede ser negativo.';
    END IF;
END //

DELIMITER ;


-- ============================================================================
-- 4. INSERCIÓN DE DATOS DE EJEMPLO
-- ============================================================================

-- 4.1. Marcas
INSERT INTO Marca (nombre, pais_origen, descripcion) VALUES
('L''Oréal Paris', 'Francia', 'Cosmética, cuidado capilar y tratamiento facial'),
('Maybelline New York', 'Estados Unidos', 'Maquillaje urbano de alta rotación'),
('Garnier', 'Francia', 'Cuidado facial, corporal y capilar accesible'),
('The Ordinary', 'Canadá', 'Tratamientos dermatológicos con activos puros'),
('CeraVe', 'Estados Unidos', 'Dermatología y cuidado de la barrera cutánea'),
('Carolina Herrera', 'España', 'Perfumería de lujo y fragancias icónicas'),
('NYX Professional Makeup', 'Estados Unidos', 'Maquillaje profesional y creativo'),
('Nivea', 'Alemania', 'Hidratación y cuidado corporal clásico');

-- 4.2. Categorías (principales y subcategorías)
INSERT INTO Categoria (nombre, descripcion, id_categoria_padre) VALUES
('Perfumería', 'Fragancias masculinas, femeninas y unisex', NULL),
('Maquillaje', 'Productos de color para rostro, ojos y labios', NULL),
('Cuidado Facial', 'Rutinas de limpieza, hidratación y tratamiento', NULL),
('Cuidado Corporal', 'Lociones, geles y cremas para el cuerpo', NULL),
('Cuidado Capilar', 'Champús, mascarillas y sérums para el cabello', NULL);

INSERT INTO Categoria (nombre, descripcion, id_categoria_padre) VALUES
('Labiales', 'Barras de labios, labiales líquidos y gloss', 2),
('Máscaras de Pestañas', 'Volumen, longitud y definición de pestañas', 2),
('Sérums y Tratamientos', 'Activos concentrados para el rostro', 3),
('Limpiadores e Hidratantes', 'Geles limpiadores, aguas micelares y cremas', 3);

-- 4.3. Tiendas
INSERT INTO Tiendas (nombre, direccion, ciudad, codigo_postal, telefono, email) VALUES
('Primor Gran Vía', 'Calle Gran Vía, 32', 'Madrid', '28013', '910123456', 'granvia@primor.eu'),
('Primor Portal de l''Àngel', 'Av. del Portal de l''Àngel, 18', 'Barcelona', '08002', '930654321', 'portalangel@primor.eu'),
('Primor Calle Larios', 'Calle Marqués de Larios, 10', 'Málaga', '29005', '952112233', 'larios@primor.eu'),
('Primor Colón', 'Calle de Colón, 25', 'Valencia', '46004', '963445566', 'colon@primor.eu');

-- 4.4. Productos
INSERT INTO Productos (codigo_barras, nombre, descripcion, precio, id_marca, id_categoria) VALUES
('8410000100011', 'Good Girl Eau de Parfum 80ml', 'Fragancia floral oriental femenina', 89.95, 6, 1),
('8410000100028', 'Bad Boy Eau de Toilette 100ml', 'Fragancia amaderada especiada masculina', 74.50, 6, 1),
('8410000100035', 'Lash Sensational Sky High Negro', 'Máscara de pestañas longitud y volumen', 9.95, 2, 7),
('8410000100042', 'SuperStay Matte Ink 15 Lover', 'Labial líquido mate larga duración', 8.99, 2, 6),
('8410000100059', 'Niacinamida 10% + Zinc 1% 30ml', 'Sérum seborregulador y minimizador de poros', 6.95, 4, 8),
('8410000100066', 'Ácido Hialurónico 2% + B5 30ml', 'Sérum hidratante multicapa', 8.90, 4, 8),
('8410000100073', 'Gel Limpiador Espumoso 473ml', 'Limpiador facial para piel normal a grasa', 13.95, 5, 9),
('8410000100080', 'Loción Hidratante 473ml', 'Hidratación diaria con ceramidas', 14.50, 5, 4),
('8410000100097', 'Agua Micelar Todo en 1 400ml', 'Desmaquillante y limpiador suave sin aclarado', 4.95, 3, 9),
('8410000100103', 'Elvive Hidra Hialurónico Champú 370ml', 'Champú hidratante 72h para pelo deshidratado', 4.50, 1, 5),
('8410000100110', 'Butter Gloss Tiramisu', 'Brillo de labios hidratante sin sensación pegajosa', 6.90, 7, 6),
('8410000100127', 'Crema Nivea Lata Azul 150ml', 'Crema hidratante multiusos clásica', 3.75, 8, 4);

-- 4.5. Inventario por tienda y producto
INSERT INTO Inventario (id_tienda, id_producto, stock_actual, stock_minimo) VALUES
-- Tienda 1: Madrid Gran Vía
(1, 1, 25, 5),
(1, 2, 18, 5),
(1, 3, 60, 10),
(1, 4, 45, 10),
(1, 5, 50, 10),
(1, 6, 40, 10),
(1, 7, 30, 8),
(1, 8, 28, 8),
(1, 9, 70, 15),
(1, 10, 55, 12),
(1, 11, 35, 8),
(1, 12, 80, 15),
-- Tienda 2: Barcelona Portal de l'Àngel
(2, 1, 20, 5),
(2, 3, 40, 10),
(2, 5, 6, 10),   -- Ya en stock bajo para probar fn_estado_stock
(2, 7, 25, 8),
(2, 9, 50, 15),
(2, 11, 22, 8),
-- Tienda 3: Málaga Calle Larios
(3, 2, 15, 5),
(3, 4, 30, 10),
(3, 6, 25, 10),
(3, 8, 20, 8),
(3, 10, 40, 10),
-- Tienda 4: Valencia Colón
(4, 1, 12, 5),
(4, 3, 28, 10),
(4, 5, 32, 10),
(4, 12, 5, 10);  -- Stock bajo

-- 4.6. Clientes
INSERT INTO Clientes (dni, nombre, apellidos, email, telefono) VALUES
('12345678A', 'Lucía', 'Martínez Gómez', 'lucia.martinez@email.com', '611223344'),
('23456789B', 'Carlos', 'Sánchez Ruiz', 'carlos.sanchez@email.com', '622334455'),
('34567890C', 'Elena', 'Navarro Pérez', 'elena.navarro@email.com', '633445566'),
('45678901D', 'Javier', 'Moreno Díaz', 'javier.moreno@email.com', '644556677'),
('56789012E', 'Sofía', 'Castro López', 'sofia.castro@email.com', '655667788'),
('67890123F', 'Marta', 'Ortega Gil', 'marta.ortega@email.com', '666778899');

-- 4.7. Empleados
INSERT INTO Empleados (dni, nombre, apellidos, puesto, email, telefono, salario, fecha_contratacion, id_tienda) VALUES
('71111111G', 'Laura', 'Fernández Vega', 'Encargada', 'laura.f@primor.eu', '671111111', 2150.00, '2022-03-15', 1),
('72222222H', 'Diego', 'Ramírez Soto', 'Asesor de Belleza', 'diego.r@primor.eu', '672222222', 1550.00, '2023-06-01', 1),
('73333333J', 'Paula', 'Vidal Serra', 'Maquilladora', 'paula.v@primor.eu', '673333333', 1650.00, '2023-01-10', 2),
('74444444K', 'Alejandro', 'Torres Molina', 'Cajero', 'alejandro.t@primor.eu', '674444444', 1420.00, '2024-02-20', 3),
('75555555L', 'Carmen', 'Jiménez Cortés', 'Encargada', 'carmen.j@primor.eu', '675555555', 2100.00, '2021-11-05', 4),
('76666666M', 'Irene', 'Blanco Pardo', 'Asesora de Dermocosmética', 'irene.b@primor.eu', '676666666', 1600.00, '2024-05-12', 2);

-- 4.8. Ventas (el total se calculará automáticamente al insertar Detalle_ventas)
INSERT INTO Ventas (fecha_venta, id_tienda, id_cliente, id_empleado, metodo_pago, estado) VALUES
('2026-11-10 11:20:00', 1, 1, 2, 'Tarjeta', 'Completada'),
('2026-11-12 17:45:00', 1, 2, 1, 'Bizum', 'Completada'),
('2026-11-15 12:10:00', 2, 3, 3, 'Tarjeta', 'Completada'),
('2026-11-18 19:05:00', 3, 4, 4, 'Efectivo', 'Completada'),
('2026-11-20 16:30:00', 4, 5, 5, 'Tarjeta Regalo', 'Completada'),
('2026-11-22 10:50:00', 1, 1, 2, 'Tarjeta', 'Completada');

-- 4.9. Detalle_ventas
-- Nota: precio_unitario = 0 toma el precio de catálogo vía trigger, o se puede indicar explícito.
INSERT INTO Detalle_ventas (id_venta, id_producto, cantidad, precio_unitario, descuento) VALUES
-- Venta 1 (Madrid, Lucía)
(1, 1, 1, 89.95, 10.00),   -- Good Girl con 10% dto -> 80.96
(1, 3, 2, 9.95, 0.00),     -- 2x Sky High -> 19.90
-- Venta 2 (Madrid, Carlos)
(2, 2, 1, 74.50, 0.00),    -- Bad Boy -> 74.50
(2, 7, 1, 13.95, 0.00),    -- Gel CeraVe -> 13.95
-- Venta 3 (Barcelona, Elena)
(3, 5, 2, 0.00, 0.00),     -- Toma precio catálogo (6.95) -> 13.90
(3, 11, 1, 6.90, 5.00),    -- Butter Gloss con 5% dto -> 6.56
-- Venta 4 (Málaga, Javier)
(4, 6, 1, 8.90, 0.00),     -- Ácido Hialurónico -> 8.90
(4, 8, 1, 14.50, 0.00),    -- Loción CeraVe -> 14.50
(4, 10, 2, 4.50, 0.00),    -- 2x Champú Elvive -> 9.00
-- Venta 5 (Valencia, Sofía)
(5, 1, 1, 89.95, 15.00),   -- Good Girl con 15% dto -> 76.46
(5, 12, 2, 3.75, 0.00),    -- 2x Nivea Lata -> 7.50
-- Venta 6 (Madrid, Lucía)
(6, 4, 1, 8.99, 0.00),     -- SuperStay Matte Ink -> 8.99
(6, 9, 2, 4.95, 0.00);     -- 2x Agua Micelar -> 9.90


-- ============================================================================
-- 5. BATERÍA DE PRUEBAS: FUNCIONES, TRIGGERS Y CONSULTAS
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 5.1. Pruebas de las FUNCIONES
-- ----------------------------------------------------------------------------

-- A) Probar fn_precio_con_iva y fn_precio_con_descuento sobre Productos
SELECT
    id_producto,
    nombre,
    precio AS precio_base,
    fn_precio_con_iva(precio) AS precio_iva_21,
    fn_precio_con_descuento(precio, 15.00) AS precio_con_15_dto
FROM Productos;

-- B) Probar fn_stock_producto_tienda y fn_estado_stock en la tienda 2 (Barcelona)
SELECT
    p.id_producto,
    p.nombre,
    fn_stock_producto_tienda(p.id_producto, 2) AS stock_barcelona,
    i.stock_minimo,
    fn_estado_stock(i.stock_actual, i.stock_minimo) AS estado_alerta
FROM Productos p
INNER JOIN Inventario i ON p.id_producto = i.id_producto
WHERE i.id_tienda = 2;

-- C) Probar fn_total_gastado_cliente junto con puntos de fidelidad
SELECT
    id_cliente,
    CONCAT(nombre, ' ', apellidos) AS cliente,
    puntos_fidelidad,
    fn_total_gastado_cliente(id_cliente) AS total_gastado
FROM Clientes
ORDER BY total_gastado DESC;

-- ----------------------------------------------------------------------------
-- 5.2. Pruebas de los TRIGGERS
-- ----------------------------------------------------------------------------

-- PRUEBA 1: Trigger de inserción en Detalle_ventas (descuento de stock, cálculo subtotal, total y puntos)
-- Comprobamos estado ANTES de la venta para Producto 5 en Tienda 1 y Cliente 6:
SELECT stock_actual AS stock_antes FROM Inventario WHERE id_tienda = 1 AND id_producto = 5;
SELECT puntos_fidelidad AS puntos_antes FROM Clientes WHERE id_cliente = 6;

-- Creamos una nueva venta (Venta 7) y añadimos detalle:
INSERT INTO Ventas (id_tienda, id_cliente, id_empleado, metodo_pago)
VALUES (1, 6, 2, 'Tarjeta');

SET @ultima_venta = LAST_INSERT_ID();

INSERT INTO Detalle_ventas (id_venta, id_producto, cantidad, precio_unitario, descuento)
VALUES (@ultima_venta, 5, 3, 0.00, 10.00);

-- Comprobamos DESPUÉS: debe haber bajado 3 unidades el stock, sumado puntos y actualizado Ventas.total
SELECT stock_actual AS stock_despues FROM Inventario WHERE id_tienda = 1 AND id_producto = 5;
SELECT id_venta, total, estado FROM Ventas WHERE id_venta = @ultima_venta;
SELECT puntos_fidelidad AS puntos_despues FROM Clientes WHERE id_cliente = 6;

-- PRUEBA 2: Trigger de anulación de venta (trg_after_update_venta_anulada)
-- Al anular la Venta 7, debe reponer las 3 unidades en Tienda 1 y restar los puntos al Cliente 6:
UPDATE Ventas SET estado = 'Anulada' WHERE id_venta = @ultima_venta;

SELECT stock_actual AS stock_tras_anular FROM Inventario WHERE id_tienda = 1 AND id_producto = 5;
SELECT puntos_fidelidad AS puntos_tras_anular FROM Clientes WHERE id_cliente = 6;

-- PRUEBA 3: Trigger de control de stock insuficiente (debe lanzar error SQLSTATE 45000)
-- Descomentar las siguientes líneas para comprobar que el trigger bloquea la venta sin stock:
/*
INSERT INTO Ventas (id_tienda, id_cliente, id_empleado, metodo_pago)
VALUES (4, 1, 5, 'Efectivo');
INSERT INTO Detalle_ventas (id_venta, id_producto, cantidad)
VALUES (LAST_INSERT_ID(), 12, 999);
*/

-- PRUEBA 4: Trigger de control de stock negativo en actualización manual (debe lanzar error)
-- Descomentar para probar:
/*
UPDATE Inventario SET stock_actual = -5 WHERE id_tienda = 1 AND id_producto = 5;
*/
