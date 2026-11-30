package com.example.plantillaweb.dao;

import com.example.plantillaweb.config.Conexion;
import com.example.plantillaweb.model.Pedido;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

/**
 * Capa de acceso a datos para la tabla dbo.pedido en SQL Server.
 */
public class PedidoDAO {

    private static final String COLUMNAS =
            "id_pedido, numero, cliente, telefono, ubicacion, latitud, longitud, " +
            "productos_resumen, nota, total, metodo_pago, estado_pago, estado, tiempo_estimado, " +
            "comprobante, fecha_creacion, fecha_listo, fecha_entrega, " +
            "ISNULL(id_repartidor, 0) AS id_repartidor, ISNULL(codigo_entrega, '1234') AS codigo_entrega, " +
            "ISNULL(distancia_km, 2.1) AS distancia_km, ISNULL(tarifa_delivery, 5.00) AS tarifa_delivery, " +
            "ISNULL(propina, 0.00) AS propina, monto_efectivo_recibido, cambio_vuelto, " +
            "ISNULL(tipo_servicio, 'Restaurante') AS tipo_servicio, " +
            "ISNULL(restaurante_nombre, 'Chef Burgers Fastorder') AS restaurante_nombre, " +
            "ISNULL(restaurante_lat, -12.0682) AS restaurante_lat, ISNULL(restaurante_lng, -75.2098) AS restaurante_lng";

