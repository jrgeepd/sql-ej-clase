CREATE DATABASE fruteria;

USE fruteria;

CREATE TABLE seguro (
    codigo INTEGER NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    entidad VARCHAR(100) NOT NULL,
    PRIMARY KEY (codigo)
);

CREATE TABLE cliente (
    id_cliente INTEGER NOT NULL AUTO_INCREMENT,
    registrado TINYINT(1),
    nombre VARCHAR(100) NOT NULL,
    PRIMARY KEY (id_cliente)
);

CREATE TABLE fruta (
    referencia INTEGER NOT NULL,
    calibre VARCHAR(100) NOT NULL,
    origen VARCHAR(100) NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    PRIMARY KEY (referencia)
);

CREATE TABLE proveedor (
    nif VARCHAR(100) NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    marca_tipo VARCHAR(100) NOT NULL,
    PRIMARY KEY (nif)
);

CREATE TABLE fruteria (
    id_fruteria INTEGER NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    calle VARCHAR(100) NOT NULL,
    ciudad VARCHAR(100) NOT NULL,
    codigo INTEGER NOT NULL UNIQUE,
    PRIMARY KEY (id_fruteria),
    FOREIGN KEY (codigo)
        REFERENCES seguro (codigo)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE factura (
    codigo INTEGER NOT NULL,
    caja INTEGER NOT NULL,
    hora TIME NOT NULL,
    fecha DATE NOT NULL,
    id_fruteria INTEGER NOT NULL,
    id_cliente INTEGER NOT NULL,
    PRIMARY KEY (codigo, id_fruteria),
    FOREIGN KEY (id_fruteria)
        REFERENCES fruteria (id_fruteria)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (id_cliente)
        REFERENCES cliente (id_cliente)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE fruta_factura (
    codigo INTEGER NOT NULL,
    id_fruteria INTEGER NOT NULL,
    cantidad INTEGER NOT NULL,
    referencia INTEGER NOT NULL,
    PRIMARY KEY (codigo, referencia, id_fruteria),
    FOREIGN KEY (referencia)
        REFERENCES fruta (referencia)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (codigo)
        REFERENCES factura (codigo)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (id_fruteria)
        REFERENCES fruteria (id_fruteria)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE fruta_fruteria (
    id_fruteria INTEGER NOT NULL,
    referencia INTEGER NOT NULL,
    PRIMARY KEY (id_fruteria, referencia),
    FOREIGN KEY (id_fruteria)
        REFERENCES fruteria (id_fruteria)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (referencia)
        REFERENCES fruta (referencia)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE exotica (
    referencia INTEGER NOT NULL,
    registro INTEGER NOT NULL,
    certificado VARCHAR(100) NOT NULL,
    PRIMARY KEY (referencia),
    FOREIGN KEY (referencia)
        REFERENCES fruta (referencia)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE europea (
    referencia INTEGER NOT NULL,
    empresa VARCHAR(100) NOT NULL,
    PRIMARY KEY (referencia),
    FOREIGN KEY (referencia)
        REFERENCES fruta (referencia)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);


CREATE TABLE fruta_proveedor (
    nif VARCHAR(100) NOT NULL,
    referencia INTEGER NOT NULL,
    PRIMARY KEY (nif, referencia),
    FOREIGN KEY (nif)
        REFERENCES proveedor (nif)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (referencia)
        REFERENCES fruta (referencia)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE empleado (
    id_empleado INTEGER NOT NULL AUTO_INCREMENT,
    sueldo DECIMAL(10,2) NOT NULL,
    puesto VARCHAR(100) NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    id_fruteria INTEGER NOT NULL,
    PRIMARY KEY (id_empleado),
    FOREIGN KEY (id_fruteria)
        REFERENCES fruteria (id_fruteria)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE apellido (
    id_empleado INTEGER NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    PRIMARY KEY (id_empleado, apellido),
    FOREIGN KEY (id_empleado)
        REFERENCES empleado (id_empleado)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);
