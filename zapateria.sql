-- Script de base de datos para Zapatería / Shoes Store
-- Diseñado para inicialización rápida y pruebas en entorno local

-- Crear la base de datos si no existe
CREATE DATABASE IF NOT EXISTS zapateria;
USE zapateria;

-- 1. Estructura de la tabla `categoria`
CREATE TABLE IF NOT EXISTS categoria (
    ID_CATEGORIA INT AUTO_INCREMENT PRIMARY KEY,
    NOMBRE VARCHAR(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 2. Estructura de la tabla `proveedor`
CREATE TABLE IF NOT EXISTS proveedor (
    ID_PROVEEDOR INT AUTO_INCREMENT PRIMARY KEY,
    NOMBRE VARCHAR(150) NOT NULL,
    TELEFONO VARCHAR(30),
    DIRECCION VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 3. Estructura de la tabla `producto`
CREATE TABLE IF NOT EXISTS producto (
    ID_PRODUCTO INT AUTO_INCREMENT PRIMARY KEY,
    NOMBRE VARCHAR(150) NOT NULL,
    DESCRIPCION VARCHAR(255),
    PRECIO DECIMAL(10, 2) NOT NULL,
    STOCK INT NOT NULL DEFAULT 0,
    ID_CATEGORIA INT,
    ID_PROVEEDOR INT,
    CONSTRAINT FK_PRODUCTO_CATEGORIA FOREIGN KEY (ID_CATEGORIA) 
        REFERENCES categoria(ID_CATEGORIA) ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT FK_PRODUCTO_PROVEEDOR FOREIGN KEY (ID_PROVEEDOR) 
        REFERENCES proveedor(ID_PROVEEDOR) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------
-- DATOS DE EJEMPLO PARA PRUEBAS (Mínimo 3 registros por tabla)
-- --------------------------------------------------------

-- Insertar registros en `categoria`
INSERT INTO categoria (NOMBRE) VALUES 
('Deportivo'),
('Formal / Vestir'),
('Casual / Urbano');

-- Insertar registros en `proveedor`
INSERT INTO proveedor (NOMBRE, TELEFONO, DIRECCION) VALUES 
('Nike Distribuciones Co.', '+57 300 123 4567', 'Av. Central 123, Bogotá'),
('Adidas Latinoamérica S.A.', '+57 310 987 6543', 'Calle 80 #45-12, Medellín'),
('Calzado Artesanal del Valle', '+57 315 555 7788', 'Zona Industrial Lote 5, Cali');

-- Insertar registros en `producto`
INSERT INTO producto (NOMBRE, DESCRIPCION, PRECIO, STOCK, ID_CATEGORIA, ID_PROVEEDOR) VALUES 
('Air Max Essential Red', 'Zapatillas de correr ultra cómodas con amortiguación de aire y malla transpirable', 129.99, 15, 1, 1),
('Classic Leather Oxford Black', 'Zapatos formales de cuero negro de primera calidad para ocasiones elegantes', 89.50, 8, 2, 3),
('Urbano Streetwear Pro White', 'Tenis de lona perfectos para uso diario y estilo urbano moderno con suela vulcanizada', 59.90, 24, 3, 2);
