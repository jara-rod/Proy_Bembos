
CREATE DATABASE IF NOT EXISTS bd_bembos;

USE bd_bembos;

CREATE TABLE sucursal (
    id_sucursal INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    region VARCHAR(50) NOT NULL,
    provincia VARCHAR(50) NOT NULL,
    distrito VARCHAR(50) NOT NULL,
    direccion VARCHAR(200) NOT NULL,
    fecha_registro DATE NOT NULL,
    gerente VARCHAR(150) NOT NULL,
    dni_gerente CHAR(8) NOT NULL,
    estado BOOLEAN NOT NULL DEFAULT TRUE
);

SELECT * FROM sucursal;
