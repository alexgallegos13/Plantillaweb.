package com.example.plantillaweb.controller;

import com.example.plantillaweb.dao.AfiliacionNegocioDAO;
import com.example.plantillaweb.model.AfiliacionNegocio;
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
 * Módulo administrativo de Negocios Afiliados ("Afilia tu Negocio") para el Dashboard de Fastorder.
 * Muestra el listado de comercios y restaurantes registrados, su información fiscal (RUC),
 * datos de contacto directo por WhatsApp, documentación legal y control de activación comercial.
 */
@WebServlet(name = "afiliacionesAdminServlet", value = "/afiliaciones")
public class AfiliacionesAdminServlet extends HttpServlet {

    private static final Logger LOG = Logger.getLogger(AfiliacionesAdminServlet.class.getName());
    private final AfiliacionNegocioDAO afiliacionDAO = new AfiliacionNegocioDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            List<AfiliacionNegocio> negocios = afiliacionDAO.listarTodas();
            request.setAttribute("negocios", negocios);
            request.setAttribute("totalNegocios", negocios != null ? negocios.size() : 0);

            int activos = 0;
            int completos = 0;
            int pendientes = 0;

            if (negocios != null) {
                for (AfiliacionNegocio neg : negocios) {
                    if ("Activo".equalsIgnoreCase(neg.getEstado())) {
                        activos++;
                    } else {
                        pendientes++;
                    }
                    if (neg.getRequisitosCompletados() >= 4) {
                        completos++;
                    }
                }
            }

            request.setAttribute("totalActivos", activos);
            request.setAttribute("totalPendientes", pendientes);
            request.setAttribute("totalRequisitosCompletos", completos);
            request.getSession().setAttribute("totalNegociosAfiliados", negocios != null ? negocios.size() : 0);

        } catch (SQLException e) {
            LOG.log(Level.SEVERE, "Error al listar negocios afiliados en el módulo administrativo", e);
            Flash.error(request, "No se pudieron cargar los datos de los comercios afiliados.");
            request.setAttribute("negocios", Collections.emptyList());
            request.setAttribute("totalNegocios", 0);
            request.setAttribute("totalActivos", 0);
            request.setAttribute("totalPendientes", 0);
            request.setAttribute("totalRequisitosCompletos", 0);
        }

        request.getRequestDispatcher("/WEB-INF/views/afiliaciones/lista.jsp").forward(request, response);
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
                String nuevoEstado = request.getParameter("estado");
                if (nuevoEstado == null || nuevoEstado.isBlank()) {
                    nuevoEstado = "Activo";
                }
                boolean ok = afiliacionDAO.actualizarEstado(id, nuevoEstado);
                if (ok) {
                    out.print("{\"ok\":true,\"estado\":\"" + nuevoEstado + "\",\"mensaje\":\"Estado del comercio actualizado a " + nuevoEstado + "\"}");
                } else {
                    out.print("{\"ok\":false,\"mensaje\":\"No se pudo actualizar el estado del negocio\"}");
                }
            } else {
                out.print("{\"ok\":false,\"mensaje\":\"Acción administrativa no reconocida\"}");
            }
        } catch (Exception e) {
            LOG.log(Level.SEVERE, "Error en doPost de AfiliacionesAdminServlet", e);
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            try (PrintWriter out = response.getWriter()) {
                out.print("{\"ok\":false,\"mensaje\":\"Error interno: " + e.getMessage() + "\"}");
            }
        }
    }
}
