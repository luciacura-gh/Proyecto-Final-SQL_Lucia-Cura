-- CREACION DE VISTAS

-- VISTA 1: vista_total_pedidos

CREATE VIEW vista_total_pedidos AS 
SELECT
p.id_pedido,
p.fecha_pedido,
p.estado,
p.id_usuario,
SUM(dp.cantidad * dp.precio_unitario) AS total_pedido
FROM pedidos p
JOIN detalle_pedido dp ON p.id_pedido = dp.id_pedido
GROUP BY p.id_pedido;

SELECT *FROM vista_total_pedidos;


-- VISTA 2: vista_pedidos_usuarios

CREATE VIEW vista_pedidos_usuarios AS
SELECT
p.id_pedido,
u.nombre,
u.email,
p.fecha_pedido,
p.estado
FROM pedidos p
JOIN usuarios u ON p.id_usuario = u.id_usuario;

SELECT *FROM vista_pedidos_usuarios;


-- VISTA 3: vista_productos_vendidos

CREATE VIEW vista_productos_vendidos AS 
SELECT
pr.nombre,
SUM(dp.cantidad) AS total_vendido
FROM detalle_pedido dp
JOIN productos pr ON dp.id_producto = pr.id_producto
GROUP BY pr.nombre;

SELECT *FROM vista_productos_vendidos;


