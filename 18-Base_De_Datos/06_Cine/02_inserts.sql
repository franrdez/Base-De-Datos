USE Cine;

INSERT INTO peliculas (titulo, genero, duracion) VALUES
('Origen', 'Ciencia ficción', 148),
('Titanic', 'Drama', 195),
('Gladiator', 'Acción', 155),
('Toy Story', 'Animación', 81),
('Avatar', 'Fantasía', 162);

INSERT INTO clientes (nombre, email) VALUES
('Ana López', 'ana@gmail.com'),
('Luis García', 'luis@gmail.com'),
('María Pérez', 'maria@gmail.com'),
('Carlos Ruiz', 'carlos@gmail.com'),
('Elena Torres', 'elena@gmail.com');

INSERT INTO entradas (id_cliente, id_pelicula, fecha, asiento) VALUES
(1, 3, '2026-04-10', 'A1'),
(2, 1, '2026-04-10', 'A2'),
(3, 2, '2026-04-11', 'B4'),
(4, 5, '2026-04-11', 'C3'),
(5, 4, '2026-04-12', 'D5');
