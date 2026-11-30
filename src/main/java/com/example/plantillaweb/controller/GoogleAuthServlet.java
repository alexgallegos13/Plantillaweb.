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

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.sql.SQLException;
import java.util.Base64;
import java.util.UUID;
import java.util.logging.Level;
import java.util.logging.Logger;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Autenticación mediante Google Identity Services (OAuth 2.0 / OpenID Connect).
 * Recibe el token JWT (credential) firmado por Google, extrae el perfil del cliente
 * y lo inicia en sesión o lo registra automáticamente como Cliente activo.
 */
@WebServlet(name = "googleAuthServlet", value = "/auth/google")
public class GoogleAuthServlet extends HttpServlet {

    private static final Logger LOG = Logger.getLogger(GoogleAuthServlet.class.getName());
    private final UsuarioDAO usuarioDAO = new UsuarioDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String credential = request.getParameter("credential");

        if (credential == null || credential.isBlank()) {
            Flash.error(request, "No se recibió la credencial de Google.");
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        try {
            // Decodificar la carga útil (Payload) del JWT de Google
            String[] parts = credential.split("\\.");
            if (parts.length < 2) {
                Flash.error(request, "Token de Google con formato inválido.");
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }

            String payloadJson = new String(Base64.getUrlDecoder().decode(parts[1]), StandardCharsets.UTF_8);

            String email = extraerCampo(payloadJson, "email");
            String nombreCompleto = extraerCampo(payloadJson, "name");
            String givenName = extraerCampo(payloadJson, "given_name");
            String familyName = extraerCampo(payloadJson, "family_name");
            String picture = extraerCampo(payloadJson, "picture");

            if (email == null || email.isBlank()) {
                Flash.error(request, "La cuenta de Google no contiene un correo electrónico válido.");
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }

            // Buscar si ya existe en la base de datos
            Usuario u = usuarioDAO.buscarPorUsuario(email.trim());
            boolean esPrimerIngreso = false;

            if (u == null) {
                esPrimerIngreso = true;
                // Registrar automáticamente como nuevo Cliente
                u = new Usuario();
                u.setEmail(email.trim().toLowerCase());
                
                String username = email.split("@")[0].replaceAll("[^a-zA-Z0-9_.-]", "");
                if (username.length() > 30) username = username.substring(0, 30);
                u.setUsuario(username);
                
                u.setNombres(givenName != null && !givenName.isBlank() ? givenName : (nombreCompleto != null ? nombreCompleto : "Cliente"));
                u.setApellidos(familyName != null && !familyName.isBlank() ? familyName : "Google");
                u.setDni("G-" + UUID.randomUUID().toString().substring(0, 6));
                u.setIdRol(3); // Rol Cliente
                u.setEstado(true);
                u.setPassword(Password.encriptar(UUID.randomUUID().toString()));
                if (picture != null && !picture.isBlank()) {
                    u.setFoto(picture.trim());
                }

                usuarioDAO.insertar(u);
                u = usuarioDAO.buscarPorUsuario(email.trim());
            } else if (picture != null && !picture.isBlank()) {
                // Si el usuario ya existía pero actualizó o cambió su foto de Google, actualizarla en la base de datos
                if (u.getFoto() == null || !picture.trim().equals(u.getFoto().trim())) {
                    u.setFoto(picture.trim());
                    usuarioDAO.actualizar(u);
                }
            }

            if (u != null) {
                request.changeSessionId();
                request.getSession().setAttribute("usuario", u);
                // Solo muestra la animación de bienvenida si es la primera vez que se registra/ingresa
                if (esPrimerIngreso) {
                    request.getSession().setAttribute("mostrar_firma_google", true);
                }
                Flash.exito(request, "¡Bienvenido a Fastorder, " + u.getNombres() + "!");
                String rutaInicio = u.getRutaInicio() != null ? u.getRutaInicio() : "/cliente";
                response.sendRedirect(request.getContextPath() + rutaInicio);
                return;
            }

        } catch (SQLException e) {
            LOG.log(Level.SEVERE, "Error de base de datos durante autenticación con Google", e);
            Flash.error(request, "Error de conexión al iniciar sesión con Google.");
        } catch (Exception e) {
            LOG.log(Level.SEVERE, "Error procesando autenticación con Google", e);
            Flash.error(request, "No se pudo procesar la cuenta de Google.");
        }

        response.sendRedirect(request.getContextPath() + "/login");
    }

    private String extraerCampo(String json, String campo) {
        Pattern pattern = Pattern.compile("\"" + Pattern.quote(campo) + "\"\\s*:\\s*\"([^\"]*)\"");
        Matcher matcher = pattern.matcher(json);
        return matcher.find() ? matcher.group(1) : null;
    }
}
