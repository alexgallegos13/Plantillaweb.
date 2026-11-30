package com.example.plantillaweb.config;

import com.microsoft.sqlserver.jdbc.SQLServerDataSource;

import java.sql.Connection;
import java.sql.SQLException;

/**
 * Punto único de acceso a la base de datos.
 * Cada llamada crea una conexión nueva para no reutilizar conexiones obsoletas cuando
 * SQL Server se reinicia o cierra sesiones inactivas.
 * Los valores por defecto apuntan al usuario de aplicación creado por database/plantillaweb.sql;
 * además se permiten sobreescribir con variables de entorno para no dejar credenciales fijas en
 * el código fuente.
 */
public class Conexion {

    private static final String HOST = getenv("DB_HOST", "localhost");
    private static final int PORT = Integer.parseInt(getenv("DB_PORT", "1433"));
    private static final String DATABASE = getenv("DB_NAME", "PlantillaWeb");
    private static final String USER = getenv("DB_USER", "plantilla_app");
    private static final String PASSWORD = getenv("DB_PASSWORD", "Plantilla#2025");

    private Conexion() {
        // Clase de utilidad: no se instancia
    }

    /** Abre una conexión que el llamador debe cerrar con try-with-resources. */
    public static Connection getConnection() throws SQLException {
        return crearConexionReal();
    }

    private static String getenv(String nombre, String valorPorDefecto) {
        String valor = System.getenv(nombre);
        return valor == null || valor.isBlank() ? valorPorDefecto : valor;
    }

    private static Connection crearConexionReal() throws SQLException {
        SQLServerDataSource dataSource = new SQLServerDataSource();
        dataSource.setServerName(HOST);
        dataSource.setPortNumber(PORT);
        dataSource.setDatabaseName(DATABASE);
        dataSource.setUser(USER);
        dataSource.setPassword(PASSWORD);
        dataSource.setEncrypt("true");
        dataSource.setTrustServerCertificate(true);
        return dataSource.getConnection();
    }
}
