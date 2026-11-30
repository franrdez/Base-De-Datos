USE TiendaOnline;

INSERT INTO clientes (nombre, email) VALUES
('Andrea Muñoz', 'andrea@gmail.com'),
('David Ramos', 'david@gmail.com'),
('Cristina Vega', 'cristina@gmail.com'),
('Mario Castro', 'mario@gmail.com'),
('Silvia Peña', 'silvia@gmail.com');

INSERT INTO productos (nombre, precio) VALUES
('Portátil', 750.00),
('Ratón', 18.50),
('Teclado', 35.90),
('Monitor', 149.99),
('Auriculares', 42.00);

INSERT INTO categorias (nombre) VALUES
('Informática'),
('Periféricos'),
('Imagen'),
('Audio'),
('Oficina');

INSERT INTO pedidos (id_cliente, fecha) VALUES
(1, '2026-04-05'),
(2, '2026-04-06'),
(3, '2026-04-07'),
(4, '2026-04-08'),
(5, '2026-04-09');

INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad) VALUES
(1, 1, 1),
(1, 2, 1),
(2, 4, 2),
(3, 5, 1),
(4, 3, 1),
(5, 2, 2);
