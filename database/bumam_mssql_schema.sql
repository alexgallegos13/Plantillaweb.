-- ============================================================================
--  BUMAM GASTRONÓMICO · ESQUEMA COMPLETO MICROSOFT SQL SERVER (T-SQL)
--  Migrado desde Supabase (PostgreSQL 15.6) a SQL Server 2022
-- ============================================================================
USE PlantillaWeb;
GO

-- Asignar permisos completos a plantilla_app
ALTER ROLE db_owner ADD MEMBER plantilla_app;
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ventas')
BEGIN
    CREATE TABLE [dbo].[ventas] (
    [id] BIGINT NOT NULL,
    [fecha] DATETIME2 DEFAULT GETDATE() NOT NULL,
    [monto_total] DECIMAL(18,2) DEFAULT '0' NULL,
    [total_impuestos] DECIMAL(18,2) DEFAULT '0' NULL,
    [id_usuario] BIGINT NULL,
    [saldo] DECIMAL(18,2) DEFAULT '0' NULL,
    [pago_con] DECIMAL(18,2) DEFAULT '0' NULL,
    [referencia_tarjeta] NVARCHAR(MAX) DEFAULT '-' NULL,
    [vuelto] DECIMAL(18,2) DEFAULT '0' NULL,
    [cantidad_productos] BIGINT DEFAULT '0' NULL,
    [sub_total] DECIMAL(18,2) DEFAULT '0' NULL,
    [id_cliente] BIGINT NULL,
    [id_sucursal] BIGINT NULL,
    [id_empresa] BIGINT NULL,
    [estado] NVARCHAR(MAX) DEFAULT 'pendiente' NULL,
    [valor_impuesto] DECIMAL(18,2) DEFAULT '0' NULL,
    [id_cierre_caja] BIGINT NULL,
    [nro_comprobante] NVARCHAR(MAX) NULL,
    [id_mesa] BIGINT NULL,
    [nombre_ref] NVARCHAR(MAX) NULL,
    [propina] DECIMAL(18,2) DEFAULT 0 NOT NULL
    );
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'empresa')
BEGIN
    CREATE TABLE [dbo].[empresa] (
    [id] BIGINT NOT NULL,
    [nombre] NVARCHAR(MAX) DEFAULT 'Generica' NOT NULL,
    [id_fiscal] NVARCHAR(MAX) DEFAULT '-' NULL,
    [direccion_fiscal] NVARCHAR(MAX) DEFAULT '-' NULL,
    [simbolo_moneda] NVARCHAR(MAX) DEFAULT '$' NULL,
    [logo] NVARCHAR(MAX) DEFAULT '-' NULL,
    [id_auth] NVARCHAR(MAX) DEFAULT '' NOT NULL,
    [id_usuario] BIGINT NULL,
    [iso] NVARCHAR(MAX) DEFAULT 'PE' NULL,
    [pais] NVARCHAR(MAX) DEFAULT 'Peru' NULL,
    [currency] NVARCHAR(MAX) DEFAULT 'PEN' NULL,
    [impuesto] NVARCHAR(MAX) DEFAULT 'IGV' NULL,
    [valor_impuesto] DECIMAL(18,2) DEFAULT '18' NULL,
    [nombre_moneda] NVARCHAR(MAX) DEFAULT '-' NULL,
    [correo] NVARCHAR(MAX) DEFAULT '' NULL,
    [pie_pagina_ticket] NVARCHAR(MAX) DEFAULT '-' NULL
    );
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'almacen')
BEGIN
    CREATE TABLE [dbo].[almacen] (
    [id] BIGINT NOT NULL,
    [id_sucursal] BIGINT NOT NULL,
    [fecha_creacion] DATETIME2 DEFAULT GETDATE() NULL,
    [delete] BIT DEFAULT 1 NULL,
    [nombre] NVARCHAR(MAX) NULL,
    [default] BIT DEFAULT 1 NULL
    );
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'asignacion_sucursal')
BEGIN
    CREATE TABLE [dbo].[asignacion_sucursal] (
    [id] BIGINT NOT NULL,
    [id_sucursal] BIGINT NOT NULL,
    [id_usuario] BIGINT NULL,
    [id_caja] BIGINT NULL,
    [id_auth] NVARCHAR(64) NULL
    );
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'caja')
BEGIN
    CREATE TABLE [dbo].[caja] (
    [id] BIGINT NOT NULL,
    [descripcion] NVARCHAR(MAX) NOT NULL,
    [id_sucursal] BIGINT NULL,
    [fecha_creacion] DATETIME2 DEFAULT GETDATE() NULL,
    [delete] BIT DEFAULT 1 NULL,
    [print] BIT DEFAULT 0 NULL
    );
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'categorias')
BEGIN
    CREATE TABLE [dbo].[categorias] (
    [id] BIGINT NOT NULL,
    [nombre] NVARCHAR(MAX) NOT NULL,
    [color] NVARCHAR(MAX) NULL,
    [icono] NVARCHAR(MAX) DEFAULT '-' NULL,
    [id_empresa] BIGINT NULL
    );
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'cierrecaja')
BEGIN
    CREATE TABLE [dbo].[cierrecaja] (
    [fechainicio] DATETIME2 DEFAULT GETDATE() NULL,
    [fechacierre] DATETIME2 DEFAULT GETDATE() NULL,
    [id_usuario] INT NULL,
    [total_efectivo_calculado] DECIMAL(18,2) DEFAULT '0' NULL,
    [total_efectivo_real] DECIMAL(18,2) DEFAULT '0' NULL,
    [estado] BIGINT DEFAULT '0' NULL,
    [diferencia_efectivo] DECIMAL(18,2) DEFAULT '0' NULL,
    [id_caja] INT NULL,
    [id] BIGINT NOT NULL
    );
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'clientes_proveedores')
BEGIN
    CREATE TABLE [dbo].[clientes_proveedores] (
    [id] BIGINT NOT NULL,
    [nombres] NVARCHAR(MAX) DEFAULT '-' NOT NULL,
    [id_empresa] BIGINT NULL,
    [direccion] NVARCHAR(MAX) DEFAULT '-' NULL,
    [telefono] NVARCHAR(MAX) DEFAULT '-' NULL,
    [email] NVARCHAR(MAX) DEFAULT '-' NULL,
    [identificador_nacional] NVARCHAR(MAX) DEFAULT '-' NULL,
    [identificador_fiscal] NVARCHAR(MAX) DEFAULT '-' NULL,
    [tipo] NVARCHAR(MAX) DEFAULT '-' NULL,
    [estado] NVARCHAR(MAX) DEFAULT 'activo' NULL,
    [fecha_registro] DATETIME2 DEFAULT GETDATE() NULL
    );
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'detalle_venta')
BEGIN
    CREATE TABLE [dbo].[detalle_venta] (
    [id] BIGINT NOT NULL,
    [id_venta] BIGINT NOT NULL,
    [cantidad] DECIMAL(18,2) DEFAULT '1' NULL,
    [precio_venta] DECIMAL(18,2) NULL,
    [total] DECIMAL(18,2) NULL,
    [descripcion] NVARCHAR(MAX) NULL,
    [id_producto] BIGINT NULL,
    [precio_compra] DECIMAL(18,2) NULL,
    [id_sucursal] BIGINT NULL,
    [estado] NVARCHAR(MAX) DEFAULT 'nueva' NULL,
    [id_almacen] BIGINT NULL,
    [nota] NVARCHAR(MAX) DEFAULT '-' NULL,
    [prioridad] BIGINT DEFAULT '0' NULL,
    [modificadores] NVARCHAR(MAX) NULL
    );
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'impresoras')
BEGIN
    CREATE TABLE [dbo].[impresoras] (
    [id] BIGINT NOT NULL,
    [id_caja] BIGINT NOT NULL,
    [pc_name] NVARCHAR(MAX) DEFAULT '-' NULL,
    [ip_local] NVARCHAR(MAX) DEFAULT '-' NULL,
    [state] BIT DEFAULT 0 NULL,
    [name] NVARCHAR(MAX) DEFAULT '-' NULL
    );
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'kardex')
BEGIN
    CREATE TABLE [dbo].[kardex] (
    [id] BIGINT NOT NULL,
    [fecha] DATE NOT NULL,
    [motivo] NVARCHAR(MAX) NULL,
    [cantidad] DECIMAL(18,2) NULL,
    [id_producto] BIGINT NULL,
    [id_usuario] BIGINT NULL,
    [tipo] NVARCHAR(MAX) NULL,
    [estado] NVARCHAR(MAX) NULL,
    [total] DECIMAL(18,2) NULL,
    [costo] DECIMAL(18,2) NULL,
    [habia] DECIMAL(18,2) NULL,
    [hay] DECIMAL(18,2) NULL
    );
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'mesas')
BEGIN
    CREATE TABLE [dbo].[mesas] (
    [id] BIGINT NOT NULL,
    [nombre] NVARCHAR(MAX) NOT NULL,
    [id_salon] BIGINT NULL,
    [posicion] NVARCHAR(MAX) NULL,
    [estado] NVARCHAR(MAX) DEFAULT 'libre' NOT NULL
    );
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'metodos_pago')
BEGIN
    CREATE TABLE [dbo].[metodos_pago] (
    [id] BIGINT NOT NULL,
    [nombre] NVARCHAR(MAX) NOT NULL,
    [id_empresa] BIGINT NULL,
    [icono] NVARCHAR(MAX) DEFAULT '-' NULL,
    [ver_nombre] BIT DEFAULT 1 NULL,
    [delete_update] BIT DEFAULT 0 NULL,
    [default] BIT DEFAULT 1 NULL,
    [state] BIT DEFAULT 1 NULL
    );
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'modificadores')
BEGIN
    CREATE TABLE [dbo].[modificadores] (
    [id] BIGINT NOT NULL,
    [id_empresa] BIGINT NULL,
    [nombre] NVARCHAR(MAX) NOT NULL,
    [precio_extra] DECIMAL(18,2) DEFAULT 0 NOT NULL,
    [state] BIT DEFAULT 1 NOT NULL
    );
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'modulos')
BEGIN
    CREATE TABLE [dbo].[modulos] (
    [id] BIGINT NOT NULL,
    [nombre] NVARCHAR(MAX) DEFAULT '-' NOT NULL,
    [check] BIT DEFAULT 0 NULL,
    [descripcion] NVARCHAR(MAX) DEFAULT '-' NULL,
    [icono] NVARCHAR(MAX) DEFAULT '-' NULL,
    [link] NVARCHAR(MAX) DEFAULT '-' NULL,
    [etiquetas] NVARCHAR(MAX) DEFAULT '#configuracion' NULL
    );
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'movimientos_caja')
BEGIN
    CREATE TABLE [dbo].[movimientos_caja] (
    [id] BIGINT NOT NULL,
    [fecha_movimiento] DATETIME2 DEFAULT GETDATE() NOT NULL,
    [tipo_movimiento] NVARCHAR(MAX) NULL,
    [monto] DECIMAL(18,2) DEFAULT '0' NULL,
    [id_metodo_pago] BIGINT NULL,
    [descripcion] NVARCHAR(MAX) DEFAULT '-' NULL,
    [id_usuario] BIGINT NULL,
    [id_cierre_caja] BIGINT NULL,
    [id_ventas] BIGINT NULL,
    [vuelto] DECIMAL(18,2) DEFAULT '0' NULL
    );
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'movimientos_stock')
BEGIN
    CREATE TABLE [dbo].[movimientos_stock] (
    [id] BIGINT NOT NULL,
    [id_almacen] BIGINT NOT NULL,
    [id_producto] BIGINT NULL,
    [tipo_movimiento] NVARCHAR(MAX) NULL,
    [cantidad] DECIMAL(18,2) NULL,
    [fecha] DATETIME2 DEFAULT GETDATE() NULL,
    [detalle] NVARCHAR(MAX) DEFAULT '-' NULL,
    [origen] NVARCHAR(MAX) DEFAULT '-' NULL
    );
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'multiprecios')
BEGIN
    CREATE TABLE [dbo].[multiprecios] (
    [id] BIGINT NOT NULL,
    [precio_venta] DECIMAL(18,2) NOT NULL,
    [id_producto] BIGINT NULL,
    [cantidad] DECIMAL(18,2) NULL
    );
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'pagos_rapidos')
BEGIN
    CREATE TABLE [dbo].[pagos_rapidos] (
    [id] BIGINT NOT NULL,
    [id_empresa] BIGINT NULL,
    [monto] DECIMAL(18,2) DEFAULT 0 NOT NULL,
    [es_exacto] BIT DEFAULT 0 NOT NULL,
    [orden] INT DEFAULT 0 NOT NULL,
    [state] BIT DEFAULT 1 NOT NULL
    );
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'permisos')
BEGIN
    CREATE TABLE [dbo].[permisos] (
    [id] BIGINT NOT NULL,
    [id_usuario] BIGINT NOT NULL,
    [idmodulo] BIGINT NULL
    );
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'permisos_dafault')
BEGIN
    CREATE TABLE [dbo].[permisos_dafault] (
    [id] BIGINT NOT NULL,
    [id_rol] BIGINT NOT NULL,
    [id_modulo] BIGINT NULL
    );
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'producto_modificadores')
BEGIN
    CREATE TABLE [dbo].[producto_modificadores] (
    [id] BIGINT NOT NULL,
    [id_producto] BIGINT NOT NULL,
    [id_modificador] BIGINT NOT NULL
    );
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'productos')
BEGIN
    CREATE TABLE [dbo].[productos] (
    [id] BIGINT NOT NULL,
    [nombre] NVARCHAR(MAX) NOT NULL,
    [precio_venta] DECIMAL(18,2) DEFAULT '0' NULL,
    [precio_compra] DECIMAL(18,2) DEFAULT '0' NULL,
    [id_categoria] BIGINT NULL,
    [codigo_barras] NVARCHAR(MAX) NULL,
    [codigo_interno] NVARCHAR(MAX) NULL,
    [id_empresa] BIGINT NULL,
    [sevende_por] NVARCHAR(MAX) DEFAULT 'unidad' NULL,
    [maneja_inventarios] BIT DEFAULT 0 NULL,
    [maneja_multiprecios] BIT DEFAULT 0 NULL
    );
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'rifas')
BEGIN
    CREATE TABLE [dbo].[rifas] (
    [id] INT NOT NULL,
    [nombre] NVARCHAR(255) NOT NULL,
    [descripcion] NVARCHAR(MAX) NULL,
    [precio_boleto] DECIMAL(10,2) DEFAULT 0 NOT NULL,
    [total_numeros] INT DEFAULT 100 NOT NULL,
    [numeros_vendidos] NVARCHAR(MAX) DEFAULT '{}'[] NULL,
    [estado] NVARCHAR(50) DEFAULT 'activa' varying NOT NULL,
    [ganador_numero] INT NULL,
    [ganador_nombre] NVARCHAR(255) NULL,
    [fecha_sorteo] DATETIME2 NULL,
    [created_at] DATETIME2 DEFAULT GETDATE() NULL,
    [updated_at] DATETIME2 DEFAULT GETDATE() NULL
    );
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'roles')
BEGIN
    CREATE TABLE [dbo].[roles] (
    [id] BIGINT NOT NULL,
    [nombre] NVARCHAR(MAX) NOT NULL
    );
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'salones')
BEGIN
    CREATE TABLE [dbo].[salones] (
    [id] BIGINT NOT NULL,
    [nombre] NVARCHAR(MAX) NOT NULL,
    [id_sucursal] BIGINT NULL
    );
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'serializacion_comprobantes')
BEGIN
    CREATE TABLE [dbo].[serializacion_comprobantes] (
    [id] BIGINT NOT NULL,
    [id_tipo_comprobante] BIGINT NOT NULL,
    [serie] NVARCHAR(MAX) NULL,
    [cantidad_numeros] BIGINT NULL,
    [correlativo] BIGINT NULL,
    [sucursal_id] BIGINT NULL,
    [por_default] BIT DEFAULT 0 NULL
    );
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'stock')
BEGIN
    CREATE TABLE [dbo].[stock] (
    [id] BIGINT NOT NULL,
    [id_almacen] BIGINT NOT NULL,
    [id_producto] BIGINT NULL,
    [stock] DECIMAL(18,2) DEFAULT '0' NULL,
    [stock_minimo] DECIMAL(18,2) DEFAULT '0' NULL,
    [ubicacion] NVARCHAR(MAX) DEFAULT '-' NULL
    );
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'sucursales')
BEGIN
    CREATE TABLE [dbo].[sucursales] (
    [id] BIGINT NOT NULL,
    [nombre] NVARCHAR(MAX) NULL,
    [direccion_fiscal] NVARCHAR(MAX) NULL,
    [id_empresa] BIGINT NULL,
    [delete] BIT DEFAULT 1 NULL
    );
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tipo_comprobantes')
BEGIN
    CREATE TABLE [dbo].[tipo_comprobantes] (
    [id] BIGINT NOT NULL,
    [nombre] NVARCHAR(MAX) NOT NULL,
    [destino] NVARCHAR(MAX) NULL
    );
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tipodocumento')
BEGIN
    CREATE TABLE [dbo].[tipodocumento] (
    [id] BIGINT NOT NULL,
    [nombre] NVARCHAR(MAX) DEFAULT '' NOT NULL,
    [id_empresa] BIGINT NULL
    );
