package com.example.plantillaweb.controller;

import com.example.plantillaweb.dao.PedidoDAO;
import com.example.plantillaweb.model.Pedido;
import com.example.plantillaweb.model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/**
 * Controlador de entregas y rutas para el repartidor oficial.
 * Permite confirmar recojo en cocina, visualizar ubicación en mapa, trazar ruta y marcar entrega.
 */
@WebServlet(name = "repartidorServlet", value = {"/repartidor", "/repartidor/*"})
public class RepartidorServlet extends HttpServlet {

    private final PedidoDAO pedidoDAO = new PedidoDAO();
    private static final com.example.plantillaweb.dao.RepartidorRetiroDAO RETIRO_DAO = new com.example.plantillaweb.dao.RepartidorRetiroDAO();
    private static final ConcurrentHashMap<String, Boolean> ESTADO_CONEXION_REPARTIDORES = new ConcurrentHashMap<>();

    public static class SolicitudRetiro {
        public int id;
        public String email;
        public String nombre;
        public String telefonoYape;
        public double monto;
        public String estado; // PENDIENTE, PAGADO
        public String fechaSolicitud;
        public String fechaPago;
        public String codigoOperacion;
        public boolean notificado;

        public SolicitudRetiro(int id, String email, String nombre, String telefonoYape, double monto) {
            this.id = id;
            this.email = email;
            this.nombre = nombre;
            this.telefonoYape = telefonoYape;
            this.monto = monto;
            this.estado = "PENDIENTE";
            this.fechaSolicitud = java.time.LocalDateTime.now()
                    .format(java.time.format.DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm:ss"));
            this.fechaPago = "";
            this.codigoOperacion = "";
            this.notificado = false;
        }

        public int getId() { return id; }
        public String getEmail() { return email; }
        public String getNombre() { return nombre; }
        public String getTelefonoYape() { return telefonoYape; }
        public double getMonto() { return monto; }
        public String getEstado() { return estado; }
        public String getFechaSolicitud() { return fechaSolicitud; }
        public String getFechaPago() { return fechaPago; }
        public String getCodigoOperacion() { return codigoOperacion; }

        public String toJson() {
            return "{"
                    + "\"id\":" + id + ","
                    + "\"email\":\"" + (email != null ? email.replace("\"", "'") : "") + "\","
                    + "\"nombre\":\"" + (nombre != null ? nombre.replace("\"", "'") : "") + "\","
                    + "\"telefonoYape\":\"" + (telefonoYape != null ? telefonoYape.replace("\"", "'") : "") + "\","
                    + "\"monto\":" + String.format(java.util.Locale.US, "%.2f", monto) + ","
                    + "\"estado\":\"" + estado + "\","
                    + "\"fechaSolicitud\":\"" + fechaSolicitud + "\","
                    + "\"fechaPago\":\"" + (fechaPago != null ? fechaPago : "") + "\","
                    + "\"codigoOperacion\":\"" + (codigoOperacion != null ? codigoOperacion.replace("\"", "'") : "") + "\""
                    + "}";
        }
    }

    public static java.util.List<SolicitudRetiro> getSolicitudesRetiro() {
        try {
            return RETIRO_DAO.listarTodas();
        } catch (SQLException e) {
            return java.util.Collections.emptyList();
        }
    }

    public static boolean marcarRetiroPagado(int id, String codigoOp) {
        try {
            return RETIRO_DAO.marcarPagado(id, codigoOp);
        } catch (SQLException e) {
            return false;
        }
    }

    public static double getMontoPagado(String email) {
        try {
            return RETIRO_DAO.getMontoComprometido(email);
        } catch (SQLException e) {
            return 0.0;
        }
    }

    public static Map<String, Boolean> getEstadosConexion() {
        return ESTADO_CONEXION_REPARTIDORES;
    }

    public static boolean isRepartidorConectado(String email) {
        if (email == null || email.isBlank()) return false;
        return ESTADO_CONEXION_REPARTIDORES.getOrDefault(email.trim().toLowerCase(), false);
    }

