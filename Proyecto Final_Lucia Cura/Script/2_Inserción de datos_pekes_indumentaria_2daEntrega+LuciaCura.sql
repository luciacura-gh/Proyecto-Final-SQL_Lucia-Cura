USE pekes_indumentaria;

-- INSERCION DE DATOS EN LAS TABLAS

-- TABLA roles
INSERT INTO roles (nombre_rol)
VALUES
('cliente'),
('administrador'),
('vendedor'),
('logistica');

SELECT *FROM roles;


-- TABLA categorias
INSERT INTO categorias (nombre_categoria)
VALUES
('Remeras'),
('Buzos'),
('Camperas'),
('Accesorios'),
('Pantalones'),
('Faldas'),
('Shorts'),
('Vestidos');

SELECT * FROM categorias;


-- TABLA productos
INSERT INTO productos (nombre, descripcion, precio, stock, talle, id_categoria)
VALUES
('Remeras unisex', '100% algodon', 25000, 25, '4 - 2XL', 1),
('Buzos canguro', 'frisa', 35000, 20, '4 - 2XL', 2),
('Camperas canguro', 'frisa', 40000, 15, '4 - 2XL', 3),
('Capucha', 'polar', 20000, 18, 'Small - Medium - Big', 4),
('Bufanda', 'polar', 15000, 15, 'Small - Medium - Big', 4),
('Leggins', 'suplex', 25000, 20, '4 - XL', 5),
('Jogger', 'friza', 30000, 20, '4 - XL', 5),
('Falda Volados', 'poliester', 20000, 15, '4 - XL', 6),
('Short Jogger', 'friza', 25000, 25, '4 - XL', 7),
('Bikers', 'suplex', 20000, 20, '4 - XL', 7),
('Vestidos basico', 'modal estampado', 25000, 20, '4 - XL', 8);

SELECT * FROM productos;


-- TABLA usuarios
INSERT INTO usuarios (nombre, email, telefono, id_rol)
VALUES
('Juan Perez', 'juan@gmail.com', '1123456789', 27),
('Maria Lopez', 'maria@gmail.com', '1134567890', 27),
('Lucas Gomez', 'lucas@gmail.com', '1145678901', 27),
('Ana Torres', 'ana@gmail.com', '1156789012', 27),
('Sofia Martinez', 'sofia@gmail.com', '1167890123', 27),
('Diego Fernandez', 'diego@gmail.com', '1175555555', 27),
('Valentina Ruiz', 'valentina@gmail.com', '1176666666', 27),
('Camila Sanchez', 'camila@gmail.com', '1177777777', 27),
('Admin Pekes', 'admin@pekes.empretienda.com.ar', '1100000000', 28),
('Vendedor 1', 'vendedor1@pekes.empretienda.com.ar', '1191111111', 29),
('Vendedor 2', 'vendedor2@pekes.empretienda.com.ar', '1192222222', 29),
('Logistica 1', 'logistica1@pekes.empretienda.com.ar', '1193333333', 30),
('Logistica 2', 'logistica2@pekes.empretienda.com.ar', '1194444444', 30);

SELECT *FROM usuarios;


-- TABLA metodos_pago
INSERT INTO metodos_pago (descripcion)
VALUES
('Tarjeta de credito'),
('Tarjeta de debito'),
('Transferencia bancaria'),
('Mercado Pago'),
('Efectivo');

SELECT *FROM metodos_pago;

SELECT id_usuario, nombre FROM usuarios;


-- TABLA pedidos
INSERT INTO pedidos (fecha_pedido, estado, id_usuario)
VALUES
('2026-03-01 10:15:00', 'entregado', 1),
('2026-03-02 12:30:00', 'enviado', 2),
('2026-03-03 14:45:00', 'pagado', 3),
('2026-03-04 16:00:00', 'pendiente', 4),
('2026-03-05 18:20:00', 'cancelado', 5),
('2026-03-06 11:10:00', 'entregado', 6),
('2026-03-07 13:25:00', 'enviado', 7),
('2026-03-08 15:40:00', 'pagado', 8),
('2026-03-09 17:55:00', 'pendiente', 1),
('2026-03-10 19:00:00', 'entregado', 5);

SELECT *FROM pedidos;
SELECT *FROM productos;


-- TABLA detalle_pedido
INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, talle, precio_unitario)
VALUES

-- Pedido 1
(1, 12, 2, '6', 25000),
(1, 13, 1, '8', 35000),

-- Pedido 2
(2, 14, 1, '10', 40000),

-- Pedido 3
(3, 12, 1, 'M', 25000),
(3, 15, 1, 'L', 20000),

-- Pedido 4
(4, 17, 1, '6', 25000),

-- Pedido 5 (cancelado)
(5, 18, 1, '8', 30000),

-- Pedido 6
(6, 19, 2, '10', 20000),

-- Pedido 7
(7, 20, 1, 'M', 25000),

-- Pedido 8
(8, 21, 1, 'L', 20000),

-- Pedido 9
(9, 22, 2, 'S', 25000),

-- Pedido 10
(10, 16, 1, 'M', 15000);

SELECT *FROM detalle_pedido;

SELECT *FROM metodos_pago;


-- TABLA pagos
INSERT INTO pagos (id_pedido, id_metodo_pago, monto, fecha_pago)
VALUES
(1, 1, 85000, '2026-03-01 11:00:00'),
(2, 2, 40000, '2026-03-02 13:00:00'),
(3, 4, 45000, '2026-03-03 15:30:00'),
(4, 4, 25000, '2026-03-04 17:00:00'),
-- El pedido 5 es cancelado --> no se incluye
(6, 1, 40000, '2026-03-06 12:00:00'),
(7, 2, 25000, '2026-03-07 14:00:00'),
(8, 3, 20000, '2026-03-08 16:00:00'),
(9, 4, 50000, '2026-03-09 18:30:00'),
(10, 1, 15000, '2026-03-10 20:00:00');

SELECT *FROM pagos;


-- TABLA envios
INSERT INTO envios (id_pedido, direccion, localidad, provincia, fecha_envio, estado_envio)
VALUES
(1, 'Av. Lionel Messi 123', 'Buenos Aires', 'Buenos Aires', '2026-03-02 09:00:00', 'entregado'),
(2, 'Calle Jualian Alvarez 456', 'CABA', 'Buenos Aires', '2026-03-03 10:00:00', 'enviado'),
(3, 'Emiliano Martinez 789', 'Rosario', 'Santa Fe', '2026-03-04 11:00:00', 'en camino'),
(4, 'Enzo Fernandez 321', 'Cordoba', 'Cordoba', '2026-03-05 10:00:00', 'pendiente'),
-- El pedido 5 es cancelado --> no se incluye
(6, 'Rodrigo De Paul 654', 'Mendoza', 'Mendoza', '2026-03-07 09:30:00', 'entregado'),
(7, 'Cuti Romero 987', 'La Plata', 'Buenos Aires', '2026-03-08 10:30:00', 'enviado'),
(8, 'Leandro Paredes 159', 'Mar del Plata', 'Buenos Aires', '2026-03-09 11:30:00', 'en camino'),
(9, 'Nicolas Otamendi 753', 'Salta', 'Salta', '2026-03-10 12:00:00', 'pendiente'),
(10, 'Angel Di María 852', 'Neuquen', 'Neuquen', '2026-03-11 12:00:00', 'entregado');

SELECT *FROM envios;



