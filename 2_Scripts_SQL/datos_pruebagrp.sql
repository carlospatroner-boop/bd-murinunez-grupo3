-- Datos de prueba
BEGIN;

INSERT INTO rol (nombre, descripcion) VALUES
('Administrador', 'Gestiona usuarios, productos, proveedores y reportes'),
('Vendedor', 'Registra clientes, ventas y abonos'),
('Bodeguero', 'Registra compras y transferencias de stock'),
('Técnico de taller', 'Registra las órdenes de servicio');

INSERT INTO sucursal (codigo, nombre, direccion) VALUES
('MAT01', 'Matriz Quevedo', 'Av. Principal y Calle Primera'),
('SUC01', 'Sucursal Quevedo', 'Av. Secundaria y Calle Quinta');

INSERT INTO categoria (nombre, descripcion) VALUES
('Llantas', 'Llantas para vehículos livianos'),
('Baterías', 'Baterías de 12 voltios'),
('Repuestos', 'Filtros, frenos y otros repuestos');

INSERT INTO proveedor (ruc, razon_social, telefono) VALUES
('1200000101001', 'Distribuidora de Llantas Prueba S.A.', '0900000101'),
('1200000102001', 'Baterías Prueba Cía. Ltda.', '0900000102'),
('1200000103001', 'Repuestos Prueba S.A.', NULL);

INSERT INTO cliente (cedula_ruc, nombre, telefono, limite_credito) VALUES
('1200000011', 'Cliente Uno', '0900000011', 0),
('1200000012', 'Cliente Dos', '0900000012', 500),
('1200000013', 'Cliente Tres', NULL, 0),
('1200000014', 'Cliente Cuatro', '0900000014', 300);

INSERT INTO usuario (cedula, nombre, contrasena, activo, id_rol, id_sucursal) VALUES
('1200000001', 'Usuario Administrador', encode(sha256('Admin2026'), 'hex'), TRUE, 1, 1),
('1200000002', 'Vendedor Matriz', encode(sha256('Venta2026'), 'hex'), TRUE, 2, 1),
('1200000003', 'Vendedor Sucursal', encode(sha256('Venta2027'), 'hex'), TRUE, 2, 2),
('1200000004', 'Bodeguero Matriz', encode(sha256('Bodega2026'), 'hex'), TRUE, 3, 1),
('1200000005', 'Técnico Matriz', encode(sha256('Taller2026'), 'hex'), TRUE, 4, 1),
('1200000006', 'Bodeguero Sucursal', encode(sha256('Bodega2027'), 'hex'), TRUE, 3, 2);

INSERT INTO producto (codigo, descripcion, precio_venta, id_categoria) VALUES
('LLA-001', 'Llanta 185/65 R15', 85.00, 1),
('LLA-002', 'Llanta 205/55 R16', 98.50, 1),
('BAT-001', 'Batería 12V 60Ah', 110.00, 2),
('BAT-002', 'Batería 12V 75Ah', 135.00, 2),
('REP-001', 'Filtro de aceite', 8.50, 3),
('REP-002', 'Juego de pastillas de freno', 32.00, 3);

INSERT INTO vehiculo (placa, marca, modelo, id_cliente) VALUES
('AAA-0001', 'Chevrolet', 'Aveo', 1),
('AAA-0002', 'Toyota', 'Hilux', 2),
('AAA-0003', 'Kia', 'Rio', 3);

INSERT INTO compra (numero, fecha, total, id_proveedor, id_usuario, id_sucursal) VALUES
('COM-0001', '2026-12-01 09:00', 2128.00, 1, 4, 1),
('COM-0002', '2026-12-02 10:30', 1426.00, 2, 4, 1),
('COM-0003', '2026-12-03 11:00', 471.00, 3, 6, 2);

INSERT INTO detalle_compra (cantidad, costo_unitario, id_compra, id_producto) VALUES
(20, 62.00, 1, 1),
(12, 74.00, 1, 2),
(10, 82.00, 2, 3),
(6, 101.00, 2, 4),
(30, 5.20, 3, 5),
(15, 21.00, 3, 6);

INSERT INTO transferencia (numero, fecha, id_sucursal_origen, id_sucursal_destino, id_usuario) VALUES
('TRA-0001', '2026-12-05 08:30', 1, 2, 4),
('TRA-0002', '2026-12-06 15:00', 2, 1, 6);

INSERT INTO detalle_transferencia (cantidad, id_transferencia, id_producto) VALUES
(6, 1, 1),
(3, 1, 3),
(10, 2, 5),
(5, 2, 6);

INSERT INTO venta (numero, fecha, forma_pago, total, saldo_pendiente, id_cliente, id_usuario, id_sucursal) VALUES
('VEN-0001', '2026-12-10 09:15', 'CONTADO', 170.00, 0.00, 1, 2, 1),
('VEN-0002', '2026-12-11 10:40', 'CREDITO', 394.00, 200.00, 2, 2, 1),
('VEN-0003', '2026-12-12 14:20', 'CONTADO', 118.50, 0.00, 3, 3, 2),
('VEN-0004', '2026-12-13 16:05', 'CREDITO', 64.00, 64.00, 4, 3, 2);

INSERT INTO detalle_venta (cantidad, precio_unitario, id_venta, id_producto) VALUES
(2, 85.00, 1, 1),
(4, 98.50, 2, 2),
(1, 110.00, 3, 3),
(1, 8.50, 3, 5),
(2, 32.00, 4, 6);

INSERT INTO abono (fecha, monto, id_venta, id_usuario) VALUES
('2026-12-18 09:00', 100.00, 2, 2),
('2026-12-22 11:30', 94.00, 2, 2);

-- Stock que queda después de las compras, transferencias y ventas anteriores
INSERT INTO existencia (cantidad, stock_minimo, id_sucursal, id_producto) VALUES
(12, 4, 1, 1),
(8, 4, 1, 2),
(7, 2, 1, 3),
(6, 2, 1, 4),
(10, 5, 1, 5),
(5, 3, 1, 6),
(6, 4, 2, 1),
(0, 4, 2, 2),
(2, 2, 2, 3),
(0, 2, 2, 4),
(19, 5, 2, 5),
(8, 3, 2, 6);

INSERT INTO orden_servicio (numero, fecha, tipo_servicio, costo, estado, id_vehiculo, id_usuario, id_sucursal) VALUES
('ORD-0001', '2026-12-10 09:45', 'Montaje de llantas', 10.00, 'CERRADA', 1, 5, 1),
('ORD-0002', '2026-12-11 11:15', 'Montaje de llantas', 20.00, 'CERRADA', 2, 5, 1),
('ORD-0003', '2026-12-28 15:30', 'Revisión de batería', 5.00, 'EN PROCESO', 3, 5, 1);

COMMIT;
