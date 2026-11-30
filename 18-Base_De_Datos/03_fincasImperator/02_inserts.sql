USE fincasImperator;

INSERT INTO comunidad (direccion, presidente) VALUES
('Calle Granada 12', 'Antonio Pérez'),
('Avenida Andalucía 45', 'Carmen Ruiz'),
('Plaza Mayor 8', 'José Martín'),
('Calle Sevilla 21', 'Laura Gómez'),
('Camino del Sol 3', 'Pedro López');

INSERT INTO propietarios (id_comunidad, nombre, piso) VALUES
(1, 'Manuel Torres', '1A'),
(1, 'Rosa Jiménez', '2B'),
(2, 'David Sánchez', '3C'),
(3, 'Marta León', 'Bajo A'),
(4, 'Sonia Pérez', '4D');

INSERT INTO pagos (id_propietario, recibo, pagado) VALUES
(1, 65.00, 'Sí'),
(2, 65.00, 'No'),
(3, 72.50, 'Sí'),
(4, 58.00, 'Sí'),
(5, 80.00, 'No');
