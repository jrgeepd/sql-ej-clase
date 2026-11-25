DROP DATABASE IF EXISTS equipo_de_investigacion;

CREATE DATABASE equipo_de_investigacion;

USE equipo_de_investigacion;

CREATE TABLE
    investigador (
        id_investigador INTEGER NOT NULL AUTO_INCREMENT,
        nombre VARCHAR(100) NOT NULL,
        fecha_contratacion DATE NOT NULL,
        PRIMARY KEY (id_investigador)
    );

CREATE TABLE
    junior (
        id_junior INTEGER NOT NULL,
        PRIMARY KEY (id_junior),
        FOREIGN KEY (id_junior)
            REFERENCES investigador (id_investigador)
            ON UPDATE CASCADE
            ON DELETE CASCADE
    );

CREATE TABLE
    proyecto (
        id_proyecto INTEGER NOT NULL AUTO_INCREMENT,
        titulo VARCHAR(100) NOT NULL,
        objetivo VARCHAR(100) NOT NULL,
        fecha_inicio DATE NOT NULL,
        fecha_final DATE NOT NULL,
        presupuesto DECIMAL NOT NULL,
        PRIMARY KEY (id_proyecto)
    );

CREATE TABLE
    senior (
        id_senior INTEGER NOT NULL,
        campo_de_especializacion VARCHAR(100) NOT NULL,
        id_proyecto INTEGER NOT NULL,
        PRIMARY KEY (id_senior),
        FOREIGN KEY (id_senior)
            REFERENCES investigador (id_investigador)
            ON UPDATE CASCADE
            ON DELETE CASCADE,
        FOREIGN KEY (id_proyecto)
            REFERENCES proyecto (id_proyecto)
            ON UPDATE CASCADE
            ON DELETE CASCADE
    );

CREATE TABLE
    becado (
        id_becado INTEGER NOT NULL,
        entidad VARCHAR(100) NOT NULL,
        num_beca INTEGER NOT NULL,
        id_senior INTEGER NOT NULL,
        PRIMARY KEY (id_becado),
        FOREIGN KEY (id_becado)
            REFERENCES investigador (id_investigador)
            ON UPDATE CASCADE
            ON DELETE CASCADE,
        FOREIGN KEY (id_senior)
            REFERENCES senior (id_senior)
            ON UPDATE CASCADE
            ON DELETE CASCADE
    );

CREATE TABLE
    apellido (
        id_investigador INTEGER NOT NULL,
        apellido VARCHAR(200) NOT NULL,
        PRIMARY KEY (id_investigador, apellido),
        FOREIGN KEY (id_investigador)
            REFERENCES investigador (id_investigador)
            ON UPDATE CASCADE
            ON DELETE CASCADE
    );

CREATE TABLE
    curso (
        id_curso INTEGER NOT NULL AUTO_INCREMENT,
        nombre VARCHAR(100) NOT NULL,
        especializacion VARCHAR(100) NOT NULL,
        PRIMARY KEY (id_curso)
    );

CREATE TABLE
    curso_junior (
        id_curso INTEGER NOT NULL,
        id_junior INTEGER NOT NULL,
        PRIMARY KEY (id_curso, id_junior),
        FOREIGN KEY (id_curso)
            REFERENCES curso (id_curso)
            ON UPDATE CASCADE
            ON DELETE CASCADE,
        FOREIGN KEY (id_junior)
            REFERENCES junior (id_junior)
            ON UPDATE CASCADE
            ON DELETE CASCADE
    );

CREATE TABLE
    recurso (
        id_recurso INTEGER NOT NULL AUTO_INCREMENT,
        nombre VARCHAR(100) NOT NULL,
        tipo VARCHAR(100) NOT NULL,
        coste DECIMAL NOT NULL,
        proveedor VARCHAR(100) NOT NULL,
        PRIMARY KEY (id_recurso)
    );

CREATE TABLE
    proyecto_recurso (
        id_proyecto INTEGER NOT NULL,
        id_recurso INTEGER NOT NULL,
        PRIMARY KEY (id_proyecto, id_recurso),
        FOREIGN KEY (id_recurso)
            REFERENCES recurso (id_recurso)
            ON UPDATE CASCADE
            ON DELETE CASCADE,
        FOREIGN KEY (id_proyecto)
            REFERENCES proyecto (id_proyecto)
            ON UPDATE CASCADE
            ON DELETE CASCADE
    );

CREATE TABLE
    articulo (
        doi VARCHAR(100) NOT NULL,
        titulo VARCHAR(100) NOT NULL,
        fecha DATE NULL,
        revista VARCHAR(100) NULL,
        id_proyecto INTEGER NOT NULL,
        PRIMARY KEY (doi),
        FOREIGN KEY (id_proyecto)
            REFERENCES proyecto (id_proyecto)
            ON UPDATE CASCADE
            ON DELETE CASCADE
    );

CREATE TABLE
    investigador_articulo (
        id_investigador INTEGER NOT NULL,
        doi VARCHAR(100) NOT NULL,
        PRIMARY KEY (id_investigador, doi),
        FOREIGN KEY (id_investigador)
            REFERENCES investigador (id_investigador)
            ON UPDATE CASCADE
            ON DELETE CASCADE,
        FOREIGN KEY (doi)
            REFERENCES articulo (doi)
            ON UPDATE CASCADE
            ON DELETE CASCADE
    );

CREATE TABLE
    proyecto_investigador (
        id_proyecto INTEGER NOT NULL,
        id_investigador INTEGER NOT NULL,
        PRIMARY KEY (id_proyecto, id_investigador),
        FOREIGN KEY (id_proyecto)
            REFERENCES proyecto (id_proyecto)
            ON UPDATE CASCADE
            ON DELETE CASCADE,
        FOREIGN KEY (id_investigador)
            REFERENCES investigador (id_investigador)
            ON UPDATE CASCADE
            ON DELETE CASCADE
    );