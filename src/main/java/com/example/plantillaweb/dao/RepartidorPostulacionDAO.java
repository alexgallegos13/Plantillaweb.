package com.example.plantillaweb.dao;

import com.example.plantillaweb.config.Conexion;
import com.example.plantillaweb.model.RepartidorPostulacion;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

public class RepartidorPostulacionDAO {

    public boolean insertar(RepartidorPostulacion p) throws SQLException {
        String sql = "INSERT INTO dbo.repartidor_postulacion " +
                "(id_usuario, email, nombres, apellidos, telefono, edad, tipo_documento, numero_documento, " +
                " tipo_vehiculo, licencia_conducir, soat_vigente, tarjeta_propiedad_placa, " +
                " sistema_operativo_celular, tiene_internet_camara, banco_nombre, cuenta_bancaria, " +
                " numero_yape_plin, metodo_pago_preferido, ruc, cuenta_detracciones_bn, validado_peyarider, estado, fecha_registro) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, SYSDATETIME())";

        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            if (p.getIdUsuario() != null && p.getIdUsuario() > 0) {
                ps.setInt(1, p.getIdUsuario());
            } else {
                ps.setNull(1, java.sql.Types.INTEGER);
            }
            ps.setString(2, p.getEmail().trim().toLowerCase());
            ps.setString(3, p.getNombres().trim());
            ps.setString(4, p.getApellidos().trim());
            ps.setString(5, p.getTelefono().trim());
            ps.setInt(6, p.getEdad());
            ps.setString(7, p.getTipoDocumento().trim());
            ps.setString(8, p.getNumeroDocumento().trim());
            ps.setString(9, p.getTipoVehiculo().trim());
            ps.setString(10, p.getLicenciaConducir() != null ? p.getLicenciaConducir().trim() : null);
            ps.setString(11, p.getSoatVigente() != null ? p.getSoatVigente().trim() : null);
            ps.setString(12, p.getTarjetaPropiedadPlaca() != null ? p.getTarjetaPropiedadPlaca().trim() : null);
            ps.setString(13, p.getSistemaOperativoCelular() != null ? p.getSistemaOperativoCelular().trim() : "Android / iOS");
            ps.setBoolean(14, p.isTieneInternetCamara());
            ps.setString(15, p.getBancoNombre() != null ? p.getBancoNombre().trim() : "");
            ps.setString(16, p.getCuentaBancaria() != null ? p.getCuentaBancaria().trim() : "");
            ps.setString(17, p.getNumeroYapePlin() != null ? p.getNumeroYapePlin().trim() : "");
            ps.setString(18, p.getMetodoPagoPreferido() != null ? p.getMetodoPagoPreferido().trim() : "Yape / Plin");
            ps.setString(19, p.getRuc() != null ? p.getRuc().trim() : "");
            ps.setString(20, p.getCuentaDetraccionesBn() != null ? p.getCuentaDetraccionesBn().trim() : "");
            ps.setBoolean(21, p.isValidadoPeyarider());
            ps.setString(22, p.getEstado() != null ? p.getEstado().trim() : "Aprobado");

            int filas = ps.executeUpdate();
            if (filas > 0) {
                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) {
                        p.setIdPostulacion(rs.getInt(1));
                    }
                }
                return true;
            }
            return false;
        }
    }

    public List<RepartidorPostulacion> listarTodas() throws SQLException {
        String sql = "SELECT TOP 100 * FROM dbo.repartidor_postulacion ORDER BY id_postulacion DESC";
        List<RepartidorPostulacion> lista = new ArrayList<>();
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                lista.add(mapear(rs));
            }
        }
        return lista;
    }

    public RepartidorPostulacion buscarPorId(int id) throws SQLException {
        String sql = "SELECT * FROM dbo.repartidor_postulacion WHERE id_postulacion = ?";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapear(rs);
                }
            }
        }
        return null;
    }

    public RepartidorPostulacion buscarPorEmail(String email) throws SQLException {
        String sql = "SELECT * FROM dbo.repartidor_postulacion WHERE LOWER(email) = LOWER(?) ORDER BY id_postulacion DESC";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, email != null ? email.trim() : "");
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapear(rs);
                }
            }
        }
        return null;
    }

    public boolean existePorEmail(String email) throws SQLException {
        String sql = "SELECT 1 FROM dbo.repartidor_postulacion WHERE LOWER(email) = LOWER(?)";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, email != null ? email.trim() : "");
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        }
    }

    public int contarTotal() throws SQLException {
        String sql = "SELECT COUNT(*) FROM dbo.repartidor_postulacion";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            return rs.next() ? rs.getInt(1) : 0;
        }
    }

    private RepartidorPostulacion mapear(ResultSet rs) throws SQLException {
        RepartidorPostulacion p = new RepartidorPostulacion();
        p.setIdPostulacion(rs.getInt("id_postulacion"));
        int uid = rs.getInt("id_usuario");
        p.setIdUsuario(rs.wasNull() ? null : uid);
        p.setEmail(rs.getString("email"));
        p.setNombres(rs.getString("nombres"));
        p.setApellidos(rs.getString("apellidos"));
        p.setTelefono(rs.getString("telefono"));
        p.setEdad(rs.getInt("edad"));
        p.setTipoDocumento(rs.getString("tipo_documento"));
        p.setNumeroDocumento(rs.getString("numero_documento"));
        p.setTipoVehiculo(rs.getString("tipo_vehiculo"));
        p.setLicenciaConducir(rs.getString("licencia_conducir"));
        p.setSoatVigente(rs.getString("soat_vigente"));
        p.setTarjetaPropiedadPlaca(rs.getString("tarjeta_propiedad_placa"));
        p.setSistemaOperativoCelular(rs.getString("sistema_operativo_celular"));
        p.setTieneInternetCamara(rs.getBoolean("tiene_internet_camara"));
        p.setBancoNombre(rs.getString("banco_nombre"));
        p.setCuentaBancaria(rs.getString("cuenta_bancaria"));
        try {
            p.setNumeroYapePlin(rs.getString("numero_yape_plin"));
            p.setMetodoPagoPreferido(rs.getString("metodo_pago_preferido"));
        } catch (SQLException ignored) {}
        p.setRuc(rs.getString("ruc"));
        p.setCuentaDetraccionesBn(rs.getString("cuenta_detracciones_bn"));
        p.setValidadoPeyarider(rs.getBoolean("validado_peyarider"));
        p.setEstado(rs.getString("estado"));
        Timestamp ts = rs.getTimestamp("fecha_registro");
        if (ts != null) {
            p.setFechaRegistro(ts.toLocalDateTime());
        }
        return p;
    }
}
