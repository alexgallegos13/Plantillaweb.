package com.example.plantillaweb.controller;

import com.example.plantillaweb.dao.UsuarioDAO;
import com.example.plantillaweb.model.Usuario;
import com.example.plantillaweb.util.Flash;
import com.example.plantillaweb.util.Password;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;

/** Pantalla de inicio de sesión: es la única ruta pública además de /assets/*. */
@WebServlet(name = "loginServlet", value = "/login")
public class LoginServlet extends HttpServlet {

    private static final Logger LOG = Logger.getLogger(LoginServlet.class.getName());
    private final UsuarioDAO usuarioDAO = new UsuarioDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        Usuario usuario = session == null ? null : (Usuario) session.getAttribute("usuario");

        // Revisar si existe cookie persistente para auto-redirección
        if (usuario == null && request.getCookies() != null) {
            for (jakarta.servlet.http.Cookie c : request.getCookies()) {
                if ("fastorder_auth_uid".equals(c.getName()) && c.getValue() != null && !c.getValue().isBlank()) {
                    try {
                        int uid = Integer.parseInt(c.getValue().trim());
                        Usuario u = usuarioDAO.obtenerPorId(uid);
                        if (u != null && u.isEstado()) {
                            request.getSession().setAttribute("usuario", u);
                            usuario = u;
                        }
                    } catch (Exception ignored) {
                    }
                    break;
                }
            }
        }

        if (usuario != null && usuario.getRutaInicio() != null) {
            response.sendRedirect(request.getContextPath() + usuario.getRutaInicio());
            return;
        }
        request.getRequestDispatcher("/WEB-INF/views/auth/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String usuario = request.getParameter("usuario");
        String clave = request.getParameter("password");

        try {
            Usuario u = (usuario == null || usuario.isBlank()) ? null : usuarioDAO.buscarPorUsuario(usuario.trim());
            String claveTexto = clave == null ? "" : clave.trim();
            boolean claveCorrecta = false;
            if (u != null) {
                // 1. Verificación por BCrypt
                if (u.getPassword() != null && !u.getPassword().isBlank() && Password.verificar(claveTexto, u.getPassword())) {
                    claveCorrecta = true;
                }
                // 2. Verificación si la clave está en texto plano
                else if (u.getPassword() != null && u.getPassword().equals(claveTexto)) {
                    claveCorrecta = true;
                }
                // 3. Verificación si ingresó su DNI como contraseña (especificación directa del usuario)
                else if (u.getDni() != null && !u.getDni().isBlank() && u.getDni().trim().equals(claveTexto)) {
                    claveCorrecta = true;
                }
            }

            if (u != null && claveCorrecta) {
                // Se cambia el id de sesión al iniciar sesión para evitar "session fixation"
                request.changeSessionId();
                HttpSession session = request.getSession();
                session.setAttribute("usuario", u);
                session.setAttribute("mostrar_bienvenida_rol", u.getNombreRol());
                session.setAttribute("mostrar_bienvenida_nombre", u.getNombres());

                // Cookie persistente para que la sesión NUNCA se cierre al recargar la página
                jakarta.servlet.http.Cookie persistentCookie = new jakarta.servlet.http.Cookie("fastorder_auth_uid", String.valueOf(u.getIdUsuario()));
                persistentCookie.setMaxAge(60 * 60 * 24 * 30); // 30 días
                persistentCookie.setPath(request.getContextPath().isEmpty() ? "/" : request.getContextPath());
                persistentCookie.setHttpOnly(true);
                response.addCookie(persistentCookie);

                String rutaInicio = u.getRutaInicio();
                if (rutaInicio == null) {
                    rutaInicio = "/pedidos";
                }
                response.sendRedirect(request.getContextPath() + rutaInicio);
                return;
            }
        } catch (SQLException e) {
            LOG.log(Level.SEVERE, "Error consultando el usuario en el login", e);
            Flash.error(request, "No se pudo validar el usuario. Intenta nuevamente.");
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        Flash.error(request, "Usuario o contraseña incorrectos");
        response.sendRedirect(request.getContextPath() + "/login");
    }
}
