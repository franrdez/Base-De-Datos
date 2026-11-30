USE PedidosComidaRapida;

INSERT INTO clientes (nombre, telefono) VALUES
('Marta Gil', '600111111'),
('Raúl Vega', '600222222'),
('Laura Cano', '600333333'),
('Sergio León', '600444444'),
('Nuria Soto', '600555555');

INSERT INTO productos (nombre, precio) VALUES
('Hamburguesa', 6.50),
('Patatas', 2.50),
('Refresco', 1.80),
('Pizza', 8.90),
('Ensalada', 5.20);

INSERT INTO pedidos (id_cliente, fecha, total) VALUES
(1, '2026-04-10', 8.30),
(2, '2026-04-10', 11.40),
(3, '2026-04-11', 5.20),
(4, '2026-04-11', 8.90),
(5, '2026-04-12', 10.80);
