USE pekes_indumentaria;

-- Función 1 --> Calcular el total de un pedido

DELIMITER //

CREATE FUNCTION calcular_total_pedido (p_id_pedido INT)
RETURNS DECIMAL (10,2)
DETERMINISTIC
BEGIN
DECLARE total DECIMAL (10,2);
SELECT SUM (cantidad * precio_unitario)
INTO total
FROM detalle_pedido
WHERE id_pedido = p_id_pedido;
RETURN IFNULL (total, 0); 
-- devolver 0 si el pedido no tiene productos
END //

DELIMITER ;

SELECT calcular_total_pedido(1);


-- Función 2 --> Calcular total pagado de un pedido

DELIMITER //

CREATE FUNCTION total_pagado_pedido (p_id_pedido INT)
RETURNS DECIMAL (10,2)
DETERMINISTIC
BEGIN
DECLARE total_pagado DECIMAL (10,2);
SELECT SUM (monto)
INTO total_pagado
FROM pagos
WHERE id_pedido = p_id_pedido;
-- Si no hay pagos, devolver 0
RETURN IFNULL (total_pagado, 0);
END //

DELIMITER ;

SELECT total_pagado_pedido(1);







