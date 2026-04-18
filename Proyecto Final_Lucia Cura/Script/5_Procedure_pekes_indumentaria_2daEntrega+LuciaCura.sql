USE pekes_indumentaria;

-- CREACION DE PROCEDIMIENTOS

-- CREACION PROCEDIMIENTO 1 --> ver pedidos de un usuario

DELIMITER //

CREATE PROCEDURE pedidos_por_usuario (IN p_id_usuario INT)
BEGIN
SELECT 
id_pedido,
fecha_pedido,
estado
FROM pedidos
WHERE id_usuario = p_id_usuario;
END //

DELIMITER ;

CALL pedidos_por_usuario (1);


-- CREACION PROCEDIMIENTO 2 --> actualizar estado de un pedido

DELIMITER //

CREATE PROCEDURE actualizar_estado_pedido (
IN p_id_pedido INT,
IN p_estado VARCHAR (50)
)
BEGIN
UPDATE pedidos
SET estado = p_estado
WHERE id_pedido = p_id_pedido;
END //

DELIMITER ;

CALL actualizar_estado_pedido (4, 'enviado');

