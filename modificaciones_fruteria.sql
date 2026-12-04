/* Modificar el precio de un seguro */
UPDATE seguro
SET precio = 800.50
WHERE codigo = 1234;

/* Cambiar el estado de un cliente */
UPDATE cliente
SET registrado = 1
WHERE id_cliente = 4;

/* Modificar el sueldo de un empleado */
UPDATE empleado
SET sueldo = 2000.00
WHERE id_empleado = 2;

/* Cambiar el calibre de una fruta */
UPDATE fruta
SET calibre = '70-75 mm'
WHERE referencia = 1;

/* Cambiar la calle de una frutería */
UPDATE fruteria
SET calle = 'Gran Vía 30'
WHERE id_fruteria = 1;