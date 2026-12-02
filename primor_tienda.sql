DROP DATABASE IF EXISTS primor_db;
CREATE DATABASE primor_db;
USE primor_db;

CREATE TABLE Marca (
    id_marca INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    pais_origen VARCHAR(60)
);

CREATE TABLE Categoria (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    descripcion VARCHAR(200)
);

CREATE TABLE Tiendas (
    id_tienda INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    ciudad VARCHAR(80) NOT NULL,
    direccion VARCHAR(150) NOT NULL,
    telefono VARCHAR(20)
);

CREATE TABLE Productos (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(120) NOT NULL,
    precio DECIMAL(10, 2) NOT NULL,
    id_marca INT NOT NULL,
    id_categoria INT NOT NULL,
    FOREIGN KEY (id_marca) REFERENCES Marca(id_marca),
    FOREIGN KEY (id_categoria) REFERENCES Categoria(id_categoria)
);

CREATE TABLE Inventario (
    id_inventario INT AUTO_INCREMENT PRIMARY KEY,
    id_tienda INT NOT NULL,
    id_producto INT NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    UNIQUE (id_tienda, id_producto),
    FOREIGN KEY (id_tienda) REFERENCES Tiendas(id_tienda) ON DELETE CASCADE,
    FOREIGN KEY (id_producto) REFERENCES Productos(id_producto) ON DELETE CASCADE
);

CREATE TABLE Clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    telefono VARCHAR(20)
);

CREATE TABLE Empleados (
    id_empleado INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    puesto VARCHAR(60) NOT NULL,
    salario DECIMAL(10, 2) NOT NULL,
    id_tienda INT NOT NULL,
    FOREIGN KEY (id_tienda) REFERENCES Tiendas(id_tienda)
);

CREATE TABLE Ventas (
    id_venta INT AUTO_INCREMENT PRIMARY KEY,
    fecha DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_tienda INT NOT NULL,
    id_cliente INT,
    id_empleado INT NOT NULL,
    total DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    FOREIGN KEY (id_tienda) REFERENCES Tiendas(id_tienda),
    FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente) ON DELETE SET NULL,
    FOREIGN KEY (id_empleado) REFERENCES Empleados(id_empleado)
);

CREATE TABLE Detalle_ventas (
    id_detalle INT AUTO_INCREMENT PRIMARY KEY,
    id_venta INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (id_venta) REFERENCES Ventas(id_venta) ON DELETE CASCADE,
    FOREIGN KEY (id_producto) REFERENCES Productos(id_producto)
);

DELIMITER //

CREATE TRIGGER trg_actualizar_venta_y_stock
AFTER INSERT ON Detalle_ventas
FOR EACH ROW
BEGIN
    UPDATE Inventario i
    INNER JOIN Ventas v ON i.id_tienda = v.id_tienda
    SET i.stock = i.stock - NEW.cantidad
    WHERE v.id_venta = NEW.id_venta
      AND i.id_producto = NEW.id_producto;

    UPDATE Ventas
    SET total = total + (NEW.cantidad * NEW.precio_unitario)
    WHERE id_venta = NEW.id_venta;
END //

DELIMITER ;

INSERT INTO Marca (nombre, pais_origen) VALUES
('L''Oréal Paris', 'Francia'),
('Maybelline', 'Estados Unidos'),
('The Ordinary', 'Canadá'),
('Carolina Herrera', 'España');

INSERT INTO Categoria (nombre, descripcion) VALUES
('Perfumería', 'Fragancias y colonias'),
('Maquillaje', 'Labiales, máscaras y rostro'),
('Cuidado Facial', 'Sérums y limpiadores'),
('Cuidado Corporal', 'Cremas y lociones');

INSERT INTO Tiendas (nombre, ciudad, direccion, telefono) VALUES
('Primor Gran Vía', 'Madrid', 'Calle Gran Vía, 32', '910123456'),
('Primor Portal de l''Àngel', 'Barcelona', 'Av. Portal de l''Àngel, 18', '930654321'),
('Primor Calle Larios', 'Málaga', 'Calle Marqués de Larios, 10', '952112233');

INSERT INTO Productos (nombre, precio, id_marca, id_categoria) VALUES
('Good Girl EDP 80ml', 89.95, 4, 1),
('Máscara Sky High', 9.95, 2, 2),
('Sérum Niacinamida 10%', 6.95, 3, 3),
('Champú Elvive Hialurónico', 4.50, 1, 4),
('Labial SuperStay Matte Ink', 8.99, 2, 2);

INSERT INTO Inventario (id_tienda, id_producto, stock) VALUES
(1, 1, 20),
(1, 2, 50),
(1, 3, 40),
(2, 1, 15),
(2, 4, 35),
(3, 5, 30);

INSERT INTO Clientes (nombre, email, telefono) VALUES
('Lucía Martínez', 'lucia@email.com', '611223344'),
('Carlos Sánchez', 'carlos@email.com', '622334455'),
('Elena Navarro', 'elena@email.com', '633445566');

INSERT INTO Empleados (nombre, puesto, salario, id_tienda) VALUES
('Laura Fernández', 'Encargada', 2100.00, 1),
('Paula Vidal', 'Maquilladora', 1650.00, 2),
('Alejandro Torres', 'Cajero', 1420.00, 3);

INSERT INTO Ventas (id_tienda, id_cliente, id_empleado) VALUES
(1, 1, 1),
(2, 2, 2),
(3, 3, 3);

INSERT INTO Detalle_ventas (id_venta, id_producto, cantidad, precio_unitario) VALUES
(1, 1, 1, 89.95),
(1, 2, 2, 9.95),
(2, 4, 3, 4.50),
(3, 5, 1, 8.99);

SELECT v.id_venta, t.nombre AS tienda, c.nombre AS cliente, v.total
FROM Ventas v
INNER JOIN Tiendas t ON v.id_tienda = t.id_tienda
LEFT JOIN Clientes c ON v.id_cliente = c.id_cliente;

SELECT t.nombre AS tienda, p.nombre AS producto, i.stock
FROM Inventario i
INNER JOIN Tiendas t ON i.id_tienda = t.id_tienda
INNER JOIN Productos p ON i.id_producto = p.id_producto;
