DROP DATABASE IF EXISTS concesionario;
CREATE DATABASE concesionario;
USE concesionario;

CREATE TABLE cliente (
    dni VARCHAR(100) NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    f_nacimiento DATE NOT NULL,
    calle VARCHAR(100) NOT NULL,
    numero INTEGER NOT NULL,
    ciudad VARCHAR(100) NOT NULL,
    cp INTEGER NOT NULL,
    PRIMARY KEY (dni)
);

CREATE TABLE empleado (
    dni VARCHAR(100) NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    salario DECIMAL(10,2) NOT NULL,
    dni_supervisor VARCHAR(100) NULL,
    PRIMARY KEY (dni),
    FOREIGN KEY (dni_supervisor)
        REFERENCES empleado (dni)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT chk_salario CHECK (salario >= 0)
);

CREATE TABLE extra (
    id_extra INTEGER NOT NULL AUTO_INCREMENT,
    precio DECIMAL(10,2) NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(100) NOT NULL,
    PRIMARY KEY (id_extra),
    CONSTRAINT chk_precio_extra CHECK (precio >= 0)
);

CREATE TABLE fabricante (
    id_fabricante INTEGER NOT NULL AUTO_INCREMENT,
    telefono VARCHAR(100) NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    pais VARCHAR(100) NOT NULL,
    PRIMARY KEY (id_fabricante)
);

CREATE TABLE vehiculo (
    bastidor VARCHAR(100) NOT NULL,
    modelo VARCHAR(100) NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    matricula VARCHAR(100) NULL,
    id_fabricante INTEGER NOT NULL,
    PRIMARY KEY (bastidor),
    FOREIGN KEY (id_fabricante)
        REFERENCES fabricante (id_fabricante)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT chk_precio_vehiculo CHECK (precio >= 0)
);

CREATE TABLE venta (
    id_venta INTEGER NOT NULL AUTO_INCREMENT,
    hora TIME NOT NULL,
    fecha DATE NOT NULL,
    importe DECIMAL(10,2) NOT NULL,
    dni_empleado VARCHAR(100) NOT NULL,
    dni_cliente VARCHAR(100) NOT NULL,
    bastidor VARCHAR(100) NOT NULL,
    PRIMARY KEY (id_venta),
    FOREIGN KEY (dni_empleado)
        REFERENCES empleado (dni)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (dni_cliente)
        REFERENCES cliente (dni)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (bastidor)
        REFERENCES vehiculo (bastidor)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT chk_importe CHECK (importe >= 0)
);

CREATE TABLE detalle_venta (
    n_linea INTEGER NOT NULL,
    id_venta INTEGER NOT NULL,
    cantidad INTEGER NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    id_extra INTEGER NOT NULL,
    PRIMARY KEY (n_linea, id_venta),
    FOREIGN KEY (id_venta)
        REFERENCES venta (id_venta)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (id_extra)
        REFERENCES extra (id_extra)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT chk_cantidad CHECK (cantidad > 0),
    CONSTRAINT chk_precio_unitario CHECK (precio_unitario >= 0)
);

CREATE TABLE extra_vehiculo (
    id_extra INTEGER NOT NULL,
    bastidor VARCHAR(100) NOT NULL,
    precio_extra DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (id_extra, bastidor),
    FOREIGN KEY (id_extra)
        REFERENCES extra (id_extra)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (bastidor)
        REFERENCES vehiculo (bastidor)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT chk_precio_extra_vehiculo CHECK (precio_extra >= 0)
);

CREATE TABLE factura (
    id_factura INTEGER NOT NULL AUTO_INCREMENT,
    f_emision DATE NOT NULL,
    empresa VARCHAR(100) NULL,
    iva DECIMAL(10,2) NOT NULL,
    id_venta INTEGER NOT NULL UNIQUE,
    PRIMARY KEY (id_factura),
    FOREIGN KEY (id_venta)
        REFERENCES venta (id_venta)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT chk_iva CHECK (iva >= 0)
);

CREATE TABLE nuevo (
    bastidor VARCHAR(100) NOT NULL,
    garantia_meses INTEGER NOT NULL,
    PRIMARY KEY (bastidor),
    FOREIGN KEY (bastidor)
        REFERENCES vehiculo (bastidor)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT chk_garantia CHECK (garantia_meses >= 0)
);

CREATE TABLE segunda_mano (
    bastidor VARCHAR(100) NOT NULL,
    kilometros INTEGER NOT NULL,
    f_primera_matriculacion DATE NOT NULL,
    PRIMARY KEY (bastidor),
    FOREIGN KEY (bastidor)
        REFERENCES vehiculo (bastidor)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT chk_kilometros CHECK (kilometros >= 0)
);

CREATE TABLE telefonos (
    telefono VARCHAR(100) NOT NULL,
    dni VARCHAR(100) NOT NULL,
    PRIMARY KEY (telefono, dni),
    FOREIGN KEY (dni)
        REFERENCES cliente (dni)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

DROP USER IF EXISTS 'usuario_remoto'@'%';
DROP USER IF EXISTS 'administrador'@'localhost';

CREATE USER 'usuario_remoto'@'%'
IDENTIFIED BY 'Remoto123';
GRANT SELECT ON concesionario.* TO 'usuario_remoto'@'%';

CREATE USER 'administrador'@'localhost'
IDENTIFIED BY 'Admin123';
GRANT ALL PRIVILEGES ON concesionario.* TO 'administrador'@'localhost';