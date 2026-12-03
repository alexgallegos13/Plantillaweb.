package com.example.plantillaweb.filter;

import com.example.plantillaweb.model.Usuario;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

/**
 * Guardián de acceso: cada perfil solo puede entrar a su propio espacio.
 * Además evita que el navegador guarde en caché páginas privadas (para que "atrás" no las muestre
 * después de cerrar sesión).
 */
@WebFilter("/*")
public class AuthFilter extends HttpFilter {

    @Override
    protected void doFilter(HttpServletRequest request, HttpServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        String contexto = request.getContextPath();
        String ruta = request.getRequestURI().substring(contexto.length());

        if (ruta.startsWith("/assets/")) {
            if (ruta.startsWith("/assets/images/") || ruta.startsWith("/assets/fonts/")
                    || ruta.endsWith(".png") || ruta.endsWith(".jpg") || ruta.endsWith(".jpeg")
                    || ruta.endsWith(".webp") || ruta.endsWith(".svg") || ruta.endsWith(".woff2")) {
                response.setHeader("Cache-Control", "public, max-age=604800");
            } else {
                response.setHeader("Cache-Control", "no-cache");
            }
        } else {
            // Cabeceras anti-caché: ni /login ni las páginas privadas deben quedar guardadas en el
            // navegador. Sin esto, tras reiniciar el servidor el navegador puede mostrar una copia
            // vieja de /login con un token CSRF que ya no coincide con la sesión nueva (403).
            response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
            response.setHeader("Pragma", "no-cache");
            response.setHeader("Expires", "0");
        }

        HttpSession session = request.getSession(false);
        Usuario usuario = session == null ? null : (Usuario) session.getAttribute("usuario");

        // Si la sesión expiró o se perdió tras recargar/reiniciar Tomcat, recuperarla mediante la cookie persistente
        if (usuario == null && request.getCookies() != null) {
            for (jakarta.servlet.http.Cookie c : request.getCookies()) {
                if ("fastorder_auth_uid".equals(c.getName()) && c.getValue() != null && !c.getValue().isBlank()) {
                    try {
                        int uid = Integer.parseInt(c.getValue().trim());
                        com.example.plantillaweb.dao.UsuarioDAO dao = new com.example.plantillaweb.dao.UsuarioDAO();
                        Usuario restaurado = dao.obtenerPorId(uid);
                        if (restaurado != null && restaurado.isEstado()) {
                            session = request.getSession(true);
                            session.setAttribute("usuario", restaurado);
                            usuario = restaurado;
                        }
                    } catch (Exception ignored) {
                    }
                    break;
                }
            }
        }

        if (esRutaPublica(ruta)) {
            chain.doFilter(request, response);
            return;
        }

        if (usuario == null) {
            java.util.logging.Logger.getLogger(AuthFilter.class.getName())
                .warning("ACCESO DENEGADO a " + ruta + " -> No hay usuario autenticado");
            response.sendRedirect(contexto + "/login");
            return;
        }

        if (ruta.equals("/") || ruta.isEmpty()) {
            String rutaInicio = usuario.getRutaInicio();
            if (rutaInicio == null) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "Perfil sin acceso asignado");
            } else {
                response.sendRedirect(contexto + rutaInicio);
            }
            return;
        }

        if (!tieneAcceso(ruta, usuario)) {
            String rutaInicio = usuario.getRutaInicio();
            if (rutaInicio == null) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "Perfil sin acceso asignado");
            } else {
                response.sendRedirect(contexto + rutaInicio);
            }
            return;
        }

        chain.doFilter(request, response);
    }

    private boolean esRutaPublica(String ruta) {
        return ruta.equals("/login") || ruta.equals("/auth/google") || ruta.startsWith("/assets/") 
            || ruta.startsWith("/uploads/")
            || ruta.equals("/manifest.json") || ruta.equals("/sw.js")
            || ruta.equals("/cliente") || ruta.startsWith("/cliente/")
            || ruta.equals("/api/perfil/avatar")
            || ruta.equals("/repartidor/registro") || ruta.equals("/repartidor/verificar")
            || ruta.startsWith("/tracking/") || ruta.equals("/test-tracking.jsp") || ruta.equals("/api/reniec") || ruta.equals("/api/sunat-ruc")
            || ruta.equals("/api/operador") || ruta.equals("/api/vehiculo")
            || ruta.startsWith("/api/stripe/")
            || ruta.startsWith("/api/sunat")
            || ruta.startsWith("/api/enviar-codigo-whatsapp")
            || ruta.startsWith("/api/validar-codigo-whatsapp")
            || ruta.startsWith("/api/afiliar-negocio")
            || ruta.equals("/api/portal-login")
            || ruta.startsWith("/api/actualizar-tienda")
            || ruta.startsWith("/api/repartidor/ubicacion")
            || ruta.equals("/bumam") || ruta.startsWith("/bumam/")
            || ruta.equals("/salon") || ruta.startsWith("/salon/")
            || ruta.startsWith("/api/salon/")
            || ruta.equals("/configurar") || ruta.startsWith("/configurar/");
    }

    private boolean tieneAcceso(String ruta, Usuario usuario) {
        if (ruta.equals("/logout")) {
            return true;
        }
        if (ruta.equals("/cliente") || ruta.startsWith("/cliente/")) {
            return true; // Acceso libre a la carta digital de Fastorder
        }
        if (ruta.equals("/cajero") || ruta.startsWith("/cajero/")) {
            return usuario.isCajero() || usuario.isAdministrador();
        }
        if (ruta.equals("/pedidos") || ruta.startsWith("/pedidos/")) {
            return usuario.isCocina() || usuario.isAdministrador() || usuario.isCajero() || usuario.isMozo();
        }
        if (ruta.equals("/salon") || ruta.startsWith("/salon/") || ruta.startsWith("/api/salon/")) {
            return usuario.isAdministrador() || usuario.isCajero() || usuario.isMozo();
        }
        if (ruta.equals("/repartidores") || ruta.startsWith("/repartidores/")) {
            return usuario.isAdministrador();
        }
        if (ruta.equals("/afiliaciones") || ruta.startsWith("/afiliaciones/")) {
            return usuario.isAdministrador();
        }
        if (ruta.equals("/repartidor") || ruta.startsWith("/repartidor/")) {
            return usuario.isRepartidor() || usuario.isAdministrador();
        }
        return usuario.isAdministrador();
    }
}