END
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'usuarios')
BEGIN
    CREATE TABLE [dbo].[usuarios] (
    [id] BIGINT NOT NULL,
    [nombres] NVARCHAR(MAX) DEFAULT '-' NOT NULL,
    [id_tipodocumento] BIGINT DEFAULT '1' NULL,
    [nro_doc] NVARCHAR(MAX) DEFAULT '-' NULL,
    [telefono] NVARCHAR(MAX) DEFAULT '-' NULL,
    [id_rol] BIGINT NULL,
    [correo] NVARCHAR(MAX) DEFAULT '-' NULL,
    [fecharegistro] DATE DEFAULT GETDATE() NULL,
    [estado] NVARCHAR(MAX) DEFAULT 'ACTIVO' NULL,
    [id_auth] NVARCHAR(MAX) NULL,
    [tema] NVARCHAR(MAX) DEFAULT 'light' NULL,
    [id_empresa] BIGINT NULL
    );
END
GO


-- ============================================================================
--  DATOS SEMILLA (CATÁLOGOS GLOBALES)
-- ============================================================================
IF EXISTS (SELECT * FROM sys.tables WHERE name = 'roles')
BEGIN
    SET IDENTITY_INSERT [dbo].[roles] ON;
    IF NOT EXISTS (SELECT 1 FROM [dbo].[roles] WHERE id = 1) INSERT INTO [dbo].[roles] (id, nombre) VALUES (1, 'superadmin');
    IF NOT EXISTS (SELECT 1 FROM [dbo].[roles] WHERE id = 2) INSERT INTO [dbo].[roles] (id, nombre) VALUES (2, 'cajero');
    IF NOT EXISTS (SELECT 1 FROM [dbo].[roles] WHERE id = 3) INSERT INTO [dbo].[roles] (id, nombre) VALUES (3, 'admin');
    IF NOT EXISTS (SELECT 1 FROM [dbo].[roles] WHERE id = 6) INSERT INTO [dbo].[roles] (id, nombre) VALUES (6, 'mozo');
    SET IDENTITY_INSERT [dbo].[roles] OFF;
