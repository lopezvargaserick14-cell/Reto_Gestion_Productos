-- Base de datos para gestionar los productos de la tienda
DROP DATABASE IF EXISTS tienda_productos;
CREATE DATABASE tienda_productos;
USE tienda_productos;

-- Tabla de productos
CREATE TABLE productos (
    id INT AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    precio DECIMAL(10, 2) NOT NULL,
    stock INT NOT NULL,
    CONSTRAINT PK_productos PRIMARY KEY (id)
);

-- 1. Procedimiento para guardar un producto nuevo
DELIMITER //

CREATE PROCEDURE insertar_producto(
    IN p_nombre VARCHAR(100),
    IN p_precio DECIMAL(10, 2),
    IN p_stock INT
)
BEGIN
    INSERT INTO productos (nombre, precio, stock)
    VALUES (p_nombre, p_precio, p_stock);
END //

DELIMITER ;

-- 2. Procedimiento para cambiar el precio de un producto por su id
DELIMITER //

CREATE PROCEDURE actualizar_precio_producto(
    IN p_id INT,
    IN p_nuevo_precio DECIMAL(10, 2)
)
BEGIN
    UPDATE productos
    SET precio = p_nuevo_precio
    WHERE id = p_id;
END //

DELIMITER ;

-- 3. Procedimiento para ver los productos con stock menor al numero que le pasemos
DELIMITER //

CREATE PROCEDURE productos_bajo_stock(
    IN p_stock_minimo INT
)
BEGIN
    SELECT id, nombre, precio, stock
    FROM productos
    WHERE stock < p_stock_minimo;
END //

DELIMITER ;

-- Pruebas con CALL

CALL insertar_producto('Teclado Mecanico', 180000.00, 15);
CALL insertar_producto('Mouse Inalambrico', 75000.00, 4);
CALL insertar_producto('Monitor 24 pulgadas', 650000.00, 2);
CALL insertar_producto('Audifonos USB', 95000.00, 8);

-- Le subimos el precio al mouse (id 2)
CALL actualizar_precio_producto(2, 82000.00);

-- Miramos que productos tienen menos de 10 en stock
CALL productos_bajo_stock(10);
