-- ============================================
-- FUNCIONES ESCALARES - NORTHWIND
-- ============================================

-- Función 1: Calcular Total del Pedido
create or alter function CalcularTotalPedido (@OrderID int)
returns decimal(10,2)
as 
begin
    declare @Total decimal(10,2);
    
    select @Total = sum(UnitPrice * Quantity * (1 - Discount))
    from [Order Details]
    where OrderID = @OrderID;
    
    return isnull(@Total, 0);
end;
go

-- Prueba:
 select dbo.CalcularTotalPedido(10248) as TotalPedido;

-- Función 2: Nombre Completo del Empleado
create or alter function NombreCompletoEmpleado (@EmployeeID int)
returns varchar(150)
as 
begin
    declare @NombreCompleto varchar(150);
    
    select @NombreCompleto = 
        isnull(Title + ' ', '') +
        FirstName + ' ' + 
        LastName + 
        case 
            when TitleOfCourtesy is not null 
            then ' (' + TitleOfCourtesy + ')' 
            else '' 
        end
    from Employees 
    where EmployeeID = @EmployeeID;
    
    return isnull(@NombreCompleto, 'Empleado no encontrado');
end;
go

-- Prueba:
 select dbo.NombreCompletoEmpleado(1) as NombreCompleto;

-- Función 3: Validar Estado del Pedido
create or alter function ValidarEstadoPedido (@OrderDate datetime, @ShippedDate datetime, @RequiredDate datetime)
returns varchar(50)
as
begin
    declare @Estado varchar(50);
    
    if @ShippedDate is null
        set @Estado = 'Pendiente';
    else if @ShippedDate > @RequiredDate
        set @Estado = 'Entregado Tardío';
    else
        set @Estado = 'Entregado a Tiempo';
    
    return @Estado;
end;
go

-- Prueba:
 select dbo.ValidarEstadoPedido('1996-07-04', '1996-07-16', '1996-08-01') as Estado;

-- Función 4: Calcular Descuento por Volumen
create or alter function CalcularDescuentoVolumen (@Cantidad int, @PrecioUnitario money)
returns decimal(5,2)
as
begin
    declare @Descuento decimal(5,2);
    
    if @Cantidad >= 100
        set @Descuento = 0.25;
    else if @Cantidad >= 50
        set @Descuento = 0.15;
    else if @Cantidad >= 20
        set @Descuento = 0.10;
    else if @Cantidad >= 10
        set @Descuento = 0.05;
    else
        set @Descuento = 0.00;
    
    return @Descuento;
end;
go

-- Prueba:
 select dbo.CalcularDescuentoVolumen(150, 25.00) as Descuento;

-- Función 5: Determinar Nivel del Cliente
create or alter function DeterminarNivelCliente (@CustomerID nchar(5))
returns varchar(50)
as
begin
    declare @TotalCompras decimal(10,2);
    declare @Nivel varchar(50);
    
    select @TotalCompras = sum(od.UnitPrice * od.Quantity * (1 - od.Discount))
    from Orders o
    join [Order Details] od on o.OrderID = od.OrderID
    where o.CustomerID = @CustomerID;
    
    if @TotalCompras is null or @TotalCompras = 0
        set @Nivel = 'Nuevo';
    else if @TotalCompras < 1000
        set @Nivel = 'Bronce';
    else if @TotalCompras < 5000
        set @Nivel = 'Plata';
    else if @TotalCompras < 10000
        set @Nivel = 'Oro';
    else
        set @Nivel = 'Platino';
    
    return @Nivel;
end;
go

-- Prueba:
 select dbo.DeterminarNivelCliente('ALFKI') as NivelCliente;

-- ============================================
-- FUNCIONES DE TABLA INLINE - NORTHWIND
-- ============================================

-- Función 6: Productos por Categoría
create or alter function ProductosPorCategoria (@CategoryID int)
returns table
as
return
(
    select 
        p.ProductID,
        p.ProductName,
        p.UnitPrice,
        p.UnitsInStock,
        c.CategoryName
    from Products p
    join Categories c on p.CategoryID = c.CategoryID
    where p.CategoryID = @CategoryID
);
go

-- Prueba:
 select * from dbo.ProductosPorCategoria(1);

-- Función 7: Pedidos por Cliente y Periodo
create or alter function PedidosClientePeriodo (@CustomerID nchar(5), @FechaInicio date, @FechaFin date)
returns table
as
return
(
    select 
        o.OrderID,
        o.OrderDate,
        o.ShippedDate,
        sum(od.UnitPrice * od.Quantity * (1 - od.Discount)) as TotalPedido
    from Orders o
    join [Order Details] od on o.OrderID = od.OrderID
    where o.CustomerID = @CustomerID 
        and o.OrderDate between @FechaInicio and @FechaFin
    group by o.OrderID, o.OrderDate, o.ShippedDate
);
go

-- Prueba:
 select * from dbo.PedidosClientePeriodo('ALFKI', '1997-01-01', '1997-12-31');

-- Función 8: Productos por Proveedor
create or alter function ProductosPorProveedor (@SupplierID int)
returns table
as
return
(
    select 
        p.ProductID,
        p.ProductName,
        p.UnitPrice,
        p.UnitsInStock,
        s.CompanyName as Proveedor
    from Products p
    join Suppliers s on p.SupplierID = s.SupplierID
    where p.SupplierID = @SupplierID
);
go

-- Prueba:
 select * from dbo.ProductosPorProveedor(1);

-- ============================================
-- FUNCIONES DE TABLA MULTI-STATEMENT - NORTHWIND
-- ============================================

-- Función 9: Ventas por Empleado con Detalle
create or alter function VentasDetalleEmpleado (@EmployeeID int)
returns @Ventas table
(
    EmployeeID int,
    NombreCompleto varchar(100),
    TotalVentas decimal(10,2),
    CantidadPedidos int,
    PromedioVenta decimal(10,2)
)
as
begin
    insert into @Ventas
    select 
        e.EmployeeID,
        e.FirstName + ' ' + e.LastName as NombreCompleto,
        sum(od.UnitPrice * od.Quantity * (1 - od.Discount)) as TotalVentas,
        count(distinct o.OrderID) as CantidadPedidos,
        avg(od.UnitPrice * od.Quantity * (1 - od.Discount)) as PromedioVenta
    from Employees e
    join Orders o on e.EmployeeID = o.EmployeeID
    join [Order Details] od on o.OrderID = od.OrderID
    where e.EmployeeID = @EmployeeID
    group by e.EmployeeID, e.FirstName, e.LastName;
    
    return;
end;
go

-- Prueba:
 select * from dbo.VentasDetalleEmpleado(1);

-- Función 10: Detalle Completo del Pedido
create or alter function DetalleCompletoPedido (@OrderID int)
returns @Detalle table
(
    ProductID int,
    ProductName varchar(100),
    UnitPrice money,
    Quantity int,
    Descuento decimal(5,2),
    Subtotal money
)
as
begin
    insert into @Detalle
    select 
        od.ProductID,
        p.ProductName,
        od.UnitPrice,
        od.Quantity,
        od.Discount * 100 as Descuento,
        (od.UnitPrice * od.Quantity * (1 - od.Discount)) as Subtotal
    from [Order Details] od
    join Products p on od.ProductID = p.ProductID
    where od.OrderID = @OrderID;
    
    return;
end;
go

-- Prueba:
 select * from dbo.DetalleCompletoPedido(10248);