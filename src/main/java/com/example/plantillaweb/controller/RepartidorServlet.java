package com.example.plantillaweb.controller;

import com.example.plantillaweb.dao.PedidoDAO;
import com.example.plantillaweb.model.Pedido;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.List;

/**
 * Controlador de entregas y rutas para el repartidor oficial.
 * Permite confirmar recojo en cocina, visualizar ubicación en mapa, trazar ruta y marcar entrega.
 */
@WebServlet(name = "repartidorServlet", value = {"/repartidor", "/repartidor/*"})
public class RepartidorServlet extends HttpServlet {

    private final PedidoDAO pedidoDAO = new PedidoDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String formato = request.getParameter("formato");
        try {
            List<Pedido> pedidos = pedidoDAO.listarRepartidor();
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