END
GO

IF EXISTS (SELECT * FROM sys.tables WHERE name = 'tipo_comprobantes')
BEGIN
    SET IDENTITY_INSERT [dbo].[tipo_comprobantes] ON;
    IF NOT EXISTS (SELECT 1 FROM [dbo].[tipo_comprobantes] WHERE id = 1) INSERT INTO [dbo].[tipo_comprobantes] (id, nombre, destino) VALUES (1, 'Factura', 'ventas');
    IF NOT EXISTS (SELECT 1 FROM [dbo].[tipo_comprobantes] WHERE id = 2) INSERT INTO [dbo].[tipo_comprobantes] (id, nombre, destino) VALUES (2, 'Boleta', 'ventas');
    IF NOT EXISTS (SELECT 1 FROM [dbo].[tipo_comprobantes] WHERE id = 3) INSERT INTO [dbo].[tipo_comprobantes] (id, nombre, destino) VALUES (3, 'Nota de credito', '-');
    IF NOT EXISTS (SELECT 1 FROM [dbo].[tipo_comprobantes] WHERE id = 4) INSERT INTO [dbo].[tipo_comprobantes] (id, nombre, destino) VALUES (4, 'Nota de debito', '-');
    IF NOT EXISTS (SELECT 1 FROM [dbo].[tipo_comprobantes] WHERE id = 5) INSERT INTO [dbo].[tipo_comprobantes] (id, nombre, destino) VALUES (5, 'Ticket', 'ventas');
    SET IDENTITY_INSERT [dbo].[tipo_comprobantes] OFF;
