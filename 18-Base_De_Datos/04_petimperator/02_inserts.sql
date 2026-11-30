USE petimperator;

INSERT INTO dueno (nombre, telefono) VALUES
('Ana Martín', '600123123'),
('Luis Romero', '611234234'),
('Marta Pérez', '622345345'),
('Carlos Díaz', '633456456'),
('Sonia Vega', '644567567');

INSERT INTO mascota (nombre, animal, raza, id_dueno) VALUES
('Toby', 'Perro', 'Labrador', 1),
('Luna', 'Gato', 'Siamés', 2),
('Rocky', 'Perro', 'Pastor Alemán', 3),
('Nala', 'Gato', 'Persa', 4),
('Coco', 'Conejo', 'Belier', 5);

INSERT INTO pagos (descripcion_trabajo, precio, pagado, id_mascota) VALUES
('Baño y corte', 25.00, 'Sí', 1),
('Vacunación', 40.00, 'No', 2),
('Consulta veterinaria', 35.00, 'Sí', 3),
('Limpieza dental', 50.00, 'No', 4),
('Desparasitación', 18.00, 'Sí', 5);
