
-- ==========================================
-- 1. SECCIÓN DDL: ESTRUCTURA DE TABLAS
-- ==========================================

-- Crear tabla clientes
CREATE TABLE clientes (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    telefono VARCHAR(20),
    edad INT NOT NULL,
    -- [RESTRICCIÓN CHECK 1]: Valida que el cliente sea mayor de edad
    CONSTRAINT chk_cliente_edad CHECK (edad >= 18)
);

-- Crear tabla productos
CREATE TABLE productos (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    marca VARCHAR(50),
    categoria VARCHAR(50) NOT NULL,
    precio DECIMAL(10, 2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    -- [RESTRICCIÓN CHECK 2]: El precio debe ser mayor a cero y el stock no puede ser negativo
    CONSTRAINT chk_producto_precio_stock CHECK (precio > 0 AND stock >= 0)
);

-- Crear tabla ventas última (depende de clientes y productos)
CREATE TABLE ventas (
    id SERIAL PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,
    fecha_venta TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    -- Definición de Claves Foráneas (FOREIGN KEY)
    CONSTRAINT fk_ventas_cliente FOREIGN KEY (id_cliente) REFERENCES clientes(id),
    CONSTRAINT fk_ventas_producto FOREIGN KEY (id_producto) REFERENCES productos(id),
    
    -- [RESTRICCIÓN CHECK 3]: La cantidad vendida debe ser al menos 1
    CONSTRAINT chk_ventas_cantidad CHECK (cantidad > 0)
);


-- ==========================================
-- 2. SECCIÓN DML: CARGA INICIAL DE DATOS
-- ==========================================

-- Iniciamos la transacción explícita de carga segura
BEGIN;

-- Insertar 5 registros en clientes
INSERT INTO clientes (nombre, email, telefono, edad) VALUES
('Carlos Perez', 'carlos.perez@email.com', '1122334455', 28),
('Maria Rodriguez', 'maria.rod@email.com', '1199887766', 34),
('Juan Gomez', 'juan.gomez@email.com', '1155443322', 19),
('Ana Martinez', 'ana.mar@email.com', NULL, 45),
('Lucas Diaz', 'lucas.diaz@email.com', '1166778899', 31);

-- Insertar 5 registros en productos
INSERT INTO productos (nombre, marca, categoria, precio, stock) VALUES
('Teclado Mecánico', 'Keychron', 'Computación', 85000.00, 15),
('Mouse Inalámbrico', 'Logitech', 'Computación', 32000.00, 40),
('Monitor 24" 144Hz', 'LG', 'Monitores', 21000.00, 8),
('Auriculares Gamer', 'HyperX', 'Audio', 54000.00, 25),
('Pad Mouse XL', 'Redragon', 'Computación', 12000.00, 50);

-- Insertar 5 registros en ventas
INSERT INTO ventas (id_cliente, id_producto, cantidad) VALUES
(1, 1, 1), -- Carlos compra un Teclado
(2, 2, 2), -- Maria compra dos Mouse
(3, 4, 1), -- Juan compra Auriculares
(4, 5, 1), -- Ana compra un Pad Mouse
(5, 3, 1); -- Lucas compra un Monitor

-- Confirmamos y consolidamos la transacción en la base de datos
COMMIT;


-- ==========================================
-- 3. SECCIÓN DML: MANTENIMIENTO Y MANIPULACIÓN
-- ==========================================

-- UPDATE Masivo: Aumentar un 10% el precio de todos los productos de la categoría 'Computación'
UPDATE productos
SET precio = precio * 1.10
WHERE categoria = 'Computación';

-- DELETE Preciso: Eliminamos un registro específico de la tabla ventas usando su ID
DELETE FROM ventas
WHERE id = 5;