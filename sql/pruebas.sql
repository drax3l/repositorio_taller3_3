 -- Prueba 1: CalcularTotalPedido
SELECT dbo.CalcularTotalPedido(10248) AS TotalPedido;

-- Prueba 2: NombreCompletoEmpleado
SELECT dbo.NombreCompletoEmpleado(1) AS NombreCompleto;

-- Prueba 3: ValidarEstadoPedido
SELECT dbo.ValidarEstadoPedido('1996-07-04', '1996-07-16', '1996-08-01') AS Estado;

-- Prueba 4: CalcularDescuentoVolumen
SELECT dbo.CalcularDescuentoVolumen(150, 25.00) AS Descuento;

-- Prueba 5: DeterminarNivelCliente
SELECT dbo.DeterminarNivelCliente('ALFKI') AS NivelCliente;

-- Prueba 6: ProductosPorCategoria
SELECT * FROM dbo.ProductosPorCategoria(1);

-- Prueba 7: PedidosClientePeriodo
SELECT * 
FROM dbo.PedidosClientePeriodo('ALFKI', '1997-01-01', '1997-12-31');

-- Prueba 8: ProductosPorProveedor
SELECT * FROM dbo.ProductosPorProveedor(1);

-- Prueba 9: VentasDetalleEmpleado
SELECT * FROM dbo.VentasDetalleEmpleado(1);

-- Prueba 10: DetalleCompletoPedido
SELECT * FROM dbo.DetalleCompletoPedido(10248);