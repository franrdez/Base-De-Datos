USE Gimnasio;

INSERT INTO clientes (nombre, edad) VALUES
('Alberto Sánchez', 34),
('Lucía Romero', 28),
('Pablo Díaz', 41),
('Sara Molina', 23),
('Javier Martín', 37);

INSERT INTO actividades (nombre, horario) VALUES
('Spinning', 'Lunes 18:00'),
('Yoga', 'Martes 17:00'),
('Pilates', 'Miércoles 19:00'),
('Crossfit', 'Jueves 20:00'),
('Zumba', 'Viernes 18:30');

INSERT INTO inscripciones (id_cliente, id_actividad, fecha) VALUES
(1, 1, '2026-04-01'),
(2, 2, '2026-04-02'),
(3, 4, '2026-04-02'),
(4, 5, '2026-04-03'),
(5, 3, '2026-04-03');
