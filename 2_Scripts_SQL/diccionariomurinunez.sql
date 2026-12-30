-- Diccionario 

BEGIN;

COMMENT ON TABLE rol IS 'Roles que definen las funciones a las que accede cada usuario';
COMMENT ON COLUMN rol.id_rol IS 'Identificador del rol';
COMMENT ON COLUMN rol.nombre IS 'Nombre del rol';
COMMENT ON COLUMN rol.descripcion IS 'Funciones que puede realizar el rol';

COMMENT ON TABLE sucursal IS 'Locales de la empresa, la matriz y la sucursal';
COMMENT ON COLUMN sucursal.id_sucursal IS 'Identificador de la sucursal';
COMMENT ON COLUMN sucursal.codigo IS 'Código interno de la sucursal';
COMMENT ON COLUMN sucursal.nombre IS 'Nombre del local';
COMMENT ON COLUMN sucursal.direccion IS 'Dirección del local';

COMMENT ON TABLE categoria IS 'Categorías en las que se agrupan los productos';
COMMENT ON COLUMN categoria.id_categoria IS 'Identificador de la categoría';
COMMENT ON COLUMN categoria.nombre IS 'Nombre de la categoría';
COMMENT ON COLUMN categoria.descripcion IS 'Detalle de los productos que incluye';

COMMENT ON TABLE proveedor IS 'Empresas que abastecen de mercadería al negocio';
COMMENT ON COLUMN proveedor.id_proveedor IS 'Identificador del proveedor';
COMMENT ON COLUMN proveedor.ruc IS 'RUC del proveedor';
COMMENT ON COLUMN proveedor.razon_social IS 'Nombre legal del proveedor';
COMMENT ON COLUMN proveedor.telefono IS 'Teléfono de contacto';

COMMENT ON TABLE cliente IS 'Personas o empresas que compran productos o usan el taller';
COMMENT ON COLUMN cliente.id_cliente IS 'Identificador del cliente';
COMMENT ON COLUMN cliente.cedula_ruc IS 'Cédula o RUC del cliente';
COMMENT ON COLUMN cliente.nombre IS 'Nombre completo o razón social';
COMMENT ON COLUMN cliente.telefono IS 'Teléfono de contacto';
COMMENT ON COLUMN cliente.limite_credito IS 'Monto máximo que se le puede vender a crédito';

COMMENT ON TABLE usuario IS 'Empleados que ingresan al sistema';
COMMENT ON COLUMN usuario.id_usuario IS 'Identificador del usuario';
COMMENT ON COLUMN usuario.cedula IS 'Cédula del empleado';
COMMENT ON COLUMN usuario.nombre IS 'Nombre completo del empleado';
COMMENT ON COLUMN usuario.contrasena IS 'Hash de la contraseña de acceso';
COMMENT ON COLUMN usuario.activo IS 'Indica si el usuario puede ingresar al sistema';
COMMENT ON COLUMN usuario.id_rol IS 'Rol asignado al usuario';
COMMENT ON COLUMN usuario.id_sucursal IS 'Sucursal donde labora el usuario';

COMMENT ON TABLE producto IS 'Llantas, baterías y repuestos que vende el negocio';
COMMENT ON COLUMN producto.id_producto IS 'Identificador del producto';
COMMENT ON COLUMN producto.codigo IS 'Código interno del producto';
COMMENT ON COLUMN producto.descripcion IS 'Nombre y características del producto';
COMMENT ON COLUMN producto.precio_venta IS 'Precio de venta actual';
COMMENT ON COLUMN producto.id_categoria IS 'Categoría a la que pertenece el producto';

COMMENT ON TABLE existencia IS 'Stock de cada producto en cada sucursal';
COMMENT ON COLUMN existencia.id_existencia IS 'Identificador del registro de stock';
COMMENT ON COLUMN existencia.cantidad IS 'Unidades disponibles en la sucursal';
COMMENT ON COLUMN existencia.stock_minimo IS 'Cantidad mínima antes de reponer el producto';
COMMENT ON COLUMN existencia.id_sucursal IS 'Sucursal donde está el producto';
COMMENT ON COLUMN existencia.id_producto IS 'Producto al que corresponde el stock';

