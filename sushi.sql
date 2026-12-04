CREATE DATABASE sushi;

USE DATABASE sushi;

CREATE TABLE empleado (
    dni VARCHAR(100) NOT NULL,
    sueldo DECIMAL(10,2) NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    turno VARCHAR(100) NOT NULL,
    cif VARCHAR(100) NOT NULL,
    PRIMARY KEY (dni),
    FOREIGN KEY (cif)
        REFERENCES restaurante (cif)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE pedido (
    id_pedido INTEGER NOT NULL AUTO_INCREMENT,
    mesa INTEGER NOT NULL,
    pago ENUM('efectivo', 'tarjeta') NOT NULL,
    cif VARCHAR(100) NOT NULL,
    PRIMARY KEY (id_pedido),
    FOREIGN KEY (cif)
        REFERENCES restaurante (cif)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE restaurante (
    cif VARCHAR(100) NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    num_registro INTEGER NOT NULL,
    calle VARCHAR(100) NOT NULL,
    numero INTEGER NOT NULL,
    cp INTEGER NOT NULL,
    telefono INTEGER NOT NULL,
    PRIMARY KEY (cif)
);
CREATE TABLE sushi (
    id_sushi INTEGER NOT NULL AUTO_INCREMENT,
    precio 
);
CREATE TABLE camarero (
);
CREATE TABLE limpieza (
);
CREATE TABLE chaf (
);
CREATE TABLE ingrediente (
);
CREATE TABLE proveedor (
);
CREATE TABLE sushi_ingrediente (
);
CREATE TABLE pedido_sushi (
);
CREATE TABLE restaurante_sushi (
);
CREATE TABLE chef_sushi (
);
CREATE TABLE alergenos (
);
CREATE TABLE telefonos (
);