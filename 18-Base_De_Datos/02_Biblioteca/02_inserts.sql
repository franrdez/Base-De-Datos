USE Biblioteca;

INSERT INTO autores (nombre, pais) VALUES
('Gabriel García Márquez', 'Colombia'),
('Isabel Allende', 'Chile'),
('Miguel de Cervantes', 'España'),
('Julio Verne', 'Francia'),
('Jane Austen', 'Reino Unido');

INSERT INTO libros (titulo, anio_publicacion, id_autor) VALUES
('Cien años de soledad', 1967, 1),
('La casa de los espíritus', 1982, 2),
('Don Quijote de la Mancha', 1605, 3),
('Viaje al centro de la Tierra', 1864, 4),
('Orgullo y prejuicio', 1813, 5);

INSERT INTO prestamos (id_libro, lector, fecha) VALUES
(1, 'Alberto Sánchez', '2026-04-01'),
(3, 'Laura Jiménez', '2026-04-02'),
(2, 'Sergio Molina', '2026-04-04'),
(5, 'Elena Castro', '2026-04-06'),
(4, 'Pablo Rojas', '2026-04-07');