COMMENT ON TABLE vehiculo IS 'Vehículos de los clientes que se atienden en el taller';
COMMENT ON COLUMN vehiculo.id_vehiculo IS 'Identificador del vehículo';
COMMENT ON COLUMN vehiculo.placa IS 'Placa del vehículo';
COMMENT ON COLUMN vehiculo.marca IS 'Marca del vehículo';
COMMENT ON COLUMN vehiculo.modelo IS 'Modelo del vehículo';
COMMENT ON COLUMN vehiculo.id_cliente IS 'Cliente dueño del vehículo';

COMMENT ON TABLE venta IS 'Ventas al contado y a crédito';
COMMENT ON COLUMN venta.id_venta IS 'Identificador de la venta';
COMMENT ON COLUMN venta.numero IS 'Número de la venta';
COMMENT ON COLUMN venta.fecha IS 'Fecha y hora de la venta';
COMMENT ON COLUMN venta.forma_pago IS 'Forma de pago, CONTADO o CREDITO';
COMMENT ON COLUMN venta.total IS 'Valor total de la venta';
COMMENT ON COLUMN venta.saldo_pendiente IS 'Valor que el cliente todavía debe';
COMMENT ON COLUMN venta.id_cliente IS 'Cliente que realiza la compra';
COMMENT ON COLUMN venta.id_usuario IS 'Vendedor que registra la venta';
COMMENT ON COLUMN venta.id_sucursal IS 'Sucursal donde se realiza la venta';

COMMENT ON TABLE detalle_venta IS 'Productos incluidos en cada venta';
COMMENT ON COLUMN detalle_venta.id_detalle_venta IS 'Identificador del detalle';
COMMENT ON COLUMN detalle_venta.cantidad IS 'Unidades vendidas';
COMMENT ON COLUMN detalle_venta.precio_unitario IS 'Precio del producto al momento de la venta';
COMMENT ON COLUMN detalle_venta.id_venta IS 'Venta a la que pertenece el detalle';
COMMENT ON COLUMN detalle_venta.id_producto IS 'Producto vendido';

COMMENT ON TABLE abono IS 'Pagos que hacen los clientes a sus ventas a crédito';
COMMENT ON COLUMN abono.id_abono IS 'Identificador del abono';
COMMENT ON COLUMN abono.fecha IS 'Fecha y hora del abono';
COMMENT ON COLUMN abono.monto IS 'Valor pagado por el cliente';
COMMENT ON COLUMN abono.id_venta IS 'Venta a crédito a la que se abona';
COMMENT ON COLUMN abono.id_usuario IS 'Usuario que cobra el abono';

COMMENT ON TABLE compra IS 'Compras de mercadería a los proveedores';
COMMENT ON COLUMN compra.id_compra IS 'Identificador de la compra';
COMMENT ON COLUMN compra.numero IS 'Número de la compra';
COMMENT ON COLUMN compra.fecha IS 'Fecha y hora de la compra';
COMMENT ON COLUMN compra.total IS 'Valor total de la compra';
COMMENT ON COLUMN compra.id_proveedor IS 'Proveedor que entrega la mercadería';
COMMENT ON COLUMN compra.id_usuario IS 'Bodeguero que registra la compra';
COMMENT ON COLUMN compra.id_sucursal IS 'Sucursal que recibe la mercadería';

COMMENT ON TABLE detalle_compra IS 'Productos incluidos en cada compra';
COMMENT ON COLUMN detalle_compra.id_detalle_compra IS 'Identificador del detalle';
COMMENT ON COLUMN detalle_compra.cantidad IS 'Unidades compradas';
COMMENT ON COLUMN detalle_compra.costo_unitario IS 'Costo de cada unidad al momento de la compra';
COMMENT ON COLUMN detalle_compra.id_compra IS 'Compra a la que pertenece el detalle';
COMMENT ON COLUMN detalle_compra.id_producto IS 'Producto comprado';

