CREATE DATABASE fruteria;

USE fruteria;

CREATE TABLE fruteria (
    id_fruteria INTEGER NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    calle VARCHAR(100) NOT NULL,
    ciudad VARCHAR(100) NOT NULL,
    codigo INTEGER NOT NULL,
    FOREIGN KEY (id_seguro)
        REFERENCES seguro (id_seguro)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    PRIMARY KEY (id_fruteria)
);

CREATE TABLE factura (
    codigo INTEGER NOT NULL,
    caja INTEGER NOT NULL,
    hora TIME NOT NULL,
    fecha DATE NOT NULL,
    id_fruteria INTEGER NOT NULL,
    id_cliente INTEGER NOT NULL,
    FOREIGN KEY (id_fruteria)
        REFERENCES fruteria (id_fruteria)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (id_fruteria)
        REFERENCES fruteria (id_fruteria)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    PRIMARY KEY (codigo)
);

CREATE TABLE fruta (
    referencia INTEGER NOT NULL,
    calibre VARCHAR(100) NOT NULL,
    origen VARCHAR(100) NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    PRIMARY KEY (referencia)
);

CREATE TABLE exotica (
    referencia INTEGER NOT NULL,
    registro INTEGER NOT NULL,
    certificado VARCHAR(100) NOT NULL,
    FOREIGN KEY (referencia)
        REFERENCES fruta (referencia)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    PRIMARY KEY (referencia)
);

CREATE TABLE europea (
    referencia INTEGER NOT NULL,
    empresa VARCHAR(100) NOT NULL,
    FOREIGN KEY (referencia)
        REFERENCES fruta (referencia)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    PRIMARY KEY (referencia)
);

CREATE TABLE proveedor (
    nif VARCHAR(100) NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    marca_tipo VARCHAR(100) NOT NULL,
    PRIMARY KEY (nif)
);

CREATE TABLE empleado (
    id_empleado INTEGER NOT NULL AUTO_INCREMENT,
    sueldo DECIMAL NOT NULL,
    puesto VARCHAR(100) NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    PRIMARY KEY (id_empleado)
);

CREATE TABLE apellido {
    id_empleado INTEGER NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    PRIMARY KEY (id_empleado, apellido)
}

CREATE TABLE cliente (
    id_cliente INTEGER NOT NULL AUTO_INCREMENT,
    registrado TINY INTEGER(1)
);

CREATE TABLE seguro (

);