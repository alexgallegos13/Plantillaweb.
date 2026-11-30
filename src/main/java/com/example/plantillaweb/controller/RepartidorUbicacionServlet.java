package com.example.plantillaweb.controller;

import com.example.plantillaweb.config.Conexion;
import com.example.plantillaweb.websocket.PedidoTrackingWebSocket;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.PrintWriter;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Endpoint REST para la telemetría y seguimiento GPS en tiempo real del repartidor.
 * Mapeado en /api/repartidor/ubicacion
 */
@WebServlet(name = "repartidorUbicacionServlet", value = {"/api/repartidor/ubicacion", "/api/repartidor/ubicacion/*"})
public class RepartidorUbicacionServlet extends HttpServlet {

    private static final Logger LOGGER = Logger.getLogger(RepartidorUbicacionServlet.class.getName());

    private static final Pattern PATTERN_LAT = Pattern.compile("\"(?:lat|latitud)\"\\s*:\\s*(-?[0-9]+(?:\\.[0-9]+)?)");
    private static final Pattern PATTERN_LNG = Pattern.compile("\"(?:lng|longitud)\"\\s*:\\s*(-?[0-9]+(?:\\.[0-9]+)?)");
    private static final Pattern PATTERN_ID_PEDIDO = Pattern.compile("\"(?:id_pedido|idPedido|id)\"\\s*:\\s*([0-9]+)");
    private static final Pattern PATTERN_ID_REPARTIDOR = Pattern.compile("\"(?:id_repartidor|idRepartidor)\"\\s*:\\s*([0-9]+)");

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json; charset=UTF-8");
        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
        response.setHeader("Pragma", "no-cache");
        response.setHeader("Expires", "0");

        String paramPedido = request.getParameter("id_pedido");
        if (paramPedido == null || paramPedido.isBlank()) {
            paramPedido = request.getParameter("idPedido");
        }
        if (paramPedido == null || paramPedido.isBlank()) {
            paramPedido = request.getParameter("id");
        }

        String paramRepartidor = request.getParameter("id_repartidor");
        if (paramRepartidor == null || paramRepartidor.isBlank()) {
            paramRepartidor = request.getParameter("idRepartidor");
        }

        Integer idPedido = null;
        Integer idRepartidor = null;

        if (paramPedido != null && !paramPedido.isBlank()) {
            try {
                // Eliminar posibles prefijos como 'pedido' si vienen de identificadores de WebSocket
                idPedido = Integer.parseInt(paramPedido.replaceAll("\\D", "").trim());
            } catch (NumberFormatException ignored) {}
        }

        if (paramRepartidor != null && !paramRepartidor.isBlank()) {
            try {
                idRepartidor = Integer.parseInt(paramRepartidor.replaceAll("\\D", "").trim());
            } catch (NumberFormatException ignored) {}
        }