COMMENT ON TABLE transferencia IS 'Envíos de stock entre sucursales';
COMMENT ON COLUMN transferencia.id_transferencia IS 'Identificador de la transferencia';
COMMENT ON COLUMN transferencia.numero IS 'Número de la transferencia';
COMMENT ON COLUMN transferencia.fecha IS 'Fecha y hora de la transferencia';
COMMENT ON COLUMN transferencia.id_sucursal_origen IS 'Sucursal de donde sale la mercadería';
COMMENT ON COLUMN transferencia.id_sucursal_destino IS 'Sucursal que recibe la mercadería';
COMMENT ON COLUMN transferencia.id_usuario IS 'Bodeguero que realiza la transferencia';

COMMENT ON TABLE detalle_transferencia IS 'Productos incluidos en cada transferencia';
COMMENT ON COLUMN detalle_transferencia.id_detalle_transferencia IS 'Identificador del detalle';
COMMENT ON COLUMN detalle_transferencia.cantidad IS 'Unidades transferidas';
COMMENT ON COLUMN detalle_transferencia.id_transferencia IS 'Transferencia a la que pertenece el detalle';
COMMENT ON COLUMN detalle_transferencia.id_producto IS 'Producto transferido';

COMMENT ON TABLE orden_servicio IS 'Trabajos realizados en el taller';
COMMENT ON COLUMN orden_servicio.id_orden_servicio IS 'Identificador de la orden';
COMMENT ON COLUMN orden_servicio.numero IS 'Número de la orden';
COMMENT ON COLUMN orden_servicio.fecha IS 'Fecha y hora de la orden';
COMMENT ON COLUMN orden_servicio.tipo_servicio IS 'Trabajo realizado en el vehículo';
COMMENT ON COLUMN orden_servicio.costo IS 'Valor cobrado por el servicio';
COMMENT ON COLUMN orden_servicio.estado IS 'Estado de la orden, PENDIENTE, EN PROCESO o CERRADA';
COMMENT ON COLUMN orden_servicio.id_vehiculo IS 'Vehículo atendido';
COMMENT ON COLUMN orden_servicio.id_usuario IS 'Técnico que atiende la orden';
COMMENT ON COLUMN orden_servicio.id_sucursal IS 'Sucursal donde se presta el servicio';

COMMIT;

--Consulta que muestra el diccionario de datos
SELECT
    c.table_name AS tabla,
    c.ordinal_position AS posicion,
    c.column_name AS atributo,
    c.data_type AS tipo_dato,
    c.character_maximum_length AS longitud,
    c.numeric_precision AS precision,
    c.numeric_scale AS escala,
    c.is_nullable AS permite_nulos,
    c.column_default AS valor_predeterminado,

    (SELECT STRING_AGG(DISTINCT
                CASE k.contype
                    WHEN 'p' THEN 'PK'
                    WHEN 'f' THEN 'FK (' || k.confrelid::regclass || ')'
                    WHEN 'u' THEN 'UNIQUE'
                    WHEN 'c' THEN 'CHECK'
                END, ', ')
     FROM pg_constraint k
     WHERE k.conrelid = t.oid
       AND k.contype IN ('p', 'f', 'u', 'c')
       AND a.attnum = ANY (k.conkey)
    ) AS restricciones,

    COL_DESCRIPTION(
        t.oid,
        a.attnum
    ) AS descripcion

FROM information_schema.columns c

INNER JOIN pg_namespace n
    ON n.nspname = c.table_schema

INNER JOIN pg_class t
    ON t.relname = c.table_name
    AND t.relnamespace = n.oid

INNER JOIN pg_attribute a
    ON a.attrelid = t.oid
    AND a.attname = c.column_name

WHERE c.table_schema = 'public'
    AND t.relkind IN ('r', 'p')

ORDER BY
    c.table_name,
    c.ordinal_position;
