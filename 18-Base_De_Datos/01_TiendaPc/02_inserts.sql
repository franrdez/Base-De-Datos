USE TiendaPc;

INSERT INTO clientes (nombre) VALUES
('Juan Pérez'),
('María López'),
('Carlos Ruiz'),
('Ana Torres'),
('Lucía Gómez');

INSERT INTO productos (nombre, precio) VALUES
('Portátil Lenovo', 799.99),
('Ratón inalámbrico', 19.95),
('Teclado mecánico', 45.50),
('Monitor 24 pulgadas', 149.00),
('Disco SSD 1TB', 89.90);

INSERT INTO ventas (id_cliente, id_producto, fecha) VALUES
(1, 1, '2026-04-01'),
(2, 2, '2026-04-02'),
(3, 4, '2026-04-03'),
(1, 5, '2026-04-05'),
(4, 3, '2026-04-06');
