USE pekes_indumentaria;

-- CREACION DE TRIGGERS

-- CREACION TRIGGER 1 --> actualizar stock automáticamente

DELIMITER //

CREATE TRIGGER actualizar_stock_producto
AFTER INSERT ON detalle_pedido
FOR EACH ROW
BEGIN
UPDATE productos
SET stock = stock - NEW.cantidad
WHERE id_producto = NEW.id_producto;
END //

DELIMITER ;


-- CREACION TRIGGER 2 --> registrar fecha de pago automáticamente

DELIMITER //

CREATE TRIGGER fecha_pago_automatica
BEFORE INSERT ON pagos
FOR EACH ROW
BEGIN
SET NEW.fecha_pago = NOW ();
END //

DELIMITER ;


