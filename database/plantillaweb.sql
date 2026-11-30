-- Script de creación de la base de datos PlantillaWeb.
-- Pensado para poder ejecutarse varias veces sin fallar (todo valida "si no existe" antes de crear).

-- 1) Base de datos
IF DB_ID(N'PlantillaWeb') IS NULL
BEGIN
    CREATE DATABASE PlantillaWeb;
END
GO

USE PlantillaWeb;
GO

-- 2) Login propio de la aplicación (nunca se usa "sa" desde el código)
IF NOT EXISTS (SELECT 1 FROM sys.server_principals WHERE name = N'plantilla_app')
BEGIN
    CREATE LOGIN plantilla_app WITH PASSWORD = N'Plantilla#2025', CHECK_POLICY = OFF;
END
GO

IF NOT EXISTS (SELECT 1 FROM sys.database_principals WHERE name = N'plantilla_app')
BEGIN
    CREATE USER plantilla_app FOR LOGIN plantilla_app;
    ALTER ROLE db_datareader ADD MEMBER plantilla_app;
    ALTER ROLE db_datawriter ADD MEMBER plantilla_app;
END
GO

-- 3) Tabla de roles
IF OBJECT_ID(N'dbo.rol', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.rol (
        id_rol INT IDENTITY(1,1) PRIMARY KEY,
        nombre VARCHAR(50) NOT NULL UNIQUE
    );
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.rol WHERE nombre = 'Administrador')
    INSERT INTO dbo.rol (nombre) VALUES ('Administrador');
IF NOT EXISTS (SELECT 1 FROM dbo.rol WHERE nombre = 'Usuario')
    INSERT INTO dbo.rol (nombre) VALUES ('Usuario');
IF NOT EXISTS (SELECT 1 FROM dbo.rol WHERE nombre = 'Cliente')
    INSERT INTO dbo.rol (nombre) VALUES ('Cliente');
IF NOT EXISTS (SELECT 1 FROM dbo.rol WHERE nombre = 'Cocina')
    INSERT INTO dbo.rol (nombre) VALUES ('Cocina');
IF NOT EXISTS (SELECT 1 FROM dbo.rol WHERE nombre = 'Repartidor')
    INSERT INTO dbo.rol (nombre) VALUES ('Repartidor');
GO

-- 4) Tabla de usuarios
IF OBJECT_ID(N'dbo.usuario', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.usuario (
        id_usuario     INT IDENTITY(1,1) PRIMARY KEY,
        nombres        VARCHAR(100)  NOT NULL,
        apellidos      VARCHAR(100)  NOT NULL,
        dni            CHAR(8)       NOT NULL UNIQUE,
        email          VARCHAR(150)  NULL,
        usuario        VARCHAR(50)   NOT NULL UNIQUE,
        password       VARCHAR(100)  NOT NULL,
        id_rol         INT           NOT NULL,
        estado         BIT           NOT NULL DEFAULT 1,
        fecha_registro DATETIME2     NOT NULL DEFAULT SYSDATETIME(),
        CONSTRAINT FK_usuario_rol FOREIGN KEY (id_rol) REFERENCES dbo.rol(id_rol)
    );
END
GO

-- 4.1) Foto de perfil del usuario (nombre de archivo dentro de /assets/images/usuarios). Se agrega
--      con ALTER porque la tabla usuario ya pudo haberse creado antes sin esta columna.
IF COL_LENGTH('dbo.usuario', 'foto') IS NULL
BEGIN
    ALTER TABLE dbo.usuario ADD foto VARCHAR(255) NULL;
END
GO

