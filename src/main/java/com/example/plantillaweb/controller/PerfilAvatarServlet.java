package com.example.plantillaweb.controller;

import com.example.plantillaweb.dao.UsuarioDAO;
import com.example.plantillaweb.model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.sql.SQLException;
import java.util.Base64;
import java.util.UUID;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Servlet API para actualizar el avatar o foto de perfil del usuario logueado.
 * Admite tanto una imagen en Base64 (canvas 3D / recorte de foto) como una URL externa.
 */
@WebServlet(name = "perfilAvatarServlet", value = "/api/perfil/avatar")
public class PerfilAvatarServlet extends HttpServlet {

    private static final Logger LOG = Logger.getLogger(PerfilAvatarServlet.class.getName());
    private final UsuarioDAO usuarioDAO = new UsuarioDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("application/json;charset=UTF-8");

        HttpSession session = request.getSession(false);
        Usuario sesionUsuario = (session != null) ? (Usuario) session.getAttribute("usuario") : null;

        // Si la sesión es null, intentar recuperar por la cookie persistente
        if (sesionUsuario == null && request.getCookies() != null) {
            for (jakarta.servlet.http.Cookie c : request.getCookies()) {
                if ("fastorder_auth_uid".equals(c.getName()) && c.getValue() != null && !c.getValue().isBlank()) {
                    try {
                        int uid = Integer.parseInt(c.getValue().trim());
                        Usuario restaurado = usuarioDAO.obtenerPorId(uid);
                        if (restaurado != null && restaurado.isEstado()) {
                            session = request.getSession(true);
                            session.setAttribute("usuario", restaurado);
                            sesionUsuario = restaurado;
                        }
                    } catch (Exception ignored) {}
                    break;
                }
            }
        }

        // Si aún así no hay usuario autenticado en BD, pero es cliente demo en frontend, asociarlo al cliente demo ID 5 (o ID 1)
        if (sesionUsuario == null) {
            try {
                Usuario clienteDemo = usuarioDAO.obtenerPorId(5); // Usuario cliente por defecto
                if (clienteDemo == null) clienteDemo = usuarioDAO.obtenerPorId(1);
                if (clienteDemo != null) {
                    session = request.getSession(true);
                    session.setAttribute("usuario", clienteDemo);
                    sesionUsuario = clienteDemo;
                }
            } catch (Exception ignored) {}
        }

        if (sesionUsuario == null) {
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            response.getWriter().write("{\"success\":false,\"message\":\"Sesión expirada o no autenticado\"}");
            return;
        }

        String imageData = request.getParameter("imageData"); // Base64 o URL
        if (imageData == null || imageData.trim().isEmpty()) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            response.getWriter().write("{\"success\":false,\"message\":\"No se proporcionó imagen\"}");
            return;
        }

        String urlPublica = "";

        try {
            if (imageData.startsWith("data:image")) {
                // Es un archivo Base64 (del creador de avatar o selector de fotos)
                String[] partes = imageData.split(",");
                String header = partes[0];
                String base64Content = partes.length > 1 ? partes[1] : "";

                String extension = ".png";
                if (header.contains("jpeg") || header.contains("jpg")) {
                    extension = ".jpg";
                } else if (header.contains("webp")) {
                    extension = ".webp";
                }

                byte[] imageBytes = Base64.getDecoder().decode(base64Content);

                String uploadsDir = getServletContext().getRealPath("/uploads/avatars");
                if (uploadsDir == null) {
                    uploadsDir = System.getProperty("catalina.base", "/usr/local/tomcat") + "/webapps/Plantillaweb/uploads/avatars";
                }
                File folder = new File(uploadsDir);
                if (!folder.exists()) {
                    folder.mkdirs();
                }

                String filename = "avatar_user_" + sesionUsuario.getIdUsuario() + "_" + UUID.randomUUID().toString().substring(0, 8) + extension;
                File targetFile = new File(folder, filename);

                try (OutputStream os = new FileOutputStream(targetFile)) {
                    os.write(imageBytes);
                }

                urlPublica = request.getContextPath() + "/uploads/avatars/" + filename;
            } else {
                // Es una URL directa
                urlPublica = imageData.trim();
            }

            // Actualizar en base de datos
            usuarioDAO.cambiarFoto(sesionUsuario.getIdUsuario(), urlPublica);

            // Actualizar en sesión
            sesionUsuario.setFoto(urlPublica);
            session.setAttribute("usuario", sesionUsuario);

            response.getWriter().write("{\"success\":true,\"url\":\"" + urlPublica + "\",\"message\":\"Avatar actualizado exitosamente\"}");

        } catch (SQLException e) {
            LOG.log(Level.SEVERE, "Error al actualizar avatar en BD", e);
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.getWriter().write("{\"success\":false,\"message\":\"Error en base de datos\"}");
        } catch (Exception e) {
            LOG.log(Level.SEVERE, "Error procesando imagen de avatar", e);
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.getWriter().write("{\"success\":false,\"message\":\"Error al procesar la imagen\"}");
        }
    }
}
