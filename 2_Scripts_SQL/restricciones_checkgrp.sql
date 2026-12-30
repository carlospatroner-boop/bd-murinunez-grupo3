-- Restricciones Check
BEGIN;

ALTER TABLE public.cliente
    ADD CONSTRAINT ck_cliente_limite CHECK (limite_credito >= 0);

ALTER TABLE public.producto
    ADD CONSTRAINT ck_producto_precio CHECK (precio_venta > 0);

ALTER TABLE public.existencia
    ADD CONSTRAINT ck_existencia_cantidad CHECK (cantidad >= 0),
    ADD CONSTRAINT ck_existencia_stock_minimo CHECK (stock_minimo >= 0);

ALTER TABLE public.venta
    ADD CONSTRAINT ck_venta_forma_pago CHECK (forma_pago IN ('CONTADO', 'CREDITO')),
    ADD CONSTRAINT ck_venta_total CHECK (total >= 0),
    ADD CONSTRAINT ck_venta_saldo CHECK (saldo_pendiente >= 0 AND saldo_pendiente <= total),
    ADD CONSTRAINT ck_venta_contado_sin_saldo CHECK (forma_pago <> 'CONTADO' OR saldo_pendiente = 0);

ALTER TABLE public.detalle_venta
    ADD CONSTRAINT ck_detalle_venta_cantidad CHECK (cantidad > 0),
    ADD CONSTRAINT ck_detalle_venta_precio CHECK (precio_unitario > 0);

ALTER TABLE public.abono
    ADD CONSTRAINT ck_abono_monto CHECK (monto > 0);

ALTER TABLE public.compra
    ADD CONSTRAINT ck_compra_total CHECK (total >= 0);

ALTER TABLE public.detalle_compra
    ADD CONSTRAINT ck_detalle_compra_cantidad CHECK (cantidad > 0),
    ADD CONSTRAINT ck_detalle_compra_costo CHECK (costo_unitario > 0);

ALTER TABLE public.transferencia
    ADD CONSTRAINT ck_transferencia_sucursales CHECK (id_sucursal_origen <> id_sucursal_destino);

ALTER TABLE public.detalle_transferencia
    ADD CONSTRAINT ck_detalle_transferencia_cantidad CHECK (cantidad > 0);

ALTER TABLE public.orden_servicio
    ADD CONSTRAINT ck_orden_servicio_costo CHECK (costo >= 0),
    ADD CONSTRAINT ck_orden_servicio_estado CHECK (estado IN ('PENDIENTE', 'EN PROCESO', 'CERRADA'));

COMMIT;