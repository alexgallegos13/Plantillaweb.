package com.example.plantillaweb.controller;

import com.example.plantillaweb.dao.PedidoDAO;
import com.example.plantillaweb.dao.UsuarioDAO;
import com.example.plantillaweb.model.Pedido;
import com.example.plantillaweb.model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.util.List;

/**
 * Controlador de comandas de cocina (KDS) para FASTORDER.
 * Administra el avance de pedidos desde que entran hasta que pasan al repartidor.
 */
@WebServlet(name = "pedidosServlet", value = {"/pedidos", "/pedidos/*"})
public class PedidosServlet extends HttpServlet {

    private final PedidoDAO pedidoDAO = new PedidoDAO();
    private final UsuarioDAO usuarioDAO = new UsuarioDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Validar sesión obligatoria para proteger el panel y evitar accesos no autorizados
        jakarta.servlet.http.HttpSession session = request.getSession(false);
        com.example.plantillaweb.model.Usuario usuario = session == null ? null : (com.example.plantillaweb.model.Usuario) session.getAttribute("usuario");

        // Si la sesión expiró o se perdió, restaurarla desde la cookie persistente
        if (usuario == null && request.getCookies() != null) {
            for (jakarta.servlet.http.Cookie c : request.getCookies()) {
                if ("fastorder_auth_uid".equals(c.getName()) && c.getValue() != null && !c.getValue().isBlank()) {
                    try {
                        int uid = Integer.parseInt(c.getValue().trim());
                        Usuario restaurado = usuarioDAO.obtenerPorId(uid);
                        if (restaurado != null && restaurado.isEstado()) {
                            session = request.getSession(true);
                            session.setAttribute("usuario", restaurado);
                            usuario = restaurado;
                        }
                    } catch (Exception ignored) {}
                    break;
                }
            }
        }

        if (usuario == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String formato = request.getParameter("formato");
        String vista = request.getParameter("vista");
        try {
            List<Pedido> pedidos = "historial".equalsIgnoreCase(vista) ? pedidoDAO.listarTodos() : pedidoDAO.listarCocina();
            if ("json".equalsIgnoreCase(formato)) {
                response.setContentType("application/json;charset=UTF-8");
                try (PrintWriter out = response.getWriter()) {
                    out.print("[");
                    for (int i = 0; i < pedidos.size(); i++) {
                        if (i > 0) out.print(",");
                        out.print(pedidos.get(i).toJson());
                    }
                    out.print("]");
                }
                return;
            }

            request.setAttribute("pedidos", pedidos);
            request.setAttribute("historialPedidos", pedidoDAO.listarTodos());
            request.getRequestDispatcher("/WEB-INF/views/pedidos/index.jsp").forward(request, response);
        } catch (SQLException e) {
            throw new ServletException("Error al listar comandas de cocina", e);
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
                String nuevoEstado = request.getParameter("nuevoEstado");
                boolean ok = pedidoDAO.actualizarEstado(id, nuevoEstado);
                if (ok) {
                    com.example.plantillaweb.websocket.PedidoTrackingWebSocket.notificarEstadoPedido(id, nuevoEstado);
                }
                out.print("{\"ok\":" + ok + "}");
            } else if ("crearManual".equalsIgnoreCase(accion)) {
                String cliente = request.getParameter("cliente");
                String dni = request.getParameter("dni");
                String telefono = request.getParameter("telefono");
                String ubicacion = request.getParameter("ubicacion");
                String producto = request.getParameter("producto");
                String nota = request.getParameter("nota");
                String mozoNombre = request.getParameter("mozoNombre");
                String totalStr = request.getParameter("total");
                String metodoPago = request.getParameter("metodoPago");
                String tiempoEstimado = request.getParameter("tiempoEstimado");
                if (tiempoEstimado == null || tiempoEstimado.isBlank()) {
                    String minutos = request.getParameter("minutos");
                    tiempoEstimado = (minutos != null && !minutos.isBlank()) ? minutos + " min" : "20 min";
                }

                BigDecimal totalMonto = new BigDecimal("18.00");
                if (totalStr != null && !totalStr.isBlank()) {
                    try {
                        totalMonto = new BigDecimal(totalStr);
                    } catch (Exception ignored) {}
                }

                // Si viene mozoNombre se adjunta a la nota para guardarlo en la comanda
                String notaCompleta = (nota != null ? nota : "");
                if (mozoNombre != null && !mozoNombre.isBlank()) {
                    notaCompleta = "[Mozo: " + mozoNombre.trim() + "] " + notaCompleta;
                }
                if (dni != null && !dni.isBlank()) {
                    notaCompleta = "[DNI: " + dni.trim() + "] " + notaCompleta;
                }

                Pedido p = new Pedido();
                p.setCliente(cliente != null && !cliente.isBlank() ? cliente : "Cliente Mostrador");
                p.setTelefono(telefono != null && !telefono.isBlank() ? telefono : (dni != null ? dni : ""));
                p.setUbicacion(ubicacion != null && !ubicacion.isBlank() ? ubicacion : "Recojo en Mostrador");
                p.setProductosResumen(producto != null && !producto.isBlank() ? producto : "1x Comanda de Cocina");
                p.setNota(notaCompleta.trim());
                p.setTotal(totalMonto);
                p.setMetodoPago(metodoPago != null && !metodoPago.isBlank() ? metodoPago : "Efectivo");
                p.setEstadoPago("Pendiente");
                p.setEstado("espera");
                p.setTiempoEstimado(tiempoEstimado);

                int idGenerado = pedidoDAO.insertar(p);
                if (idGenerado > 0) {
                    p.setId(idGenerado);
                    // Si viene mesaId y mesaNombre, marcamos la mesa como ocupada automáticamente
                    String mesaIdStr = request.getParameter("mesaId");
                    if (mesaIdStr != null && !mesaIdStr.isBlank()) {
                        try {
                            int mesaId = Integer.parseInt(mesaIdStr);
                            com.example.plantillaweb.config.Conexion.getConnection();
                            try (java.sql.Connection con = com.example.plantillaweb.config.Conexion.getConnection();
                                 java.sql.PreparedStatement ps = con.prepareStatement("UPDATE [dbo].[mesas] SET estado = 'ocupada' WHERE id = ?")) {
                                ps.setInt(1, mesaId);
                                ps.executeUpdate();
                            }
                        } catch (Exception ignored) {}
                    }
                    out.print("{\"ok\":true,\"pedido\":" + p.toJson() + "}");
                } else {
                    response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                    out.print("{\"ok\":false,\"mensaje\":\"No se pudo registrar la comanda manual\"}");
                }
            } else if ("actualizarTiempo".equalsIgnoreCase(accion)) {
                int id = Integer.parseInt(request.getParameter("id"));
                String tiempoEstimado = request.getParameter("tiempoEstimado");
                boolean ok = pedidoDAO.actualizarTiempo(id, tiempoEstimado);
                out.print("{\"ok\":" + ok + "}");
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
