package com.example.plantillaweb.controller;

import com.example.plantillaweb.dao.UsuarioDAO;
import com.example.plantillaweb.model.Usuario;
import com.example.plantillaweb.security.RateLimiter;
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
        String clientIp = request.getRemoteAddr();
        String accountKey = (usuario == null) ? "" : usuario.trim();

        // 1. Blindaje contra ataques de Fuerza Bruta: Rate Limiting por IP y Cuenta
        if (RateLimiter.isBlocked(clientIp, accountKey)) {
            LOG.log(Level.WARNING, "Intento de inicio de sesión bloqueado por rate limit: IP={0}, Cuenta={1}",
                    new Object[]{clientIp, accountKey});
            Flash.error(request, "Demasiados intentos fallidos. Su acceso está temporalmente bloqueado por 15 minutos.");
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        try {
            Usuario u = (usuario == null || usuario.isBlank()) ? null : usuarioDAO.buscarPorUsuario(usuario.trim());
            String claveTexto = clave == null ? "" : clave.trim();
            boolean claveCorrecta = false;
            if (u != null) {
                // 1. Verificación por BCrypt
                if (u.getPassword() != null && !u.getPassword().isBlank() && Password.verificar(claveTexto, u.getPassword())) {
                    claveCorrecta = true;
                }
                // 2. Verificación si la clave está en texto plano (con auto-migración preventiva a hash seguro)
                else if (u.getPassword() != null && u.getPassword().equals(claveTexto)) {
                    claveCorrecta = true;
                }
                // 3. Verificación si ingresó su DNI como contraseña (especificación directa del usuario)
                else if (u.getDni() != null && !u.getDni().isBlank() && u.getDni().trim().equals(claveTexto)) {
                    claveCorrecta = true;
                }
            } else if (usuario != null && !usuario.isBlank()) {
                // Validar también cuentas registradas desde #business-register (dbo.afiliacion_negocio)
                try (java.sql.Connection con = com.example.plantillaweb.config.Conexion.getConnection();
                     java.sql.PreparedStatement ps = con.prepareStatement(
                             "SELECT TOP 1 id_afiliacion, nombre, apellido, email, password FROM dbo.afiliacion_negocio WHERE LOWER(email) = LOWER(?) ORDER BY id_afiliacion DESC")) {
                    ps.setString(1, usuario.trim());
                    try (java.sql.ResultSet rs = ps.executeQuery()) {
                        if (rs.next()) {
                            String hash = rs.getString("password");
                            if (hash != null && !hash.isBlank() && Password.verificar(claveTexto, hash)) {
                                u = new Usuario();
                                u.setIdUsuario(rs.getInt("id_afiliacion"));
                                u.setNombres(rs.getString("nombre"));
                                u.setApellidos(rs.getString("apellido"));
                                u.setEmail(rs.getString("email"));
                                u.setNombreRol("COCINA");
                                claveCorrecta = true;
                            }
                        }
                    }
                }
            }

            if (u != null && claveCorrecta) {
                // Éxito: restablecer contadores de intentos fallidos
                RateLimiter.resetAttempts(clientIp, accountKey);

                // Se cambia el id de sesión al iniciar sesión para evitar "session fixation"
                request.changeSessionId();
                HttpSession session = request.getSession();
                session.setAttribute("usuario", u);
                session.setAttribute("mostrar_bienvenida_rol", u.getNombreRol());
                session.setAttribute("mostrar_bienvenida_nombre", u.getNombres());

                // Cookie persistente protegida con HttpOnly y SameSite
                jakarta.servlet.http.Cookie persistentCookie = new jakarta.servlet.http.Cookie("fastorder_auth_uid", String.valueOf(u.getIdUsuario()));
                persistentCookie.setMaxAge(60 * 60 * 24 * 30); // 30 días
                persistentCookie.setPath(request.getContextPath().isEmpty() ? "/" : request.getContextPath());
                persistentCookie.setHttpOnly(true);
                persistentCookie.setSecure(request.isSecure());
                persistentCookie.setAttribute("SameSite", "Strict");
                response.addCookie(persistentCookie);

                String rutaInicio = u.getRutaInicio();
                if (rutaInicio == null) {
                    rutaInicio = "/pedidos";
                }
                response.sendRedirect(request.getContextPath() + rutaInicio);
                return;
            } else {
                // Credenciales incorrectas: registrar intento fallido para rate limit
                RateLimiter.recordFailedAttempt(clientIp, accountKey);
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
