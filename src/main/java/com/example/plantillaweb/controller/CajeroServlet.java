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
 * Controlador de Cajero: Valida comprobantes de pago Yape subidos por los clientes,
 * confirma el pago y aprueba el envío de la comanda hacia la Cocina.
 */
@WebServlet(name = "cajeroServlet", value = {"/cajero", "/cajero/*"})
public class CajeroServlet extends HttpServlet {

    private final PedidoDAO pedidoDAO = new PedidoDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String formato = request.getParameter("formato");
        try {
            List<Pedido> pedidos = pedidoDAO.listarCajero();
            List<Pedido> historial = pedidoDAO.listarTodos();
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
            request.setAttribute("historial", historial);
            request.getRequestDispatcher("/WEB-INF/views/cajero/index.jsp").forward(request, response);
        } catch (SQLException e) {
            throw new ServletException("Error al listar pedidos en caja", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json;charset=UTF-8");

        String accion = request.getParameter("accion");
        try (PrintWriter out = response.getWriter()) {
            if ("confirmarPago".equalsIgnoreCase(accion)) {
                int id = Integer.parseInt(request.getParameter("id"));
                // Al confirmar pago, el estado pasa a 'espera' (visible para la Cocinera) y el estado_pago a 'Pagado'
                boolean ok = pedidoDAO.actualizarEstadoYMetodo(id, "espera", "Pagado", "Yape");
                out.print("{\"ok\":" + ok + "}");
            } else if ("rechazarPago".equalsIgnoreCase(accion)) {
                int id = Integer.parseInt(request.getParameter("id"));
                boolean ok = pedidoDAO.actualizarEstadoYMetodo(id, "cancelado", "Rechazado", "Yape");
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