    public List<Pedido> listarCajero() throws SQLException {
        String sql = "SELECT TOP 100 " + COLUMNAS + " FROM dbo.pedido " +
                     "WHERE estado IN ('pago_pendiente', 'espera') " +
                     "ORDER BY CASE estado WHEN 'pago_pendiente' THEN 1 ELSE 2 END, id_pedido DESC";
        List<Pedido> lista = new ArrayList<>();
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                lista.add(mapear(rs));
            }
        }
        return lista;
    }

    public List<Pedido> listarCocina() throws SQLException {
        String sql = "SELECT TOP 100 " + COLUMNAS + " FROM dbo.pedido " +
                     "WHERE estado IN ('espera', 'preparando', 'listo') " +
                     "ORDER BY id_pedido DESC";
        List<Pedido> lista = new ArrayList<>();
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                lista.add(mapear(rs));
            }
        }
        return lista;
    }

    public List<Pedido> listarRepartidor() throws SQLException {
        String sql = "SELECT TOP 100 " + COLUMNAS + " FROM dbo.pedido " +
                     "WHERE estado IN ('listo', 'recogido', 'camino', 'entregado') " +
                     "ORDER BY CASE estado WHEN 'listo' THEN 1 WHEN 'recogido' THEN 2 WHEN 'camino' THEN 3 ELSE 4 END, id_pedido DESC";
        List<Pedido> lista = new ArrayList<>();
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                lista.add(mapear(rs));
            }
        }
        return lista;
    }

    public List<Pedido> listarTodos() throws SQLException {
        String sql = "SELECT p.id_pedido, p.numero, p.cliente, p.telefono, p.ubicacion, p.latitud, p.longitud, " +
                     "p.productos_resumen, p.nota, p.total, p.metodo_pago, p.estado_pago, p.estado, p.tiempo_estimado, " +
                     "p.comprobante, p.fecha_creacion, p.fecha_listo, p.fecha_entrega, u.foto AS foto_cliente, u.email AS email_cliente " +
                     "FROM dbo.pedido p " +
                     "LEFT JOIN dbo.usuario u ON LOWER(LTRIM(RTRIM(p.cliente))) = LOWER(LTRIM(RTRIM(u.nombres + ' ' + u.apellidos))) " +
                     "ORDER BY p.id_pedido DESC";
        List<Pedido> lista = new ArrayList<>();
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Pedido ped = mapear(rs);
                try {
                    String fc = rs.getString("foto_cliente");
                    if (fc != null && !fc.isBlank()) {
                        ped.setFotoCliente(fc);
                    }
                    String em = rs.getString("email_cliente");
                    if (em != null && !em.isBlank()) {
                        ped.setEmailCliente(em);
                    }
                } catch (SQLException ignored) {}
                lista.add(ped);
            }
        }
        return lista;
    }

    public Pedido buscarPorId(int id) throws SQLException {
        String sql = "SELECT " + COLUMNAS + " FROM dbo.pedido WHERE id_pedido = ?";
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

    public synchronized String generarSiguienteNumero() throws SQLException {
        String sql = "SELECT ISNULL(MAX(id_pedido), 0) + 1 FROM dbo.pedido";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            int next = rs.next() ? rs.getInt(1) : 1;
            return String.format("#%03d", next);
        }
    }

    public int insertar(Pedido p) throws SQLException {
        if (p.getNumero() == null || p.getNumero().isBlank()) {
            p.setNumero(generarSiguienteNumero());
        }
        String sql = "INSERT INTO dbo.pedido (numero, cliente, telefono, ubicacion, latitud, longitud, " +
                     "productos_resumen, nota, total, metodo_pago, estado_pago, estado, tiempo_estimado, comprobante, fecha_creacion) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, DATEADD(hour, -5, GETUTCDATE()))";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, p.getNumero());
            ps.setString(2, p.getCliente());
            ps.setString(3, p.getTelefono() != null ? p.getTelefono() : "");
            ps.setString(4, p.getUbicacion());
            if (p.getLatitud() != null) {
                ps.setDouble(5, p.getLatitud());
            } else {
                ps.setNull(5, java.sql.Types.DECIMAL);
            }
            if (p.getLongitud() != null) {
                ps.setDouble(6, p.getLongitud());
            } else {
                ps.setNull(6, java.sql.Types.DECIMAL);
            }
            ps.setString(7, p.getProductosResumen());
            ps.setString(8, p.getNota() != null ? p.getNota() : "");
            ps.setBigDecimal(9, p.getTotal() != null ? p.getTotal() : BigDecimal.ZERO);
            ps.setString(10, p.getMetodoPago() != null ? p.getMetodoPago() : "Yape");
            ps.setString(11, p.getEstadoPago() != null ? p.getEstadoPago() : "Pendiente");
            ps.setString(12, p.getEstado() != null ? p.getEstado() : "pago_pendiente");
            ps.setString(13, p.getTiempoEstimado() != null ? p.getTiempoEstimado() : "20 min");
            ps.setString(14, p.getComprobante() != null ? p.getComprobante() : "");

            ps.executeUpdate();
            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) {
                    int idGenerado = rs.getInt(1);
                    p.setId(idGenerado);
                    return idGenerado;
                }
            }
        }
        return 0;
    }

    public boolean actualizarEstado(int id, String nuevoEstado) throws SQLException {
        return actualizarEstadoYMetodo(id, nuevoEstado, null, null);
    }

    public boolean actualizarEstadoYMetodo(int id, String nuevoEstado, String nuevoEstadoPago, String nuevoMetodoPago) throws SQLException {
        StringBuilder sql = new StringBuilder("UPDATE dbo.pedido SET estado = ?");
        List<Object> params = new ArrayList<>();
        params.add(nuevoEstado.toLowerCase());

        if ("listo".equalsIgnoreCase(nuevoEstado)) {
            sql.append(", fecha_listo = ISNULL(fecha_listo, DATEADD(hour, -5, GETUTCDATE()))");
        } else if ("entregado".equalsIgnoreCase(nuevoEstado)) {
            sql.append(", fecha_entrega = DATEADD(hour, -5, GETUTCDATE())");
            if (nuevoEstadoPago == null || nuevoEstadoPago.isBlank()) {
                nuevoEstadoPago = "Pagado";
            }
        }

        if (nuevoEstadoPago != null && !nuevoEstadoPago.isBlank()) {
            sql.append(", estado_pago = ?");
            params.add(nuevoEstadoPago);
        }
        if (nuevoMetodoPago != null && !nuevoMetodoPago.isBlank()) {
            sql.append(", metodo_pago = ?");
            params.add(nuevoMetodoPago);
        }

        sql.append(" WHERE id_pedido = ?");
        params.add(id);

        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }
            return ps.executeUpdate() > 0;
        }
    }

    public boolean actualizarTiempo(int id, String tiempoEstimado) throws SQLException {
        String sql = "UPDATE dbo.pedido SET tiempo_estimado = ? WHERE id_pedido = ?";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, tiempoEstimado);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        }
    }

    private Pedido mapear(ResultSet rs) throws SQLException {
        Pedido p = new Pedido();
        p.setId(rs.getInt("id_pedido"));
        p.setNumero(rs.getString("numero"));
        p.setCliente(rs.getString("cliente"));
        p.setTelefono(rs.getString("telefono"));
        p.setUbicacion(rs.getString("ubicacion"));
        double lat = rs.getDouble("latitud");
        if (!rs.wasNull()) {
            p.setLatitud(lat);
        }
        double lng = rs.getDouble("longitud");
        if (!rs.wasNull()) {
            p.setLongitud(lng);
        }
        p.setProductosResumen(rs.getString("productos_resumen"));
        p.setNota(rs.getString("nota"));
        p.setTotal(rs.getBigDecimal("total"));
        p.setMetodoPago(rs.getString("metodo_pago"));
        p.setEstadoPago(rs.getString("estado_pago"));
        p.setEstado(rs.getString("estado"));
        p.setTiempoEstimado(rs.getString("tiempo_estimado"));
        try {
            p.setComprobante(rs.getString("comprobante"));
        } catch (SQLException ignored) {}

        Timestamp fc = rs.getTimestamp("fecha_creacion");
        if (fc != null) p.setFechaCreacion(fc.toLocalDateTime());

        Timestamp fl = rs.getTimestamp("fecha_listo");
        if (fl != null) p.setFechaListo(fl.toLocalDateTime());

        Timestamp fe = rs.getTimestamp("fecha_entrega");
        if (fe != null) p.setFechaEntrega(fe.toLocalDateTime());

        try {
            int idRep = rs.getInt("id_repartidor");
            if (!rs.wasNull()) p.setIdRepartidor(idRep);
            p.setCodigoEntrega(rs.getString("codigo_entrega"));
            p.setDistanciaKm(rs.getBigDecimal("distancia_km"));
            p.setTarifaDelivery(rs.getBigDecimal("tarifa_delivery"));
            p.setPropina(rs.getBigDecimal("propina"));
            p.setMontoEfectivoRecibido(rs.getBigDecimal("monto_efectivo_recibido"));
            p.setCambioVuelto(rs.getBigDecimal("cambio_vuelto"));
            p.setTipoServicio(rs.getString("tipo_servicio"));
            p.setRestauranteNombre(rs.getString("restaurante_nombre"));
            double rLat = rs.getDouble("restaurante_lat");
            if (!rs.wasNull()) p.setRestauranteLat(rLat);
            double rLng = rs.getDouble("restaurante_lng");
            if (!rs.wasNull()) p.setRestauranteLng(rLng);
        } catch (SQLException ignored) {}

        return p;
    }
}