        try (PrintWriter out = response.getWriter()) {
            if (idPedido == null && idRepartidor == null) {
                out.print("{\"status\":\"error\",\"mensaje\":\"Debe especificar id_pedido o id_repartidor\",\"lat\":null,\"lng\":null}");
                return;
            }

            BigDecimal lat = null;
            BigDecimal lng = null;
            String fechaActualizado = null;

            // 1. Intentar consultar por pedido
            if (idPedido != null && idPedido > 0) {
                String sqlPedido = "SELECT latitud_actual, longitud_actual, " +
                        "CONVERT(VARCHAR(19), ultima_actualizacion_gps, 120) AS actualizado, id_repartidor " +
                        "FROM dbo.pedido WHERE id_pedido = ?";
                try (Connection con = Conexion.getConnection();
                     PreparedStatement ps = con.prepareStatement(sqlPedido)) {
                    ps.setInt(1, idPedido);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next()) {
                            lat = rs.getBigDecimal("latitud_actual");
                            lng = rs.getBigDecimal("longitud_actual");
                            fechaActualizado = rs.getString("actualizado");
                            if (idRepartidor == null) {
                                int rep = rs.getInt("id_repartidor");
                                if (!rs.wasNull()) {
                                    idRepartidor = rep;
                                }
                            }
                        }
                    }
                }
            }

            // 2. Si el pedido no tenía coordenadas directas pero conocemos al repartidor, consultar en repartidor_postulacion
            if ((lat == null || lng == null) && idRepartidor != null && idRepartidor > 0) {
                String sqlRepartidor = "SELECT latitud_actual, longitud_actual, " +
                        "CONVERT(VARCHAR(19), ultima_actualizacion_gps, 120) AS actualizado " +
                        "FROM dbo.repartidor_postulacion WHERE id_postulacion = ? OR id_usuario = ?";
                try (Connection con = Conexion.getConnection();
                     PreparedStatement ps = con.prepareStatement(sqlRepartidor)) {
                    ps.setInt(1, idRepartidor);
                    ps.setInt(2, idRepartidor);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next()) {
                            lat = rs.getBigDecimal("latitud_actual");
                            lng = rs.getBigDecimal("longitud_actual");
                            fechaActualizado = rs.getString("actualizado");
                        }
                    }
                }
            }

            if (lat != null && lng != null) {
                out.print("{" +
                        "\"status\":\"ok\"," +
                        "\"lat\":" + lat.stripTrailingZeros().toPlainString() + "," +
                        "\"lng\":" + lng.stripTrailingZeros().toPlainString() + "," +
                        "\"actualizado\":\"" + (fechaActualizado != null ? fechaActualizado : "") + "\"" +
                        "}");
            } else {
                out.print("{" +
                        "\"status\":\"sin_coordenadas\"," +
                        "\"lat\":null," +
                        "\"lng\":null," +
                        "\"actualizado\":null" +
                        "}");
            }

        } catch (SQLException e) {
            LOGGER.log(Level.WARNING, "Error consultando ubicación GPS", e);
            try (PrintWriter out = response.getWriter()) {
                out.print("{\"status\":\"error\",\"mensaje\":\"Error en base de datos: " +
                        e.getMessage().replace("\"", "'") + "\",\"lat\":null,\"lng\":null}");
            }
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json; charset=UTF-8");

        Double lat = null;
        Double lng = null;
        Integer idPedido = null;
        Integer idRepartidor = null;

        String contentType = request.getContentType();
        if (contentType != null && contentType.toLowerCase().contains("application/json")) {
            // Leer cuerpo JSON
            StringBuilder sb = new StringBuilder();
            try (BufferedReader reader = request.getReader()) {
                String line;
                while ((line = reader.readLine()) != null) {
                    sb.append(line);
                }
            }
            String jsonBody = sb.toString();

            Matcher mLat = PATTERN_LAT.matcher(jsonBody);
            if (mLat.find()) {
                try { lat = Double.parseDouble(mLat.group(1)); } catch (Exception ignored) {}
            }

            Matcher mLng = PATTERN_LNG.matcher(jsonBody);
            if (mLng.find()) {
                try { lng = Double.parseDouble(mLng.group(1)); } catch (Exception ignored) {}
            }

            Matcher mPed = PATTERN_ID_PEDIDO.matcher(jsonBody);
            if (mPed.find()) {
                try { idPedido = Integer.parseInt(mPed.group(1)); } catch (Exception ignored) {}
            }

            Matcher mRep = PATTERN_ID_REPARTIDOR.matcher(jsonBody);
            if (mRep.find()) {
                try { idRepartidor = Integer.parseInt(mRep.group(1)); } catch (Exception ignored) {}
            }
        }

        // Si no vinieron en JSON, intentar leer desde parámetros tradicionales
        if (lat == null) {
            String pLat = request.getParameter("lat");
            if (pLat == null) pLat = request.getParameter("latitud");
            if (pLat != null && !pLat.isBlank()) {
                try { lat = Double.parseDouble(pLat.trim()); } catch (Exception ignored) {}
            }
        }

        if (lng == null) {
            String pLng = request.getParameter("lng");
            if (pLng == null) pLng = request.getParameter("longitud");
            if (pLng != null && !pLng.isBlank()) {
                try { lng = Double.parseDouble(pLng.trim()); } catch (Exception ignored) {}
            }
        }

        if (idPedido == null) {
            String pPed = request.getParameter("id_pedido");
            if (pPed == null) pPed = request.getParameter("idPedido");
            if (pPed == null) pPed = request.getParameter("id");
            if (pPed != null && !pPed.isBlank()) {
                try { idPedido = Integer.parseInt(pPed.replaceAll("\\D", "").trim()); } catch (Exception ignored) {}
            }
        }

        if (idRepartidor == null) {
            String pRep = request.getParameter("id_repartidor");
            if (pRep == null) pRep = request.getParameter("idRepartidor");
            if (pRep != null && !pRep.isBlank()) {
                try { idRepartidor = Integer.parseInt(pRep.replaceAll("\\D", "").trim()); } catch (Exception ignored) {}
            }
        }

        try (PrintWriter out = response.getWriter()) {
            if (lat == null || lng == null) {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                out.print("{\"status\":\"error\",\"mensaje\":\"Parámetros lat y lng requeridos\"}");
                return;
            }

            boolean actualizado = false;

            try (Connection con = Conexion.getConnection()) {
                // 1. Actualizar tabla pedido si se proveyó id_pedido
                if (idPedido != null && idPedido > 0) {
                    String sqlUpdatePedido = "UPDATE dbo.pedido SET " +
                            "latitud_actual = ?, " +
                            "longitud_actual = ?, " +
                            "ultima_actualizacion_gps = DATEADD(hour, -5, GETUTCDATE()) " +
                            "WHERE id_pedido = ?";
                    try (PreparedStatement ps = con.prepareStatement(sqlUpdatePedido)) {
                        ps.setBigDecimal(1, BigDecimal.valueOf(lat));
                        ps.setBigDecimal(2, BigDecimal.valueOf(lng));
                        ps.setInt(3, idPedido);
                        int filas = ps.executeUpdate();
                        if (filas > 0) actualizado = true;
                    }

                    // Reenviar también vía WebSocket para clientes suscritos a este pedido
                    try {
                        String wsPayload = "{\"type\":\"gps\",\"orderId\":" + idPedido +
                                ",\"lat\":" + lat + ",\"lng\":" + lng + ",\"timestamp\":" + System.currentTimeMillis() + "}";
                        PedidoTrackingWebSocket.notificarEstadoPedido(idPedido, wsPayload);
                    } catch (Exception ignored) {}
                }

                // 2. Actualizar tabla repartidor_postulacion si se proveyó id_repartidor
                if (idRepartidor != null && idRepartidor > 0) {
                    String sqlUpdateRep = "UPDATE dbo.repartidor_postulacion SET " +
                            "latitud_actual = ?, " +
                            "longitud_actual = ?, " +
                            "ultima_actualizacion_gps = DATEADD(hour, -5, GETUTCDATE()), " +
                            "latitud = ?, longitud = ? " +
                            "WHERE id_postulacion = ? OR id_usuario = ?";
                    try (PreparedStatement ps = con.prepareStatement(sqlUpdateRep)) {
                        BigDecimal decLat = BigDecimal.valueOf(lat);
                        BigDecimal decLng = BigDecimal.valueOf(lng);
                        ps.setBigDecimal(1, decLat);
                        ps.setBigDecimal(2, decLng);
                        ps.setBigDecimal(3, decLat);
                        ps.setBigDecimal(4, decLng);
                        ps.setInt(5, idRepartidor);
                        ps.setInt(6, idRepartidor);
                        int filas = ps.executeUpdate();
                        if (filas > 0) actualizado = true;
                    }

                    // Si no teníamos id_pedido, buscar si este repartidor tiene algún pedido en camino y actualizarlo
                    if (idPedido == null) {
                        String sqlUpdatePedidosEnRuta = "UPDATE dbo.pedido SET " +
                                "latitud_actual = ?, " +
                                "longitud_actual = ?, " +
                                "ultima_actualizacion_gps = DATEADD(hour, -5, GETUTCDATE()) " +
                                "WHERE (id_repartidor = ? OR id_repartidor IN (SELECT id_postulacion FROM dbo.repartidor_postulacion WHERE id_usuario = ?)) " +
                                "AND estado IN ('recogido', 'camino')";
                        try (PreparedStatement ps = con.prepareStatement(sqlUpdatePedidosEnRuta)) {
                            ps.setBigDecimal(1, BigDecimal.valueOf(lat));
                            ps.setBigDecimal(2, BigDecimal.valueOf(lng));
                            ps.setInt(3, idRepartidor);
                            ps.setInt(4, idRepartidor);
                            ps.executeUpdate();
                        }
                    }
                }
            }

            out.print("{\"status\":\"ok\",\"actualizado\":" + actualizado + "}");

        } catch (Exception e) {
            LOGGER.log(Level.WARNING, "Error actualizando ubicación GPS", e);
            try (PrintWriter out = response.getWriter()) {
                out.print("{\"status\":\"error\",\"mensaje\":\"" + e.getMessage().replace("\"", "'") + "\"}");
            }
        }
    }
}
