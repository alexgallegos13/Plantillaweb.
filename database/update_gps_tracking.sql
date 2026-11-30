-- =====================================================================================
-- FASTORDER - MIGRACIÓN GPS EN TIEMPO REAL REPARTIDOR & PEDIDOS ACTIVOS
-- Base de datos: Plantillaweb (SQL Server)
-- =====================================================================================

-- 1. Columnas de telemetría GPS en la tabla de pedidos (seguimiento en vivo por pedido)
IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID('dbo.pedido') AND name = 'latitud_actual')
BEGIN
    ALTER TABLE dbo.pedido ADD latitud_actual DECIMAL(10, 7) NULL;
END;

IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID('dbo.pedido') AND name = 'longitud_actual')
BEGIN
    ALTER TABLE dbo.pedido ADD longitud_actual DECIMAL(10, 7) NULL;
END;

IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID('dbo.pedido') AND name = 'ultima_actualizacion_gps')
BEGIN
    ALTER TABLE dbo.pedido ADD ultima_actualizacion_gps DATETIME2 NULL;
END;

-- 2. Columnas de telemetría GPS en la tabla de repartidores (perfil y posición del repartidor)
IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID('dbo.repartidor_postulacion') AND name = 'latitud_actual')
BEGIN
    ALTER TABLE dbo.repartidor_postulacion ADD latitud_actual DECIMAL(10, 7) NULL;
END;

IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID('dbo.repartidor_postulacion') AND name = 'longitud_actual')
BEGIN
    ALTER TABLE dbo.repartidor_postulacion ADD longitud_actual DECIMAL(10, 7) NULL;
END;

IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID('dbo.repartidor_postulacion') AND name = 'ultima_actualizacion_gps')
BEGIN
    ALTER TABLE dbo.repartidor_postulacion ADD ultima_actualizacion_gps DATETIME2 NULL;
END;
GO