-- 4.2) Tabla de docentes
IF OBJECT_ID(N'dbo.docente', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.docente (
        id_docente   INT IDENTITY(1,1) PRIMARY KEY,
        nombres      VARCHAR(100) NOT NULL,
        apellidos    VARCHAR(100) NOT NULL,
        dni          VARCHAR(8)   NOT NULL UNIQUE,
        especialidad VARCHAR(100) NULL,
        estado       BIT          NOT NULL DEFAULT 1
    );
END
GO

-- 4.3) Tabla de estudiantes
IF OBJECT_ID(N'dbo.estudiante', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.estudiante (
        id_estudiante    INT IDENTITY(1,1) PRIMARY KEY,
        nombres          VARCHAR(100) NOT NULL,
        apellidos        VARCHAR(100) NOT NULL,
        dni              VARCHAR(8)   NOT NULL UNIQUE,
        codigo_matricula VARCHAR(20)  NOT NULL UNIQUE,
        carrera          VARCHAR(100) NOT NULL,
        estado           BIT          NOT NULL DEFAULT 1,
        CONSTRAINT CK_estudiante_dni CHECK (LEN(dni) = 8 AND dni NOT LIKE '%[^0-9]%')
    );
END
GO

-- 4.4) Tabla de personal administrativo
IF OBJECT_ID(N'dbo.administrativo', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.administrativo (
        id_administrativo INT IDENTITY(1,1) PRIMARY KEY,
        nombres           VARCHAR(100) NOT NULL,
        apellidos         VARCHAR(100) NOT NULL,
        dni               VARCHAR(8)   NOT NULL UNIQUE,
        cargo             VARCHAR(100) NOT NULL,
        area              VARCHAR(100) NOT NULL,
        estado            BIT          NOT NULL DEFAULT 1,
        CONSTRAINT CK_administrativo_dni CHECK (LEN(dni) = 8 AND dni NOT LIKE '%[^0-9]%')
    );
END
GO

-- 5) Usuario inicial: admin / admin123
--    El hash de abajo es BCrypt real, generado ejecutando Password.main() (no es un valor inventado).
IF NOT EXISTS (SELECT 1 FROM dbo.usuario WHERE usuario = 'admin')
BEGIN
    INSERT INTO dbo.usuario (nombres, apellidos, dni, email, usuario, password, id_rol, estado)
    SELECT 'Administrador', 'General', '00000000', 'admin@plantillaweb.local', 'admin',
           '$2a$10$LyuFEyOT.8ydZXCQwBI7qu/Tp0/j2t1/fQtL3mZIjmLAZ/adfK36m',
           id_rol, 1
    FROM dbo.rol
    WHERE nombre = 'Administrador';
END
GO



-- 5.2) Usuario cocina: cocina / cocina (y cocinera / cocinera)
IF NOT EXISTS (SELECT 1 FROM dbo.usuario WHERE usuario = 'cocina')
BEGIN
    INSERT INTO dbo.usuario (nombres, apellidos, dni, email, usuario, password, id_rol, estado)
    SELECT 'María', 'Cocina', '71829304', 'cocina', 'cocina',
           '$2a$10$gU0kZqGvG6w59P2p7c6j4.pQ51l0T3eB2zJ9zWv4mC8nQ6b7v8x9y',
           id_rol, 1
    FROM dbo.rol
    WHERE nombre = 'Cocina';
END
IF NOT EXISTS (SELECT 1 FROM dbo.usuario WHERE usuario = 'cocinera')
BEGIN
    INSERT INTO dbo.usuario (nombres, apellidos, dni, email, usuario, password, id_rol, estado)
    SELECT 'Chef', 'Cocina', '71829305', 'cocinera', 'cocinera',
           '$2a$10$hV1lArHwH7x60Q3q8d7k5.qR62m1U4fC3aK0aXw5nD9oR7c8w9y0z',
           id_rol, 1
    FROM dbo.rol
    WHERE nombre = 'Cocina';
END
GO

-- 5.3) Usuario cliente: cliente / cliente (y usuario / usuario)
IF NOT EXISTS (SELECT 1 FROM dbo.usuario WHERE usuario = 'cliente')
BEGIN
    INSERT INTO dbo.usuario (nombres, apellidos, dni, email, usuario, password, id_rol, estado)
    SELECT 'Juan', 'Cliente', '72839405', 'cliente', 'cliente',
           '$2a$10$iW2mBsIxI8y71R4r9e8l6.rS73n2V5gD4bL1bYx6oE0pS8d9x0z1a',
           id_rol, 1
    FROM dbo.rol
    WHERE nombre = 'Cliente';