END
GO

IF EXISTS (SELECT * FROM sys.tables WHERE name = 'salones')
BEGIN
    SET IDENTITY_INSERT [dbo].[salones] ON;
    IF NOT EXISTS (SELECT 1 FROM [dbo].[salones] WHERE id = 1) INSERT INTO [dbo].[salones] (id, nombre, id_sucursal) VALUES (1, 'piso 1', 1);
    IF NOT EXISTS (SELECT 1 FROM [dbo].[salones] WHERE id = 2) INSERT INTO [dbo].[salones] (id, nombre, id_sucursal) VALUES (2, 'piso 2', 1);
    SET IDENTITY_INSERT [dbo].[salones] OFF;
END
GO

IF EXISTS (SELECT * FROM sys.tables WHERE name = 'mesas')
BEGIN
    SET IDENTITY_INSERT [dbo].[mesas] ON;
    IF NOT EXISTS (SELECT 1 FROM [dbo].[mesas] WHERE id = 1) INSERT INTO [dbo].[mesas] (id, nombre, id_salon, posicion, estado) VALUES (1, '01', 1, '{"x": 100, "y": 100}', 'ocupada');
    IF NOT EXISTS (SELECT 1 FROM [dbo].[mesas] WHERE id = 2) INSERT INTO [dbo].[mesas] (id, nombre, id_salon, posicion, estado) VALUES (2, '02', 1, '{"x": 220, "y": 100}', 'ocupada');
    IF NOT EXISTS (SELECT 1 FROM [dbo].[mesas] WHERE id = 3) INSERT INTO [dbo].[mesas] (id, nombre, id_salon, posicion, estado) VALUES (3, '03', 1, '{"x": 340, "y": 100}', 'libre');
    IF NOT EXISTS (SELECT 1 FROM [dbo].[mesas] WHERE id = 4) INSERT INTO [dbo].[mesas] (id, nombre, id_salon, posicion, estado) VALUES (4, '04', 1, '{"x": 460, "y": 100}', 'libre');
    IF NOT EXISTS (SELECT 1 FROM [dbo].[mesas] WHERE id = 5) INSERT INTO [dbo].[mesas] (id, nombre, id_salon, posicion, estado) VALUES (5, '05', 1, '{"x": 580, "y": 100}', 'libre');
    IF NOT EXISTS (SELECT 1 FROM [dbo].[mesas] WHERE id = 6) INSERT INTO [dbo].[mesas] (id, nombre, id_salon, posicion, estado) VALUES (6, '06', 1, '{"x": 100, "y": 220}', 'libre');
    IF NOT EXISTS (SELECT 1 FROM [dbo].[mesas] WHERE id = 7) INSERT INTO [dbo].[mesas] (id, nombre, id_salon, posicion, estado) VALUES (7, '07', 1, '{"x": 220, "y": 220}', 'libre');
    IF NOT EXISTS (SELECT 1 FROM [dbo].[mesas] WHERE id = 8) INSERT INTO [dbo].[mesas] (id, nombre, id_salon, posicion, estado) VALUES (8, '08', 1, '{"x": 340, "y": 220}', 'libre');
    IF NOT EXISTS (SELECT 1 FROM [dbo].[mesas] WHERE id = 9) INSERT INTO [dbo].[mesas] (id, nombre, id_salon, posicion, estado) VALUES (9, '09', 1, '{"x": 460, "y": 220}', 'libre');
    IF NOT EXISTS (SELECT 1 FROM [dbo].[mesas] WHERE id = 10) INSERT INTO [dbo].[mesas] (id, nombre, id_salon, posicion, estado) VALUES (10, '10', 1, '{"x": 580, "y": 220}', 'libre');
    SET IDENTITY_INSERT [dbo].[mesas] OFF;
END
GO
