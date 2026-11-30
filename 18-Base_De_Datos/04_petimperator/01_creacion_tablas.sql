CREATE DATABASE IF NOT EXISTS petimperator;
USE petimperator;

CREATE TABLE IF NOT EXISTS dueno (
    id_dueno INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    telefono VARCHAR(20) NOT NULL
);

CREATE TABLE IF NOT EXISTS mascota (
    id_mascota INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    animal VARCHAR(50) NOT NULL,
    raza VARCHAR(50) NOT NULL,
    id_dueno INT NOT NULL,
    FOREIGN KEY (id_dueno) REFERENCES dueno(id_dueno) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS pagos (
    id_pago INT AUTO_INCREMENT PRIMARY KEY,
    descripcion_trabajo VARCHAR(150) NOT NULL,
    precio DECIMAL(10, 2) NOT NULL,
    pagado VARCHAR(10) NOT NULL,
    id_mascota INT NOT NULL,
    FOREIGN KEY (id_mascota) REFERENCES mascota(id_mascota) ON DELETE CASCADE
);