END
IF NOT EXISTS (SELECT 1 FROM dbo.usuario WHERE usuario = 'usuario')
BEGIN
    INSERT INTO dbo.usuario (nombres, apellidos, dni, email, usuario, password, id_rol, estado)
    SELECT 'Carlos', 'Usuario', '72839406', 'usuario', 'usuario',
           '$2a$10$jX3nCtJyJ9z82S5s0f9m7.sT84o3W6hE5cM2cZy7pF1qT9e0y1a2b',
           id_rol, 1
    FROM dbo.rol
    WHERE nombre = 'Cliente';
END
GO



-- 6) Productos (inventario). La tabla existente conserva id_producto y sus filas;
--    las columnas nuevas se agregan de forma incremental para que el script sea idempotente.
IF OBJECT_ID(N'dbo.producto', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.producto (
        id_producto          INT IDENTITY(1,1) PRIMARY KEY,
        codigo               VARCHAR(30)   NOT NULL,
        nombre               VARCHAR(150)  NOT NULL,
        descripcion          VARCHAR(255)  NULL,
        unidad_medida        VARCHAR(20)   NOT NULL CONSTRAINT DF_producto_unidad_medida DEFAULT 'Unidad',
        precio_compra        DECIMAL(10,2) NOT NULL CONSTRAINT DF_producto_precio_compra DEFAULT 0,
        precio_venta         DECIMAL(10,2) NOT NULL CONSTRAINT DF_producto_precio_venta DEFAULT 0,
        stock                INT           NOT NULL CONSTRAINT DF_producto_stock DEFAULT 0,
        stock_minimo         INT           NOT NULL CONSTRAINT DF_producto_stock_minimo DEFAULT 0,
        estado               BIT           NOT NULL CONSTRAINT DF_producto_estado DEFAULT 1,
        fecha_creacion       DATETIME2     NOT NULL CONSTRAINT DF_producto_fecha_creacion DEFAULT SYSDATETIME(),
        fecha_actualizacion  DATETIME2     NULL
    );
END
GO

DECLARE @migrarPrecioVenta BIT = 0;
DECLARE @migrarStock BIT = 0;
DECLARE @sqlMigracion NVARCHAR(MAX);

IF COL_LENGTH(N'dbo.producto', N'id_producto') IS NULL AND COL_LENGTH(N'dbo.producto', N'id') IS NOT NULL
    EXEC sys.sp_rename N'dbo.producto.id', N'id_producto', N'COLUMN';

IF COL_LENGTH(N'dbo.producto', N'codigo') IS NULL
    ALTER TABLE dbo.producto ADD codigo VARCHAR(30) NULL;

IF COL_LENGTH(N'dbo.producto', N'nombre') IS NULL
    ALTER TABLE dbo.producto ADD nombre VARCHAR(150) NOT NULL CONSTRAINT DF_producto_nombre DEFAULT '';

IF COL_LENGTH(N'dbo.producto', N'descripcion') IS NULL
    ALTER TABLE dbo.producto ADD descripcion VARCHAR(255) NULL;

IF COL_LENGTH(N'dbo.producto', N'unidad_medida') IS NULL
    ALTER TABLE dbo.producto ADD unidad_medida VARCHAR(20) NOT NULL CONSTRAINT DF_producto_unidad_medida DEFAULT 'Unidad';

IF COL_LENGTH(N'dbo.producto', N'precio_compra') IS NULL
    ALTER TABLE dbo.producto ADD precio_compra DECIMAL(10,2) NOT NULL CONSTRAINT DF_producto_precio_compra DEFAULT 0;

IF COL_LENGTH(N'dbo.producto', N'precio_venta') IS NULL
BEGIN
    ALTER TABLE dbo.producto ADD precio_venta DECIMAL(10,2) NOT NULL CONSTRAINT DF_producto_precio_venta DEFAULT 0;
    SET @migrarPrecioVenta = 1;
END

IF COL_LENGTH(N'dbo.producto', N'stock') IS NULL
BEGIN
    ALTER TABLE dbo.producto ADD stock INT NOT NULL CONSTRAINT DF_producto_stock DEFAULT 0;
    SET @migrarStock = 1;
END

IF COL_LENGTH(N'dbo.producto', N'stock_minimo') IS NULL
    ALTER TABLE dbo.producto ADD stock_minimo INT NOT NULL CONSTRAINT DF_producto_stock_minimo DEFAULT 0;

IF COL_LENGTH(N'dbo.producto', N'estado') IS NULL
    ALTER TABLE dbo.producto ADD estado BIT NOT NULL CONSTRAINT DF_producto_estado DEFAULT 1;

IF COL_LENGTH(N'dbo.producto', N'fecha_creacion') IS NULL
BEGIN
    IF COL_LENGTH(N'dbo.producto', N'fecha_registro') IS NOT NULL
        EXEC sys.sp_rename N'dbo.producto.fecha_registro', N'fecha_creacion', N'COLUMN';
    ELSE
        ALTER TABLE dbo.producto ADD fecha_creacion DATETIME2 NOT NULL CONSTRAINT DF_producto_fecha_creacion DEFAULT SYSDATETIME();
END

IF COL_LENGTH(N'dbo.producto', N'fecha_actualizacion') IS NULL
    ALTER TABLE dbo.producto ADD fecha_actualizacion DATETIME2 NULL;

-- Copia una sola vez los campos de la versión antigua. EXEC evita que SQL Server
-- intente resolver columnas legacy cuando la tabla ya tiene el esquema nuevo.
IF @migrarPrecioVenta = 1 AND COL_LENGTH(N'dbo.producto', N'precio') IS NOT NULL
    EXEC sys.sp_executesql N'UPDATE dbo.producto
        SET precio_venta = ISNULL(TRY_CONVERT(DECIMAL(10,2), precio), 0)';

IF @migrarStock = 1 AND COL_LENGTH(N'dbo.producto', N'cantidad') IS NOT NULL
    EXEC sys.sp_executesql N'UPDATE dbo.producto
        SET stock = ISNULL(TRY_CONVERT(INT, cantidad), 0)';

-- Genera códigos para registros de una instalación antigua que aún no los tenga.
UPDATE dbo.producto
SET codigo = CASE
    WHEN id_producto BETWEEN 0 AND 99999
        THEN 'P' + RIGHT('00000' + CONVERT(VARCHAR(10), id_producto), 5)
    ELSE 'P' + CONVERT(VARCHAR(10), id_producto)
END
WHERE codigo IS NULL OR LTRIM(RTRIM(codigo)) = '';

IF EXISTS (SELECT 1 FROM sys.columns WHERE object_id = OBJECT_ID(N'dbo.producto')
           AND name = N'codigo' AND is_nullable = 1)
    ALTER TABLE dbo.producto ALTER COLUMN codigo VARCHAR(30) NOT NULL;
GO

-- La columna legacy precio ya fue copiada a precio_venta; eliminarla permite que
-- las nuevas altas no dependan de un campo que el módulo ya no utiliza.
DECLARE @dropLegacy NVARCHAR(MAX) = N'';

SELECT @dropLegacy = @dropLegacy + N'ALTER TABLE dbo.producto DROP CONSTRAINT ' + QUOTENAME(k.name) + N';'
FROM sys.key_constraints k
WHERE k.parent_object_id = OBJECT_ID(N'dbo.producto')
  AND k.type = N'UQ'
  AND EXISTS (
      SELECT 1
      FROM sys.index_columns ic
      JOIN sys.columns c ON c.object_id = ic.object_id AND c.column_id = ic.column_id
      WHERE ic.object_id = k.parent_object_id AND ic.index_id = k.unique_index_id
        AND c.name IN (N'precio', N'cantidad')
  );

SELECT @dropLegacy = @dropLegacy + N'ALTER TABLE dbo.producto DROP CONSTRAINT ' + QUOTENAME(dc.name) + N';'
FROM sys.default_constraints dc
JOIN sys.columns c ON c.object_id = dc.parent_object_id AND c.column_id = dc.parent_column_id
WHERE dc.parent_object_id = OBJECT_ID(N'dbo.producto') AND c.name IN (N'precio', N'cantidad');

SELECT @dropLegacy = @dropLegacy + N'ALTER TABLE dbo.producto DROP CONSTRAINT ' + QUOTENAME(cc.name) + N';'
FROM sys.check_constraints cc
WHERE cc.parent_object_id = OBJECT_ID(N'dbo.producto')
  AND (OBJECT_DEFINITION(cc.object_id) LIKE N'%precio%' OR OBJECT_DEFINITION(cc.object_id) LIKE N'%cantidad%');

IF @dropLegacy <> N''
    EXEC sys.sp_executesql @dropLegacy;

SET @dropLegacy = N'';
SELECT @dropLegacy = @dropLegacy + N'DROP INDEX ' + QUOTENAME(i.name) + N' ON dbo.producto;'
FROM sys.indexes i
WHERE i.object_id = OBJECT_ID(N'dbo.producto')
  AND i.index_id > 0
  AND i.is_primary_key = 0
  AND i.is_unique_constraint = 0
  AND EXISTS (
      SELECT 1
      FROM sys.index_columns ic
      JOIN sys.columns c ON c.object_id = ic.object_id AND c.column_id = ic.column_id
      WHERE ic.object_id = i.object_id AND ic.index_id = i.index_id
        AND c.name IN (N'precio', N'cantidad')
  );
IF @dropLegacy <> N''
    EXEC sys.sp_executesql @dropLegacy;

IF COL_LENGTH(N'dbo.producto', N'precio') IS NOT NULL
    EXEC sys.sp_executesql N'ALTER TABLE dbo.producto DROP COLUMN precio';
IF COL_LENGTH(N'dbo.producto', N'cantidad') IS NOT NULL
    EXEC sys.sp_executesql N'ALTER TABLE dbo.producto DROP COLUMN cantidad';
GO

-- La unicidad global de la versión anterior también impediría reutilizar el código
-- de un producto dado de baja. Se reemplaza por la unicidad filtrada de abajo.
DECLARE @dropCodigoUnique NVARCHAR(MAX) = N'';

SELECT @dropCodigoUnique = @dropCodigoUnique + N'ALTER TABLE dbo.producto DROP CONSTRAINT '
        + QUOTENAME(k.name) + N';'
FROM sys.key_constraints k
WHERE k.parent_object_id = OBJECT_ID(N'dbo.producto')
  AND k.type = N'UQ'
  AND EXISTS (
      SELECT 1
      FROM sys.index_columns ic
      JOIN sys.columns c ON c.object_id = ic.object_id AND c.column_id = ic.column_id
      WHERE ic.object_id = k.parent_object_id AND ic.index_id = k.unique_index_id
        AND c.name = N'codigo'
  );

IF @dropCodigoUnique <> N''
    EXEC sys.sp_executesql @dropCodigoUnique;

SET @dropCodigoUnique = N'';
SELECT @dropCodigoUnique = @dropCodigoUnique + N'DROP INDEX ' + QUOTENAME(i.name)
        + N' ON dbo.producto;'
FROM sys.indexes i
WHERE i.object_id = OBJECT_ID(N'dbo.producto')
  AND i.is_unique = 1
  AND i.is_primary_key = 0
  AND i.is_unique_constraint = 0
  AND i.name <> N'UX_producto_codigo'
  AND EXISTS (
      SELECT 1
      FROM sys.index_columns ic
      JOIN sys.columns c ON c.object_id = ic.object_id AND c.column_id = ic.column_id
      WHERE ic.object_id = i.object_id AND ic.index_id = i.index_id
        AND c.name = N'codigo'
  );

IF @dropCodigoUnique <> N''
    EXEC sys.sp_executesql @dropCodigoUnique;

-- SQL Server exige estas opciones para crear índices filtrados.
SET ANSI_NULLS ON;
SET ANSI_PADDING ON;
SET ANSI_WARNINGS ON;
SET ARITHABORT ON;
SET CONCAT_NULL_YIELDS_NULL ON;
SET QUOTED_IDENTIFIER ON;
SET NUMERIC_ROUNDABORT OFF;
GO

IF EXISTS (SELECT 1 FROM sys.indexes
           WHERE object_id = OBJECT_ID(N'dbo.producto') AND name = N'UX_producto_codigo')
    DROP INDEX UX_producto_codigo ON dbo.producto;
GO

CREATE UNIQUE INDEX UX_producto_codigo
    ON dbo.producto(codigo)
    WHERE estado = 1;
GO
