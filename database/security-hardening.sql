-- =============================================================================
-- FASTORDER PE - SCRIPT DE HARDENING Y BLINDAJE DE SEGURIDAD DEFENSIVA (SQL SERVER)
-- =============================================================================
-- Instrucciones de ejecución:
-- Ejecutar en SQL Server Management Studio (SSMS) o Azure Data Studio como 'sa'
-- o usuario con rol 'sysadmin'.
-- =============================================================================

USE master;
GO

PRINT '=======================================================';
PRINT '1. DESHABILITANDO PROCEDIMIENTOS PELIGROSOS DEL SISTEMA';
PRINT '=======================================================';

-- Deshabilitar xp_cmdshell (Ejecución de comandos del sistema operativo)
EXEC sp_configure 'show advanced options', 1;
RECONFIGURE WITH OVERRIDE;
EXEC sp_configure 'xp_cmdshell', 0;
RECONFIGURE WITH OVERRIDE;
EXEC sp_configure 'show advanced options', 0;
RECONFIGURE WITH OVERRIDE;
PRINT '[-] xp_cmdshell ha sido deshabilitado correctamente.';
GO

-- Bloquear ejecución pública de utilidades de OLE / Registry
BEGIN TRY
    REVOKE EXECUTE ON xp_dirtree TO public;
    REVOKE EXECUTE ON xp_regread TO public;
    REVOKE EXECUTE ON sp_OACreate TO public;
    PRINT '[-] Permisos públicos revocados sobre xp_dirtree, xp_regread y OLE Automation.';
END TRY
BEGIN CATCH
    PRINT '[!] Nota: Procedimientos OLE no configurados o permisos ya restringidos.';
END CATCH
GO

PRINT '=======================================================';
PRINT '2. CREACIÓN DE USUARIO CON PRINCIPIO DE MENOR PRIVILEGIO';
PRINT '=======================================================';

-- Crear Login exclusivo para la aplicación Java (evitar usar 'sa')
IF NOT EXISTS (SELECT * FROM sys.server_principals WHERE name = 'app_java_user')
BEGIN
    CREATE LOGIN app_java_user 
    WITH PASSWORD = 'CambiaEstaClavePorUnaMuyFuerte_2026!',
         CHECK_EXPIRATION = ON,
         CHECK_POLICY = ON;
    PRINT '[+] Login app_java_user creado exitosamente.';
END
ELSE
BEGIN
    PRINT '[*] Login app_java_user ya existe en el servidor.';
END
GO

USE PlantillaWebDB;
GO

-- Crear Usuario en la base de datos vinculado al Login
IF NOT EXISTS (SELECT * FROM sys.database_principals WHERE name = 'app_java_user')
BEGIN
    CREATE USER app_java_user FOR LOGIN app_java_user;
    PRINT '[+] Usuario app_java_user creado en la base de datos PlantillaWebDB.';
END
GO

PRINT '=======================================================';
PRINT '3. ASIGNACIÓN ESTRICTA DE PRIVILEGIOS MÍNIMOS DML';
PRINT '=======================================================';

-- Conceder ÚNICAMENTE lectura y escritura de datos
ALTER ROLE db_datareader ADD MEMBER app_java_user;
ALTER ROLE db_datawriter ADD MEMBER app_java_user;
PRINT '[+] Roles db_datareader y db_datawriter asignados.';

-- Denegar expresamente cualquier instrucción DDL (DROP, ALTER, CREATE)
DENY ALTER ANY SCHEMA TO app_java_user;
DENY CREATE TABLE TO app_java_user;
DENY CREATE PROCEDURE TO app_java_user;
DENY CREATE VIEW TO app_java_user;
DENY CREATE FUNCTION TO app_java_user;
PRINT '[+] Privilegios de definición (DDL) denegados expresamente.';
GO

PRINT '=======================================================';
PRINT '4. CADENA DE CONEXIÓN RECOMENDADA EN JAVA (SSL/TLS):';
PRINT '=======================================================';
PRINT 'jdbc:sqlserver://localhost:1433;databaseName=PlantillaWebDB;encrypt=true;trustServerCertificate=false;user=app_java_user;password=...;';
PRINT '=======================================================';
GO
