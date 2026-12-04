/* SEGURO */
INSERT INTO seguro (codigo, entidad, precio)
VALUES
(1234, 'ABANCA', 700.50),
(0124, 'CAIXABANK', 750.50),
(3333, 'SABADELL', 540.50),
(0000, 'BBVA', 320.50),
(1010, 'ING', 450.50);

/* CLIENTE */
INSERT INTO cliente (nombre, registrado)
VALUES
('Angel', 1),
('Adrián', 1),
('Óscar', 1),
('Jorge', 0),
('David', 1);

/* FRUTA */
INSERT INTO fruta (referencia, calibre, origen, nombre)
VALUES
    (1, 'Mediano', 'España', 'Manzana'),
    (2, 'Grande', 'España', 'Naranja'),
    (3, 'Pequeño', 'Francia', 'Pera'),
    (4, 'Grande', 'Brasil', 'Mango'),
    (5, 'Mediano', 'Costa Rica', 'Piña');

/* PROVEEDOR */
INSERT INTO proveedor (nif, nombre, marca_tipo)
VALUES
    ('B12345674', 'Frutas Galicia', 'Frutigal S.L.'),
    ('A23456783', 'Frutas del Mediterráneo', 'Medifrut S.A.'),
    ('B34567892', 'Distribuciones Atlántico', 'Atlantifrut S.L.'),
    ('B45678901', 'Frutas Tropicales', 'Tropifrut S.L.'),
    ('A56789016', 'Frutas Europa', 'Eurofrut S.A.');

/* FRUTERIA */
INSERT INTO fruteria (calle, ciudad, codigo, nombre)
VALUES
    ('Urzaiz 25', 'Vigo', 1234, 'Frutería El Manzano'),
    ('Peregrina 12', 'Pontevedra', 0124, 'Frutas del Valle'),
    ('Real 34', 'A Coruña', 3333, 'Frutería La Huerta'),
    ('Progreso 18', 'Ourense', 0000, 'Frutas del Miño'),
    ('Príncipe 42', 'Vigo', 1010, 'Frutería El Naranjo');

/* FACTURA */
INSERT INTO factura (codigo, caja, hora, fecha, id_fruteria, id_cliente)
VALUES
    (1, 1, '09:30:00', '2026-12-01', 1, 1),
    (2, 2, '10:45:00', '2026-12-01', 1, 2),
    (1, 1, '11:20:00', '2026-12-02', 2, 3),
    (1, 3, '16:15:00', '2026-12-03', 3, 4),
    (1, 2, '17:50:00', '2026-12-04', 4, 5);

/* FRUTA_FACTURA */
INSERT INTO fruta_factura (codigo, cantidad, referencia)
VALUES
    (1, 5, 1),
    (2, 3, 2),
    (1, 8, 3),
    (1, 2, 4),
    (1, 4, 5);

/* FRUTA_FRUTERIA */
INSERT INTO fruta_fruteria (id_fruteria, referencia)
VALUES
    (1, 1),
    (1, 2),
    (2, 3),
    (3, 4),
    (4, 5);

/* EXOTICA */
INSERT INTO exotica (referencia, registro, certificado)
VALUES
    (4, 12345, 'IMP-2026-001'),
    (5, 67890, 'IMP-2026-002');

/* EUROPEA */
INSERT INTO europea (referencia, empresa)
VALUES
    (3, 'Distribution France S.A.');

/* FRUTA_PROVEEDOR */
INSERT INTO fruta_proveedor (nif, referencia)
VALUES
    ('B12345674', 1),
    ('A23456783', 2),
    ('B34567892', 3),
    ('B45678901', 4),
    ('A56789016', 5);

/* EMPLEADO */
INSERT INTO empleado (sueldo, puesto, nombre, id_fruteria)
VALUES
    (1500.50, 'Dependiente', 'Manuel', 1),
    (1800.00, 'Encargado', 'Pablo', 1),
    (1450.00, 'Cajera', 'Lucía', 2),
    (1600.50, 'Reponedora', 'María', 3),
    (1900.00, 'Encargado', 'Carlos', 4);

/* APELLIDO */
INSERT INTO apellido (id_empleado, apellido)
VALUES
    (1, 'García'),
    (2, 'Fernández'),
    (3, 'Rodríguez'),
    (4, 'González'),
    (5, 'Álvarez');