CREATE DATABASE sushi;

USE sushi;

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

CREATE TABLE sushi (
    id_sushi INTEGER NOT NULL AUTO_INCREMENT,
    precio DECIMAL(10,2) NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    PRIMARY KEY (id_sushi)
);

CREATE TABLE camarero (
    dni VARCHAR(100) NOT NULL,
    puesto VARCHAR(100) NOT NULL,
    PRIMARY KEY (dni),
    FOREIGN KEY (dni)
        REFERENCES empleado (dni)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE limpieza (
    dni VARCHAR(100) NOT NULL,
    empresa VARCHAR(100) NOT NULL,
    PRIMARY KEY (dni),
    FOREIGN KEY (dni)
        REFERENCES empleado (dni)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE chef (
    dni VARCHAR(100) NOT NULL,
    reg_sanitario VARCHAR(100) NOT NULL,
    PRIMARY KEY (dni),
    FOREIGN KEY (dni)
        REFERENCES empleado (dni)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE ingrediente (
    id_ingrediente INTEGER NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    PRIMARY KEY (id_ingrediente)
);

CREATE TABLE proveedor (
    id_proveedor INTEGER NOT NULL AUTO_INCREMENT,
    contacto VARCHAR(100) NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    cp INTEGER NOT NULL,
    calle VARCHAR(100) NOT NULL,
    id_ingrediente INTEGER NOT NULL,
    numero INTEGER NOT NULL,
    PRIMARY KEY (id_proveedor),
    FOREIGN KEY (id_ingrediente)
        REFERENCES ingrediente (id_ingrediente)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE sushi_ingrediente (
    id_sushi INTEGER NOT NULL,
    id_ingrediente INTEGER NOT NULL,
    cantidad INTEGER NOT NULL,
    PRIMARY KEY (id_sushi, id_ingrediente),
    FOREIGN KEY (id_sushi)
        REFERENCES sushi (id_sushi)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (id_ingrediente)
        REFERENCES ingrediente (id_ingrediente)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE pedido_sushi (
    id_pedido INTEGER NOT NULL,
    id_sushi INTEGER NOT NULL,
    cantidad INTEGER NOT NULL,
    PRIMARY KEY (id_pedido, id_sushi),
    FOREIGN KEY (id_pedido)
        REFERENCES pedido (id_pedido)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (id_sushi)
        REFERENCES sushi (id_sushi)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE restaurante_sushi (
    cif VARCHAR(100) NOT NULL,
    id_sushi INTEGER NOT NULL,
    PRIMARY KEY (cif, id_sushi),
    FOREIGN KEY (cif)
        REFERENCES restaurante (cif)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (id_sushi)
        REFERENCES sushi (id_sushi)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE chef_sushi (
    dni VARCHAR(100) NOT NULL,
    id_sushi INTEGER NOT NULL,
    PRIMARY KEY (dni, id_sushi),
    FOREIGN KEY (dni)
        REFERENCES chef (dni)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (id_sushi)
        REFERENCES sushi (id_sushi)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE alergenos (
    id_ingrediente INTEGER NOT NULL,
    alergeno VARCHAR(100) NOT NULL,
    PRIMARY KEY (id_ingrediente, alergeno),
    FOREIGN KEY (id_ingrediente)
        REFERENCES ingrediente (id_ingrediente)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE telefonos (
    id_proveedor INTEGER NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    PRIMARY KEY (id_proveedor, telefono),
    FOREIGN KEY (id_proveedor)
        REFERENCES proveedor (id_proveedor)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);
