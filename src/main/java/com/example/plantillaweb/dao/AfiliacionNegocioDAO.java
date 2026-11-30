package com.example.plantillaweb.dao;

import com.example.plantillaweb.config.Conexion;
import com.example.plantillaweb.model.AfiliacionNegocio;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

public class AfiliacionNegocioDAO {

    public List<AfiliacionNegocio> listarTodas() throws SQLException {
        String sql = "SELECT id_afiliacion, nombre, apellido, email, telefono, nombre_tienda, categoria, " +
                     "ISNULL(direccion, '') AS direccion, ISNULL(ruc, '') AS ruc, " +
                     "ISNULL(telefono_verificado, 0) AS telefono_verificado, fecha_registro, " +
                     "ISNULL(estado, 'Activo') AS estado, ISNULL(descripcion, '') AS descripcion, " +
                     "ISNULL(codigo_tienda, '') AS codigo_tienda, ISNULL(razon_social, '') AS razon_social, " +
                     "ISNULL(direccion_fiscal, '') AS direccion_fiscal, ISNULL(facebook_url, '') AS facebook_url, " +
                     "ISNULL(instagram_url, '') AS instagram_url, ISNULL(facebook_seguidores, 0) AS facebook_seguidores, " +
                     "ISNULL(instagram_seguidores, 0) AS instagram_seguidores, ISNULL(latitud, '') AS latitud, " +
                     "ISNULL(longitud, '') AS longitud, ISNULL(logo_url, '') AS logo_url, " +
                     "ISNULL(portada_url, '') AS portada_url, ISNULL(fachada_url, '') AS fachada_url, " +
                     "ISNULL(dni_anverso_url, '') AS dni_anverso_url, ISNULL(dni_reverso_url, '') AS dni_reverso_url, " +
                     "ISNULL(contrato_url, '') AS contrato_url " +
                     "FROM dbo.afiliacion_negocio ORDER BY id_afiliacion DESC";

        List<AfiliacionNegocio> lista = new ArrayList<>();
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                lista.add(mapearFila(rs));
            }
        }
        return lista;
    }

    public AfiliacionNegocio obtenerPorId(int id) throws SQLException {
        String sql = "SELECT id_afiliacion, nombre, apellido, email, telefono, nombre_tienda, categoria, " +
                     "ISNULL(direccion, '') AS direccion, ISNULL(ruc, '') AS ruc, " +
                     "ISNULL(telefono_verificado, 0) AS telefono_verificado, fecha_registro, " +
                     "ISNULL(estado, 'Activo') AS estado, ISNULL(descripcion, '') AS descripcion, " +
                     "ISNULL(codigo_tienda, '') AS codigo_tienda, ISNULL(razon_social, '') AS razon_social, " +
                     "ISNULL(direccion_fiscal, '') AS direccion_fiscal, ISNULL(facebook_url, '') AS facebook_url, " +
                     "ISNULL(instagram_url, '') AS instagram_url, ISNULL(facebook_seguidores, 0) AS facebook_seguidores, " +
                     "ISNULL(instagram_seguidores, 0) AS instagram_seguidores, ISNULL(latitud, '') AS latitud, " +
                     "ISNULL(longitud, '') AS longitud, ISNULL(logo_url, '') AS logo_url, " +
                     "ISNULL(portada_url, '') AS portada_url, ISNULL(fachada_url, '') AS fachada_url, " +
                     "ISNULL(dni_anverso_url, '') AS dni_anverso_url, ISNULL(dni_reverso_url, '') AS dni_reverso_url, " +
                     "ISNULL(contrato_url, '') AS contrato_url " +
                     "FROM dbo.afiliacion_negocio WHERE id_afiliacion = ?";

        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapearFila(rs);
                }
            }
        }
        return null;
    }

    public int contar() {
        String sql = "SELECT COUNT(*) FROM dbo.afiliacion_negocio";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            // Silencioso o log
        }
        return 0;
    }

    public int contarActivos() {
        String sql = "SELECT COUNT(*) FROM dbo.afiliacion_negocio WHERE LOWER(estado) = ?";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, "activo");
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            // Silencioso o log
        }
        return 0;
    }

    public boolean actualizarEstado(int idAfiliacion, String nuevoEstado) throws SQLException {
        String sql = "UPDATE dbo.afiliacion_negocio SET estado = ? WHERE id_afiliacion = ?";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, nuevoEstado);
            ps.setInt(2, idAfiliacion);
            return ps.executeUpdate() > 0;
        }
    }

    private AfiliacionNegocio mapearFila(ResultSet rs) throws SQLException {
        AfiliacionNegocio a = new AfiliacionNegocio();
        a.setIdAfiliacion(rs.getInt("id_afiliacion"));
        a.setNombre(rs.getString("nombre"));
        a.setApellido(rs.getString("apellido"));
        a.setEmail(rs.getString("email"));
        a.setTelefono(rs.getString("telefono"));
        a.setNombreTienda(rs.getString("nombre_tienda"));
        a.setCategoria(rs.getString("categoria"));
        a.setDireccion(rs.getString("direccion"));
        a.setRuc(rs.getString("ruc"));
        a.setTelefonoVerificado(rs.getBoolean("telefono_verificado"));
        
        Timestamp ts = rs.getTimestamp("fecha_registro");
        if (ts != null) {
            a.setFechaRegistro(ts.toLocalDateTime());
        } else {
            a.setFechaRegistro(LocalDateTime.now());
        }

        a.setEstado(rs.getString("estado"));
        a.setDescripcion(rs.getString("descripcion"));
        a.setCodigoTienda(rs.getString("codigo_tienda"));
        a.setRazonSocial(rs.getString("razon_social"));
        a.setDireccionFiscal(rs.getString("direccion_fiscal"));
        a.setFacebookUrl(rs.getString("facebook_url"));
        a.setInstagramUrl(rs.getString("instagram_url"));
        a.setFacebookSeguidores(rs.getInt("facebook_seguidores"));
        a.setInstagramSeguidores(rs.getInt("instagram_seguidores"));
        a.setLatitud(rs.getString("latitud"));
        a.setLongitud(rs.getString("longitud"));
        a.setLogoUrl(rs.getString("logo_url"));
        a.setPortadaUrl(rs.getString("portada_url"));
        a.setFachadaUrl(rs.getString("fachada_url"));
        a.setDniAnversoUrl(rs.getString("dni_anverso_url"));
        a.setDniReversoUrl(rs.getString("dni_reverso_url"));
        a.setContratoUrl(rs.getString("contrato_url"));
        return a;
    }
}
