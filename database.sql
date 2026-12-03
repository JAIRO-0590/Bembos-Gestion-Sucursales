CREATE DATABASE IF NOT EXISTS bembos_db
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE bembos_db;

CREATE TABLE IF NOT EXISTS sucursal (
    id_sucursal INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    region VARCHAR(80) NOT NULL,
    provincia VARCHAR(80) NOT NULL,
    distrito VARCHAR(80) NOT NULL,
    direccion VARCHAR(180) NOT NULL,
    fecha_registro DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    gerente VARCHAR(120) NOT NULL,
    dni_gerente CHAR(8) NOT NULL,
    estado BOOLEAN NOT NULL
);

-- Datos de prueba opcionales:
INSERT INTO sucursal
(nombre, region, provincia, distrito, direccion, gerente, dni_gerente, estado)
VALUES
('Bembos Miraflores', 'Lima', 'Lima', 'Miraflores',
 'Av. Larco 123', 'Ana Torres', '12345678', TRUE);
