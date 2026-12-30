BEGIN;
-- Prueba 1. Registrar una venta
INSERT INTO venta (numero, fecha, forma_pago, total, saldo_pendiente, id_cliente, id_usuario, id_sucursal)
VALUES ('VEN-0005', '2026-12-29 10:00', 'CONTADO', 135.00, 0.00, 3, 2, 1);

INSERT INTO detalle_venta (cantidad, precio_unitario, id_venta, id_producto)
VALUES (1, 135.00, (SELECT id_venta FROM venta WHERE numero = 'VEN-0005'), 4);

UPDATE existencia SET cantidad = cantidad - 1
WHERE id_sucursal = 1 AND id_producto = 4;

COMMIT;

SELECT v.numero, c.nombre AS cliente, p.descripcion AS producto,
       d.cantidad, v.total, e.cantidad AS stock_actual
FROM venta v
JOIN cliente c ON c.id_cliente = v.id_cliente
JOIN detalle_venta d ON d.id_venta = v.id_venta
JOIN producto p ON p.id_producto = d.id_producto
JOIN existencia e ON e.id_producto = p.id_producto AND e.id_sucursal = v.id_sucursal
WHERE v.numero = 'VEN-0005';


-- Prueba 2. Registrar un abono


BEGIN;

INSERT INTO abono (fecha, monto, id_venta, id_usuario)
VALUES ('2026-12-29 11:00', 40.00, (SELECT id_venta FROM venta WHERE numero = 'VEN-0004'), 3);

UPDATE venta SET saldo_pendiente = saldo_pendiente - 40.00
WHERE numero = 'VEN-0004';

COMMIT;

SELECT v.numero, c.nombre AS cliente, v.total,
       a.monto AS abono, v.saldo_pendiente
FROM venta v
JOIN cliente c ON c.id_cliente = v.id_cliente
JOIN abono a ON a.id_venta = v.id_venta
WHERE v.numero = 'VEN-0004';



-- Prueba 3. Eliminar una categoría sin productos

INSERT INTO categoria (nombre, descripcion)
VALUES ('Accesorios', 'Categoría creada para probar la eliminación');

DELETE FROM categoria
WHERE nombre = 'Accesorios'
RETURNING nombre AS categoria_eliminada, descripcion;


-- Prueba 4. Vender a un cliente que no existe (debe dar error 23503)

INSERT INTO venta (numero, fecha, forma_pago, total, saldo_pendiente, id_cliente, id_usuario, id_sucursal)
VALUES ('VEN-0006', '2026-12-29 12:00', 'CONTADO', 85.00, 0.00, 99, 2, 1);

-- Prueba 5. Eliminar un producto en uso (debe dar error 23503)

DELETE FROM producto WHERE codigo = 'LLA-001';


-- Prueba 6. Registrar una cédula repetida (debe dar error 23505)

INSERT INTO cliente (cedula_ruc, nombre, telefono, limite_credito)
VALUES ('1200000011', 'Cliente Repetido', '0900000099', 100);

-- Prueba 7. Dejar el stock en negativo (debe dar error 23514)

UPDATE existencia SET cantidad = cantidad - 50
WHERE id_sucursal = 1 AND id_producto = 1;

-- Prueba 8. Transferir a la misma sucursal (debe dar error 23514)

INSERT INTO transferencia (numero, fecha, id_sucursal_origen, id_sucursal_destino, id_usuario)
VALUES ('TRA-0003', '2026-12-29 13:00', 1, 1, 4);







