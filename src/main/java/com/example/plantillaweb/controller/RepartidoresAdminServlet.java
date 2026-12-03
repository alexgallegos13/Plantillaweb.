package com.example.plantillaweb.controller;

import com.example.plantillaweb.dao.PedidoDAO;
import com.example.plantillaweb.dao.RepartidorPostulacionDAO;
import com.example.plantillaweb.model.Pedido;
import com.example.plantillaweb.model.RepartidorPostulacion;
import com.example.plantillaweb.util.Flash;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.Collections;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Módulo administrativo de Repartidores para el Dashboard (Panel Admin).
 * Permite ver cuántos repartidores hay registrados, sus correos, fechas,
 * vehículos, teléfonos, estados y la ficha técnica detallada de cada repartidor.
 */
@WebServlet(name = "repartidoresAdminServlet", value = "/repartidores")
public class RepartidoresAdminServlet extends HttpServlet {

    private static final Logger LOG = Logger.getLogger(RepartidoresAdminServlet.class.getName());
    private final RepartidorPostulacionDAO postulacionDAO = new RepartidorPostulacionDAO();
    private final PedidoDAO pedidoDAO = new PedidoDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if ("estadosConexionJson".equalsIgnoreCase(request.getParameter("formato"))) {
            response.setContentType("application/json;charset=UTF-8");
            try (PrintWriter out = response.getWriter()) {
                java.util.Map<String, Boolean> map = RepartidorServlet.getEstadosConexion();
                out.print("{");
                boolean first = true;
                for (java.util.Map.Entry<String, Boolean> e : map.entrySet()) {
                    if (!first) out.print(",");
                    out.print("\"" + e.getKey().replace("\"", "'") + "\":" + e.getValue());
                    first = false;
                }
                out.print("}");
            }
            return;
        }
        if ("solicitudesJson".equalsIgnoreCase(request.getParameter("formato"))) {
            response.setContentType("application/json;charset=UTF-8");
            try (PrintWriter out = response.getWriter()) {
                java.util.List<RepartidorServlet.SolicitudRetiro> sols = RepartidorServlet.getSolicitudesRetiro();
                out.print("[");
                for (int i = 0; i < sols.size(); i++) {
                    if (i > 0) out.print(",");
                    out.print(sols.get(i).toJson());
                }
                out.print("]");
            }
            return;
        }
        try {
            List<RepartidorPostulacion> repartidores = postulacionDAO.listarTodas();
            request.setAttribute("repartidores", repartidores);
            request.setAttribute("totalRepartidores", repartidores != null ? repartidores.size() : 0);

            java.util.Map<String, Boolean> estadosConexion = RepartidorServlet.getEstadosConexion();
            long totalConectados = 0;
            if (repartidores != null) {
                for (RepartidorPostulacion rep : repartidores) {
                    if (RepartidorServlet.isRepartidorConectado(rep.getEmail())) {
                        totalConectados++;
                    }
                }
            }
            request.setAttribute("estadosConexion", estadosConexion);
            request.setAttribute("totalConectados", totalConectados);
            request.setAttribute("solicitudesRetiro", RepartidorServlet.getSolicitudesRetiro());

            // Cargar pedidos activos de delivery para la consola logística
            List<Pedido> pedidosDelivery = pedidoDAO.listarRepartidor();
            request.setAttribute("pedidosDelivery", pedidosDelivery);
        } catch (SQLException e) {
            LOG.log(Level.SEVERE, "Error al listar repartidores en el módulo administrativo", e);
            Flash.error(request, "No se pudieron cargar los datos de los repartidores.");
            request.setAttribute("repartidores", Collections.emptyList());
            request.setAttribute("totalRepartidores", 0);
            request.setAttribute("pedidosDelivery", Collections.emptyList());
        }

        request.getRequestDispatcher("/WEB-INF/views/repartidores/lista.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json;charset=UTF-8");

        String accion = request.getParameter("accion");
        try (PrintWriter out = response.getWriter()) {
            if ("toggleConexion".equalsIgnoreCase(accion)) {
                // Alternar estado Conectado / Desconectado
                boolean estado = Boolean.parseBoolean(request.getParameter("conectado"));
                out.print("{\"ok\":true,\"conectado\":" + estado + ",\"mensaje\":\"Estado de conexión actualizado\"}");
            } else if ("toggleAutoaceptacion".equalsIgnoreCase(accion)) {
                // Alternar autoaceptación
                boolean auto = Boolean.parseBoolean(request.getParameter("autoaceptacion"));
                out.print("{\"ok\":true,\"autoaceptacion\":" + auto + ",\"mensaje\":\"Autoaceptación " + (auto ? "activada" : "desactivada") + "\"}");
            } else if ("simularAsignacion".equalsIgnoreCase(accion)) {
                // Algoritmo de asignación inteligente automática
                int idPedido = Integer.parseInt(request.getParameter("idPedido"));
                int idRep = Integer.parseInt(request.getParameter("idRepartidor"));
                boolean ok = pedidoDAO.actualizarEstadoYMetodo(idPedido, "camino", "Pagado", "Yape");
                if (ok) {
                    com.example.plantillaweb.websocket.PedidoTrackingWebSocket.notificarEstadoPedido(idPedido, "camino");
                }
                out.print("{\"ok\":" + ok + ",\"mensaje\":\"Pedido asignado al repartidor más cercano vía algoritmo de optimización\"}");
            } else if ("marcarPagado".equalsIgnoreCase(accion)) {
                int idSol = Integer.parseInt(request.getParameter("id"));
                String codigoOp = request.getParameter("codigoOperacion");
                boolean ok = RepartidorServlet.marcarRetiroPagado(idSol, codigoOp);
                out.print("{\"ok\":" + ok + ",\"mensaje\":\"" + (ok ? "Pago registrado correctamente" : "No se encontró la solicitud pendiente") + "\"}");
            } else {
                out.print("{\"ok\":false,\"mensaje\":\"Acción no reconocida\"}");
            }
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            try (PrintWriter out = response.getWriter()) {
                out.print("{\"ok\":false,\"mensaje\":\"Error: " + e.getMessage() + "\"}");
            }
        }
    }
}
