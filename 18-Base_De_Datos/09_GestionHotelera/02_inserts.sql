USE GestionHotelera;

INSERT INTO clientes (nombre, telefono, email) VALUES
('Juan Pérez', '611111111', 'juan@gmail.com'),
('Carmen Ruiz', '622222222', 'carmen@gmail.com'),
('Miguel Torres', '633333333', 'miguel@gmail.com'),
('Paula Díaz', '644444444', 'paula@gmail.com'),
('Rosa León', '655555555', 'rosa@gmail.com');

INSERT INTO habitaciones (numero, tipo, precio_noche) VALUES
(101, 'Individual', 55.00),
(102, 'Doble', 80.00),
(201, 'Suite', 140.00),
(202, 'Doble', 85.00),
(301, 'Familiar', 120.00);

INSERT INTO reservas (id_cliente, id_habitacion, fecha_entrada, fecha_salida) VALUES
(1, 2, '2026-04-20', '2026-04-23'),
(2, 1, '2026-04-21', '2026-04-22'),
(3, 3, '2026-04-22', '2026-04-25'),
(4, 5, '2026-04-23', '2026-04-27'),
(5, 4, '2026-04-24', '2026-04-26');

INSERT INTO servicios (nombre, precio) VALUES
('Minibar', 3.00),
('Spa', 20.00),
('Parking', 10.00),
('Lavandería', 6.00),
('Desayuno', 12.00);

INSERT INTO consumos (id_reserva, id_servicio, cantidad) VALUES
(1, 1, 4),
(1, 5, 2),
(2, 3, 1),
(3, 2, 2),
(4, 4, 3);
