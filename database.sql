-- Sistema de Ventas en la Nube (Supabase)

CREATE TABLE Clientes (
    ID_Cliente SERIAL PRIMARY KEY,
    Nombre VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Fecha_Registro DATE DEFAULT CURRENT_DATE
);

CREATE TABLE Productos (
    ID_Producto SERIAL PRIMARY KEY,
    Nombre_Producto VARCHAR(100) NOT NULL,
    Precio DECIMAL(10,2) NOT NULL,
    Stock INT NOT NULL
);

CREATE TABLE Ventas (
    ID_Venta SERIAL PRIMARY KEY,
    ID_Cliente INT REFERENCES Clientes(ID_Cliente),
    Fecha_Venta TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    Tipo_de_pago VARCHAR(50) NOT NULL,
    Total DECIMAL(10,2) DEFAULT 0
);

CREATE TABLE Detalle_Venta (
    ID_Detalle SERIAL PRIMARY KEY,
    ID_Venta INT REFERENCES Ventas(ID_Venta),
    ID_Producto INT REFERENCES Productos(ID_Producto),
    Cantidad INT NOT NULL,
    Precio_Unitario DECIMAL(10,2) NOT NULL
);

INSERT INTO Clientes (Nombre, Email) VALUES
('Ana Gomez', 'ana@email.com'),
('Luis Perez', 'luis@email.com'),
('Carlos Ruiz', 'carlos@email.com');

INSERT INTO Productos (Nombre_Producto, Precio, Stock) VALUES
('Laptop Core i7', 1200.00, 10),
('Mouse Inalámbrico', 25.00, 50),
('Monitor 24 pulgadas', 150.00, 20);

INSERT INTO Ventas (ID_Cliente, Tipo_de_pago, Total) VALUES
(1, 'Tarjeta de Credito', 1225.00),
(2, 'Transferencia', 150.00),
(1, 'Efectivo', 25.00);

INSERT INTO Detalle_Venta (ID_Venta, ID_Producto, Cantidad, Precio_Unitario) VALUES
(1, 1, 1, 1200.00),
(1, 2, 1, 25.00),
(2, 3, 1, 150.00),
(3, 2, 1, 25.00);

CREATE VIEW Vista_Resumen_Ventas AS
SELECT 
    v.ID_Venta,
    c.Nombre AS Cliente,
    SUM(dv.Cantidad) AS Total_Articulos_Comprados,
    v.Total AS Monto_Total_Facturado
FROM Ventas v
JOIN Clientes c ON v.ID_Cliente = c.ID_Cliente
JOIN Detalle_Venta dv ON v.ID_Venta = dv.ID_Venta
GROUP BY v.ID_Venta, c.Nombre, v.Total;