------------------------------------------------------------
-- 99_notas.sql
-- Archivo de notas personales, pruebas y borradores
-- Proyecto: Taller 3.3 – Funciones UDF en SQL Server (Northwind)
-- Autor(es): 
--   - ANDIA PALOMINO RODRIGO
--   - QUISPE SIERRA ALEX JEANPIER
------------------------------------------------------------

------------------------------------------------------------
-- SECCIÓN 1: Configuración rápida
------------------------------------------------------------
-- Seleccionar la base de datos Northwind
USE Northwind;
GO

-- Verificar tablas principales usadas en las UDF
-- (Puedes ejecutar estos SELECT cuando quieras revisar datos)
-- SELECT TOP 10 * FROM Orders;
-- SELECT TOP 10 * FROM [Order Details];
-- SELECT TOP 10 * FROM Employees;
-- SELECT TOP 10 * FROM Customers;
-- SELECT TOP 10 * FROM Products;
-- SELECT TOP 10 * FROM Categories;
-- SELECT TOP 10 * FROM Suppliers;
GO

------------------------------------------------------------
-- SECCIÓN 2: Pruebas rápidas de funciones UDF
-- (Aquí puedes ir pegando pruebas adicionales,
--  diferentes a las del archivo 02_pruebas_udf_northwind.sql)
------------------------------------------------------------

-- Ejemplo: probar totales de varios pedidos
-- SELECT 
--     o.OrderID,
--     o.CustomerID,
--     dbo.CalcularTotalPedido(o.OrderID) AS TotalCalculado
-- FROM Orders o
-- WHERE o.OrderID BETWEEN 10248 AND 10260;

-- Ejemplo: ver diferentes niveles de clientes
-- SELECT 
--     c.CustomerID,
--     c.CompanyName,
--     dbo.DeterminarNivelCliente(c.CustomerID) AS Nivel
-- FROM Customers c;

-- Ejemplo: probar ProductosPorCategoria con varias categorías
-- SELECT * FROM dbo.ProductosPorCategoria(1); -- Bebidas (ejemplo)
-- SELECT * FROM dbo.ProductosPorCategoria(2); -- Condimentos (ejemplo)

GO

------------------------------------------------------------
-- SECCIÓN 3: Consultas de apoyo para el informe
------------------------------------------------------------

-- Totales de venta por empleado (sin usar la UDF, para comparar)
-- SELECT 
--     e.EmployeeID,
--     e.FirstName + ' ' + e.LastName AS Empleado,
--     SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS TotalVentas
-- FROM Employees e
-- JOIN Orders o ON e.EmployeeID = o.EmployeeID
-- JOIN [Order Details] od ON o.OrderID = od.OrderID
-- GROUP BY e.EmployeeID, e.FirstName, e.LastName
-- ORDER BY TotalVentas DESC;

-- Top 5 clientes por monto total
-- SELECT TOP 5
--     c.CustomerID,
--     c.CompanyName,
--     SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS TotalCompras
-- FROM Customers c
-- JOIN Orders o ON c.CustomerID = o.CustomerID
-- JOIN [Order Details] od ON o.OrderID = od.OrderID
-- GROUP BY c.CustomerID, c.CompanyName
-- ORDER BY TotalCompras DESC;

GO

------------------------------------------------------------
-- SECCIÓN 4: TODO / Pendientes / Ideas
-- (Usa esta parte como lista de tareas del proyecto)
------------------------------------------------------------

-- TODO:
-- 1) Verificar resultados de todas las UDF con datos reales de Northwind.
-- 2) Tomar capturas de pantalla de las pruebas más importantes para el informe.
-- 3) Revisar que no falte ningún DROP FUNCTION IF EXISTS en 01_udf_northwind.sql.
-- 4) Actualizar el informe técnico si se cambia alguna lógica de las funciones.
-- 5) Probar qué pasa con clientes sin pedidos en DeterminarNivelCliente.
-- 6) Probar órdenes sin detalles o con descuentos altos para CalcularTotalPedido.

------------------------------------------------------------
-- SECCIÓN 5: Zona libre de pruebas
-- (Aquí puedes escribir lo que quieras mientras desarrollas)
------------------------------------------------------------

-- Ejemplo: pruebas rápidas
-- SELECT * FROM Orders WHERE OrderID = 10248;
-- SELECT * FROM [Order Details] WHERE OrderID = 10248;

-- Aquí puedes ir escribiendo cualquier consulta temporal,
-- no es parte del entregable formal, pero te ayudará a trabajar.
