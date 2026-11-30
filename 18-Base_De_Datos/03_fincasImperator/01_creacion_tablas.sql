CREATE DATABASE IF NOT EXISTS fincasImperator;
USE fincasImperator;

CREATE TABLE IF NOT EXISTS comunidad (
    id_comunidad INT AUTO_INCREMENT PRIMARY KEY,
    direccion VARCHAR(150) NOT NULL,
    presidente VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS propietarios (
    id_propietario INT AUTO_INCREMENT PRIMARY KEY,
    id_comunidad INT NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    piso VARCHAR(20) NOT NULL,
    FOREIGN KEY (id_comunidad) REFERENCES comunidad(id_comunidad) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS pagos (
    id_pago INT AUTO_INCREMENT PRIMARY KEY,
    id_propietario INT NOT NULL,
    recibo DECIMAL(10, 2) NOT NULL,
    pagado VARCHAR(10) NOT NULL,
    FOREIGN KEY (id_propietario) REFERENCES propietarios(id_propietario) ON DELETE CASCADE
);
