-- creacion de la base de datos

CREATE DATABASE IF NOT EXISTS pekes_indumentaria;
USE pekes_indumentaria;

-- creacion de tablas


-- TABLA DE ROLES

CREATE TABLE roles (
id_rol INT AUTO_INCREMENT PRIMARY KEY,
nombre_rol VARCHAR (50) NOT NULL UNIQUE
);


-- TABLA DE USUARIOS

CREATE TABLE usuarios (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    telefono VARCHAR(20),
    id_rol INT NOT NULL,
    FOREIGN KEY (id_rol) REFERENCES roles(id_rol)
);


-- TABLA DE CATEGORIAS

CREATE TABLE categorias (
id_categoria INT AUTO_INCREMENT PRIMARY KEY,
nombre_categoria VARCHAR (50) NOT NULL UNIQUE
);


-- TABLA DE PRODUCTOS

CREATE TABLE productos (
id_producto INT AUTO_INCREMENT PRIMARY KEY,
nombre VARCHAR (100) NOT NULL UNIQUE,
precio DECIMAL (10,2) NOT NULL,
stock INT NOT NULL,
talle VARCHAR (20),
id_categoria INT NOT NULL,
FOREIGN KEY (id_categoria) REFERENCES categorias (id_categoria)
);


-- TABLA DE PEDIDOS

CREATE TABLE pedidos (
id_pedido INT AUTO_INCREMENT PRIMARY KEY,
fecha_pedido DATETIME NOT NULL,
estado VARCHAR (30) NOT NULL,
id_usuario INT NOT NULL,
FOREIGN KEY (id_usuario) REFERENCES usuarios (id_usuario)
);


-- TABLA DE DETALLE DEL PEDIDO

CREATE TABLE detalle_pedido (
id_detalle INT AUTO_INCREMENT PRIMARY KEY,
id_pedido INT NOT NULL,
id_producto INT NOT NULL,
cantidad INT NOT NULL,
talle INT NOT NULL,
precio_unitario DECIMAL (10,2) NOT NULL,
FOREIGN KEY (id_pedido) REFERENCES pedidos (id_pedido),
FOREIGN KEY (id_producto) REFERENCES productos (id_producto)
);


-- TABLA DE METODOS DE PAGO

CREATE TABLE metodos_pago (
id_metodo_pago INT AUTO_INCREMENT PRIMARY KEY,
descripcion VARCHAR (50) NOT NULL
);


-- TABLA DE PAGOS

CREATE TABLE pagos (
    id_pago INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT NOT NULL,
    id_metodo_pago INT NOT NULL,
    monto DECIMAL(10,2) NOT NULL,
    fecha_pago DATETIME NOT NULL,
    FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido),
    FOREIGN KEY (id_metodo_pago) REFERENCES metodos_pago(id_metodo_pago)
);


ALTER TABLE productos
ADD descripcion TEXT NULL;

SHOW COLUMNS FROM productos;

-- TABLA DE ENVIOS
CREATE TABLE envios (
id_envio INT AUTO_INCREMENT PRIMARY KEY,
id_pedido INT NOT NULL,
direccion VARCHAR (100) NOT NULL,
localidad VARCHAR (50) NOT NULL,
provincia VARCHAR (50) NOT NULL,
fecha_envio DATETIME NOT NULL,
estado_envio VARCHAR (30),
FOREIGN KEY (id_pedido) REFERENCES pedidos (id_pedido)
);


ALTER TABLE detalle_pedido
MODIFY talle VARCHAR(10) NOT NULL;

ALTER TABLE productos
modify descripcion TEXT NULL AFTER nombre;


