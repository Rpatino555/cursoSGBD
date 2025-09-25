--Crear la base de datos
CREATE DATABASE BojoBushidoDB;
GO

-- Seleccionar la base de datos
USE BojoBushidoDB;
GO

-- Crear la tabla de Clientes
CREATE TABLE Clientes (
    ID_Cliente INT PRIMARY KEY IDENTITY(1,1), -- Identificador único del cliente
    Nombre NVARCHAR(100),                     -- Nombre del cliente
    Apellido NVARCHAR(100),                   -- Apellido del cliente
    Email NVARCHAR(100) UNIQUE,               -- Email único (evita duplicados)
    Dirección NVARCHAR(255),                  -- Dirección de envío
    Teléfono NVARCHAR(20)                     -- Número de contacto
);

-- Crear la tabla de Productos
CREATE TABLE Productos (
    ID_Producto INT PRIMARY KEY IDENTITY(1,1), -- Identificador único del producto
    Nombre NVARCHAR(100),                      -- Nombre del producto
    Descripción NVARCHAR(255),                 -- Breve descripción
    Precio DECIMAL(10,2) CHECK (Precio > 0),   -- Precio
    Stock INT CHECK (Stock >= 0)               -- Cantidad disponible en inventario
);

-- Crear la tabla de Pedidos
CREATE TABLE Pedidos (
    ID_Pedido INT PRIMARY KEY IDENTITY(1,1), -- Identificador único del pedido
    Fecha DATE,                              -- Fecha del pedido
    ID_Cliente INT,                          -- Referencia al cliente
    FOREIGN KEY (ID_Cliente) REFERENCES Clientes(ID_Cliente) -- Relación con Clientes
);

-- Crear la tabla de Detalles de Pedido
CREATE TABLE Detalles_Pedido (
    ID_Detalle INT PRIMARY KEY IDENTITY(1,1), -- Identificador único del detalle
    ID_Pedido INT,                            -- Referencia al pedido
    ID_Producto INT,                          -- Referencia al producto
    Cantidad INT CHECK (Cantidad > 0),        -- Número de unidades solicitadas
    PrecioUnitario DECIMAL(10,2),             -- Precio del producto en el momento del pedido
    FOREIGN KEY (ID_Pedido) REFERENCES Pedidos(ID_Pedido),     -- Relación con Pedidos
    FOREIGN KEY (ID_Producto) REFERENCES Productos(ID_Producto) -- Relación con Productos
);
