package com.example.plantillaweb.controller;

import com.example.plantillaweb.dao.PedidoDAO;
import com.example.plantillaweb.dao.RepartidorPostulacionDAO;
import com.example.plantillaweb.dao.RolDAO;
import com.example.plantillaweb.dao.UsuarioDAO;
import com.example.plantillaweb.model.Pedido;
import com.example.plantillaweb.model.RepartidorPostulacion;
import com.example.plantillaweb.model.Usuario;
import com.example.plantillaweb.util.Flash;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;
import java.util.Collections;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Dashboard principal del sistema con diseño clásico Fastorder.
 * Muestra el resumen y la lista completa de pedidos reales con datos de cliente, correo, estado y fecha,
 * así como la lista completa de postulaciones de repartidores registrados.
 */
@WebServlet(name = "dashboardServlet", value = "/dashboard")
public class DashboardServlet extends HttpServlet {

    private static final Logger LOG = Logger.getLogger(DashboardServlet.class.getName());
    private final UsuarioDAO usuarioDAO = new UsuarioDAO();
    private final RolDAO rolDAO = new RolDAO();
    private final PedidoDAO pedidoDAO = new PedidoDAO();
    private final RepartidorPostulacionDAO postulacionDAO = new RepartidorPostulacionDAO();
    private final com.example.plantillaweb.dao.AfiliacionNegocioDAO afiliacionDAO = new com.example.plantillaweb.dao.AfiliacionNegocioDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            request.setAttribute("totalUsuarios", usuarioDAO.contarActivos());
            request.setAttribute("totalRoles", rolDAO.contar());

            List<Pedido> pedidos = pedidoDAO.listarTodos();
            request.setAttribute("pedidos", pedidos);
            request.setAttribute("totalPedidos", pedidos != null ? pedidos.size() : 0);

            List<Usuario> usuarios = usuarioDAO.listar("", 1, 5000);
            request.setAttribute("usuarios", usuarios);

            List<RepartidorPostulacion> postulaciones = postulacionDAO.listarTodas();
            request.setAttribute("postulacionesRepartidor", postulaciones);
            request.setAttribute("totalRepartidoresPostulados", postulaciones != null ? postulaciones.size() : 0);

            int totalAfiliados = afiliacionDAO.contar();
            request.setAttribute("totalNegociosAfiliados", totalAfiliados);
            request.getSession().setAttribute("totalNegociosAfiliados", totalAfiliados);
        } catch (SQLException e) {
            LOG.log(Level.SEVERE, "Error cargando los datos del dashboard", e);
            Flash.error(request, "No se pudieron cargar los datos del dashboard.");
            request.setAttribute("totalUsuarios", 0);
            request.setAttribute("totalRoles", 0);
            request.setAttribute("pedidos", Collections.emptyList());
            request.setAttribute("totalPedidos", 0);
            request.setAttribute("usuarios", Collections.emptyList());
            request.setAttribute("postulacionesRepartidor", Collections.emptyList());
            request.setAttribute("totalRepartidoresPostulados", 0);
            request.setAttribute("totalNegociosAfiliados", 0);
        }
        request.getRequestDispatcher("/WEB-INF/views/dashboard/index.jsp").forward(request, response);
    }
}
