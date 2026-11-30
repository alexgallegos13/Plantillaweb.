package com.example.plantillaweb.security;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.FilterConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Filtro global de captura de excepciones para evitar fugas de información,
 * consultas SQL o stack traces sensibles al cliente.
 */
@WebFilter(filterName = "GlobalExceptionHandlerFilter", urlPatterns = {"/*"})
public class GlobalExceptionHandlerFilter implements Filter {

    private static final Logger LOGGER = Logger.getLogger(GlobalExceptionHandlerFilter.class.getName());

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        try {
            chain.doFilter(request, response);
        } catch (Throwable t) {
            HttpServletRequest req = (HttpServletRequest) request;
            HttpServletResponse res = (HttpServletResponse) response;

            // Log detallado en servidor interno
            LOGGER.log(Level.SEVERE, "Excepción capturada de forma segura en ruta: " + req.getRequestURI(), t);

            if (!res.isCommitted()) {
                res.reset();
                res.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);

                String accept = req.getHeader("Accept");
                if (accept != null && accept.contains("application/json")) {
                    res.setContentType("application/json;charset=UTF-8");
                    res.getWriter().write("{\"success\":false,\"message\":\"Ha ocurrido un error interno. Por favor intente más tarde.\"}");
                } else {
                    res.setContentType("text/html;charset=UTF-8");
                    res.getWriter().write("<!DOCTYPE html><html><head><meta charset='UTF-8'><title>Error</title></head>"
                            + "<body style='font-family:sans-serif;text-align:center;padding:50px;'>"
                            + "<h2>Error en la solicitud</h2>"
                            + "<p>Se ha producido un error inesperado al procesar su solicitud. Por motivos de seguridad los detalles técnicos no se exponen.</p>"
                            + "<a href='" + req.getContextPath() + "/' style='display:inline-block;margin-top:20px;padding:10px 20px;background:#0d6efd;color:white;text-decoration:none;border-radius:6px;'>Volver al inicio</a>"
                            + "</body></html>");
                }
            }
        }
    }

    @Override
    public void destroy() {}
}