    private String obtenerClaveRepartidor(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("usuario") instanceof Usuario u) {
            if (u.getEmail() != null && !u.getEmail().isBlank()) {
                return u.getEmail().trim().toLowerCase();
            }
        }
        return "default";
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String formato = request.getParameter("formato");
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("usuario") instanceof Usuario u) {
            String rol = u.getNombreRol() != null ? u.getNombreRol().trim().toUpperCase() : "";
            if ("ADMIN".equals(rol) || "ADMINISTRADOR".equals(rol)) {
                response.sendRedirect(request.getContextPath() + "/dashboard");
                return;
            }
        }
        String claveRepartidor = obtenerClaveRepartidor(request);
        boolean conectado = ESTADO_CONEXION_REPARTIDORES.getOrDefault(claveRepartidor, false);

        try {
            if ("notificacionesPago".equalsIgnoreCase(formato)) {
                response.setContentType("application/json;charset=UTF-8");
                try (PrintWriter out = response.getWriter()) {
                    List<SolicitudRetiro> notifs = RETIRO_DAO.listarNotificacionesNoVistas(claveRepartidor);
                    out.print("[");
                    for (int i = 0; i < notifs.size(); i++) {
                        if (i > 0) out.print(",");
                        out.print(notifs.get(i).toJson());
                    }
                    out.print("]");
                }
                return;
            }
            if ("json".equalsIgnoreCase(formato)) {
                response.setContentType("application/json;charset=UTF-8");
                try (PrintWriter out = response.getWriter()) {
                    if (!conectado) {
                        out.print("[]");
                        return;
                    }
                    List<Pedido> pedidos = pedidoDAO.listarRepartidor();
                    out.print("[");
                    for (int i = 0; i < pedidos.size(); i++) {
                        if (i > 0) out.print(",");
                        out.print(pedidos.get(i).toJson());
                    }
                    out.print("]");
                }
                return;
            }

            List<Pedido> pedidos = pedidoDAO.listarRepartidor();
            request.setAttribute("pedidos", pedidos);
            request.setAttribute("repartidorConectado", conectado);
            request.setAttribute("montoPagadoRepartidor", getMontoPagado(claveRepartidor));
            request.getRequestDispatcher("/WEB-INF/views/repartidor/index.jsp").forward(request, response);
        } catch (SQLException e) {
            throw new ServletException("Error al listar pedidos del repartidor", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json;charset=UTF-8");

        String accion = request.getParameter("accion");
        try (PrintWriter out = response.getWriter()) {
            if ("cambiarEstado".equalsIgnoreCase(accion)) {
                int id = Integer.parseInt(request.getParameter("id"));
                String nuevoEstado = request.getParameter("nuevoEstado"); // 'recogido', 'camino', 'entregado'
                String nuevoEstadoPago = request.getParameter("nuevoEstadoPago");
                String nuevoMetodoPago = request.getParameter("nuevoMetodoPago");
                
                // Verificación de código de entrega si el pedido se marca como entregado
                String codigoIngresado = request.getParameter("codigoEntrega");
                if ("entregado".equalsIgnoreCase(nuevoEstado) && codigoIngresado != null && !codigoIngresado.isBlank()) {
                    Pedido pExistente = pedidoDAO.buscarPorId(id);
                    if (pExistente != null && pExistente.getCodigoEntrega() != null && !pExistente.getCodigoEntrega().isBlank()) {
                        if (!pExistente.getCodigoEntrega().trim().equalsIgnoreCase(codigoIngresado.trim())) {
                            out.print("{\"ok\":false,\"mensaje\":\"El código de verificación de 4 dígitos es incorrecto.\"}");
                            return;
                        }
                    }
                }

                boolean ok = pedidoDAO.actualizarEstadoYMetodo(id, nuevoEstado, nuevoEstadoPago, nuevoMetodoPago);
                if (ok) {
                    com.example.plantillaweb.websocket.PedidoTrackingWebSocket.notificarEstadoPedido(id, nuevoEstado);
                }
                out.print("{\"ok\":" + ok + "}");
            } else if ("toggleConexion".equalsIgnoreCase(accion)) {
                boolean conectado = Boolean.parseBoolean(request.getParameter("conectado"));
                String claveRepartidor = obtenerClaveRepartidor(request);
                ESTADO_CONEXION_REPARTIDORES.put(claveRepartidor, conectado);
                out.print("{\"ok\":true,\"conectado\":" + conectado + "}");
            } else if ("solicitarRetiro".equalsIgnoreCase(accion)) {
                String claveRepartidor = obtenerClaveRepartidor(request);
                String telefonoYape = request.getParameter("telefonoYape");
                double monto = 0.0;
                try { monto = Double.parseDouble(request.getParameter("monto")); } catch (Exception ignored) {}
                if (telefonoYape == null || telefonoYape.trim().length() < 9 || monto <= 0) {
                    out.print("{\"ok\":false,\"mensaje\":\"Ingresa un número de Yape válido (9 dígitos) y un monto mayor a S/ 0.00\"}");
                    return;
                }
                List<Pedido> todos = pedidoDAO.listarRepartidor();
                long entregados = todos.stream().filter(p -> "entregado".equalsIgnoreCase(p.getEstado())).count();
                double totalGanado = entregados * 5.0;
                double comprometido = getMontoPagado(claveRepartidor);
                double disponible = Math.max(0.0, totalGanado - comprometido);
                if (monto > disponible + 0.001) {
                    out.print("{\"ok\":false,\"mensaje\":\"Saldo insuficiente. Tu saldo disponible es S/ " + String.format(java.util.Locale.US, "%.2f", disponible) + "\"}");
                    return;
                }
                String nombreRep = "Repartidor";
                HttpSession ses = request.getSession(false);
                if (ses != null && ses.getAttribute("usuario") instanceof Usuario u && u.getNombres() != null) {
                    nombreRep = u.getNombres();
                }
                RETIRO_DAO.crearSolicitud(claveRepartidor, nombreRep, telefonoYape.trim(), monto);
                double nuevoDisponible = Math.max(0.0, disponible - monto);
                out.print("{\"ok\":true,\"nuevoDisponible\":" + String.format(java.util.Locale.US, "%.2f", nuevoDisponible)
                        + ",\"montoComprometido\":" + String.format(java.util.Locale.US, "%.2f", comprometido + monto)
                        + ",\"mensaje\":\"Solicitud enviada. Luego se te enviará S/ " + String.format(java.util.Locale.US, "%.2f", monto) + " a tu número de Yape " + telefonoYape.trim() + ".\"}");
            } else if ("marcarNotificacionVista".equalsIgnoreCase(accion)) {
                int idSol = Integer.parseInt(request.getParameter("id"));
                String claveRepartidor = obtenerClaveRepartidor(request);
                RETIRO_DAO.marcarNotificacionVista(idSol, claveRepartidor);
                out.print("{\"ok\":true}");
            } else if ("borrarTodasNotificaciones".equalsIgnoreCase(accion)) {
                String claveRepartidor = obtenerClaveRepartidor(request);
                RETIRO_DAO.borrarTodasNotificaciones(claveRepartidor);
                out.print("{\"ok\":true}");
            } else if ("detalle".equalsIgnoreCase(accion)) {
                int id = Integer.parseInt(request.getParameter("id"));
                Pedido p = pedidoDAO.buscarPorId(id);
                if (p != null) {
                    out.print("{\"ok\":true,\"pedido\":" + p.toJson() + "}");
                } else {
                    response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                    out.print("{\"ok\":false,\"mensaje\":\"Pedido no encontrado\"}");
                }
            } else {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                out.print("{\"ok\":false,\"mensaje\":\"Acción no válida\"}");
            }
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            try (PrintWriter out = response.getWriter()) {
                out.print("{\"ok\":false,\"mensaje\":\"Error: " + e.getMessage().replace("\"", "'") + "\"}");
            }
        }
    }
}
