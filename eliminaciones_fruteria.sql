/* Eliminar un apellido */
DELETE FROM apellido
WHERE id_empleado = 5;

/* Eliminar una relación entre fruta y proveedor */
DELETE FROM fruta_proveedor
WHERE nif = 'B12345674' AND referencia = 1;

/* Eliminar una fruta de una factura */
DELETE FROM fruta_factura
WHERE codigo = 2 AND referencia = 2;

/* Eliminar una relación entre fruta y frutería */
DELETE FROM fruta_fruteria
WHERE id_fruteria = 4 AND referencia = 5;

/* Eliminar un empleado */
DELETE FROM empleado
WHERE id_empleado = 3;