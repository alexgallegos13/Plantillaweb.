package com.example.plantillaweb.dao;

import com.example.plantillaweb.controller.RepartidorServlet.SolicitudRetiro;
import com.example.plantillaweb.config.Conexion;

import java.sql.*;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;

public class RepartidorRetiroDAO {

    private static volatile boolean tablaVerificada = false;
    private static final DateTimeFormatter FMT = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm:ss");

    private void asegurarTabla(Connection cn) throws SQLException {
        if (tablaVerificada) return;
        synchronized (RepartidorRetiroDAO.class) {
            if (tablaVerificada) return;
            String sql = "IF OBJECT_ID('dbo.repartidor_retiros', 'U') IS NULL "
                    + "CREATE TABLE dbo.repartidor_retiros ("
                    + "id INT IDENTITY(1,1) PRIMARY KEY, "
                    + "email VARCHAR(150) NOT NULL, "
                    + "nombre VARCHAR(150) NOT NULL, "
                    + "telefono_yape VARCHAR(30) NOT NULL, "
                    + "monto DECIMAL(10,2) NOT NULL, "
                    + "estado VARCHAR(20) NOT NULL DEFAULT 'PENDIENTE', "
                    + "fecha_solicitud VARCHAR(30) NOT NULL, "
                    + "fecha_pago VARCHAR(30) NULL, "
                    + "codigo_operacion VARCHAR(100) NULL, "
                    + "notificado BIT NOT NULL DEFAULT 0"
                    + ")";
            try (Statement st = cn.createStatement()) {
                st.execute(sql);
            }
            tablaVerificada = true;
        }
    }

    public void crearSolicitud(String email, String nombre, String telefonoYape, double monto) throws SQLException {
        String fecha = LocalDateTime.now().format(FMT);
        try (Connection cn = Conexion.getConnection()) {
            asegurarTabla(cn);
            String sql = "INSERT INTO dbo.repartidor_retiros (email, nombre, telefono_yape, monto, estado, fecha_solicitud, notificado) "
                    + "VALUES (?, ?, ?, ?, 'PENDIENTE', ?, 0)";
            try (PreparedStatement ps = cn.prepareStatement(sql)) {
                ps.setString(1, email.trim().toLowerCase());
                ps.setString(2, nombre);
                ps.setString(3, telefonoYape.trim());
                ps.setDouble(4, monto);
                ps.setString(5, fecha);
                ps.executeUpdate();
            }
        }
    }

    public double getMontoComprometido(String email) throws SQLException {
        if (email == null || email.isBlank()) return 0.0;
        try (Connection cn = Conexion.getConnection()) {
            asegurarTabla(cn);
            String sql = "SELECT ISNULL(SUM(monto), 0) FROM dbo.repartidor_retiros WHERE email = ? AND estado IN ('PENDIENTE', 'PAGADO')";
            try (PreparedStatement ps = cn.prepareStatement(sql)) {
                ps.setString(1, email.trim().toLowerCase());
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) return rs.getDouble(1);
                }
            }
        }
        return 0.0;
    }

    public List<SolicitudRetiro> listarTodas() throws SQLException {
        List<SolicitudRetiro> lista = new ArrayList<>();
        try (Connection cn = Conexion.getConnection()) {
            asegurarTabla(cn);
            String sql = "SELECT id, email, nombre, telefono_yape, monto, estado, fecha_solicitud, fecha_pago, codigo_operacion, notificado "
                    + "FROM dbo.repartidor_retiros ORDER BY id DESC";
            try (PreparedStatement ps = cn.prepareStatement(sql);
                 ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    lista.add(mapear(rs));
                }
            }
        }
        return lista;
    }

    public List<SolicitudRetiro> listarNotificacionesNoVistas(String email) throws SQLException {
        List<SolicitudRetiro> lista = new ArrayList<>();
        if (email == null || email.isBlank()) return lista;
        try (Connection cn = Conexion.getConnection()) {
            asegurarTabla(cn);
            String sql = "SELECT id, email, nombre, telefono_yape, monto, estado, fecha_solicitud, fecha_pago, codigo_operacion, notificado "
                    + "FROM dbo.repartidor_retiros WHERE email = ? AND estado = 'PAGADO' AND notificado = 0 ORDER BY id DESC";
            try (PreparedStatement ps = cn.prepareStatement(sql)) {
                ps.setString(1, email.trim().toLowerCase());
                try (ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        lista.add(mapear(rs));
                    }
                }
            }
        }
        return lista;
    }

    public boolean marcarPagado(int id, String codigoOp) throws SQLException {
        String fecha = LocalDateTime.now().format(FMT);
        try (Connection cn = Conexion.getConnection()) {
            asegurarTabla(cn);
            String sql = "UPDATE dbo.repartidor_retiros SET estado = 'PAGADO', fecha_pago = ?, codigo_operacion = ? "
                    + "WHERE id = ? AND estado = 'PENDIENTE'";
            try (PreparedStatement ps = cn.prepareStatement(sql)) {
                ps.setString(1, fecha);
                ps.setString(2, codigoOp != null ? codigoOp.trim() : "");
                ps.setInt(3, id);
                return ps.executeUpdate() > 0;
            }
        }
    }

    public void marcarNotificacionVista(int id, String email) throws SQLException {
        try (Connection cn = Conexion.getConnection()) {
            asegurarTabla(cn);
            String sql = "UPDATE dbo.repartidor_retiros SET notificado = 1 WHERE id = ? AND email = ?";
            try (PreparedStatement ps = cn.prepareStatement(sql)) {
                ps.setInt(1, id);
                ps.setString(2, email.trim().toLowerCase());
                ps.executeUpdate();
            }
        }
    }

    public void borrarTodasNotificaciones(String email) throws SQLException {
        try (Connection cn = Conexion.getConnection()) {
            asegurarTabla(cn);
            String sql = "UPDATE dbo.repartidor_retiros SET notificado = 1 WHERE email = ? AND estado = 'PAGADO'";
            try (PreparedStatement ps = cn.prepareStatement(sql)) {
                ps.setString(1, email.trim().toLowerCase());
                ps.executeUpdate();
            }
        }
    }

    private SolicitudRetiro mapear(ResultSet rs) throws SQLException {
        SolicitudRetiro s = new SolicitudRetiro(
                rs.getInt("id"),
                rs.getString("email"),
                rs.getString("nombre"),
                rs.getString("telefono_yape"),
                rs.getDouble("monto")
        );
        s.estado = rs.getString("estado");
        s.fechaSolicitud = rs.getString("fecha_solicitud");
        s.fechaPago = rs.getString("fecha_pago") != null ? rs.getString("fecha_pago") : "";
        s.codigoOperacion = rs.getString("codigo_operacion") != null ? rs.getString("codigo_operacion") : "";
        s.notificado = rs.getBoolean("notificado");
        return s;
    }
}
