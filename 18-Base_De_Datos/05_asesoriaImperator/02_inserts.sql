USE asesoriaImperator;

INSERT INTO clientes (nombre, telefono, email) VALUES
('Juan Gómez', '600111222', 'juan@gmail.com'),
('Laura Pérez', '611222333', 'laura@gmail.com'),
('Miguel Ruiz', '622333444', 'miguel@gmail.com'),
('Carmen León', '633444555', 'carmen@gmail.com'),
('Raúl Torres', '644555666', 'raul@gmail.com');

INSERT INTO servicios (descripcion, precio) VALUES
('Declaración de la renta', 60.00),
('Alta de autónomo', 95.00),
('Gestión de nóminas', 120.00),
('Asesoría contable mensual', 150.00),
('Constitución de empresa', 300.00);

INSERT INTO facturas (id_cliente, id_servicio, pagado) VALUES
(1, 1, 'Sí'),
(2, 2, 'No'),
(3, 4, 'Sí'),
(4, 3, 'Sí'),
(5, 5, 'No');
