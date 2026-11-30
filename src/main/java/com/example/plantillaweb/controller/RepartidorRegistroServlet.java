package com.example.plantillaweb.controller;

import com.example.plantillaweb.dao.RepartidorPostulacionDAO;
import com.example.plantillaweb.dao.UsuarioDAO;
import com.example.plantillaweb.model.RepartidorPostulacion;
import com.example.plantillaweb.model.Usuario;
import com.example.plantillaweb.util.Password;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;
import java.nio.charset.StandardCharsets;
import java.sql.SQLException;
import java.util.Base64;
import java.util.UUID;
import java.util.logging.Level;
import java.util.logging.Logger;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

@WebServlet(name = "repartidorRegistroServlet", value = {"/repartidor/registro", "/repartidor/verificar"})
public class RepartidorRegistroServlet extends HttpServlet {

    private static final Logger LOG = Logger.getLogger(RepartidorRegistroServlet.class.getName());
    private final RepartidorPostulacionDAO postulacionDAO = new RepartidorPostulacionDAO();
    private final UsuarioDAO usuarioDAO = new UsuarioDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String servletPath = request.getServletPath();
        if ("/repartidor/verificar".equals(servletPath)) {
            // Verificar si el usuario actualmente en sesión tiene rol de repartidor
            response.setContentType("application/json;charset=UTF-8");
            HttpSession session = request.getSession(false);
            Usuario usuario = session != null ? (Usuario) session.getAttribute("usuario") : null;
            try (PrintWriter out = response.getWriter()) {
                if (usuario != null && usuario.isRepartidor()) {
                    out.print("{\"ok\":true,\"registrado\":true,\"email\":\"" + escape(usuario.getEmail()) + "\"}");
                } else if (usuario != null) {
                    out.print("{\"ok\":true,\"registrado\":false,\"email\":\"" + escape(usuario.getEmail()) + "\",\"mensaje\":\"Tu cuenta está registrada como cliente pero aún no has completado el formulario de repartidor. Completa el registro para ingresar a Fastorder Pe.\"}");
                } else {
                    out.print("{\"ok\":true,\"registrado\":false,\"requiereAuth\":true,\"mensaje\":\"Debes iniciar sesión con tu cuenta de Google registrada como repartidor.\"}");
                }
            }
            return;
        }

        // Si se llama GET /repartidor/registro, redirigir a cliente con el modal abierto
        response.sendRedirect(request.getContextPath() + "/cliente#repartidor-registro");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json;charset=UTF-8");

        String servletPath = request.getServletPath();
        PrintWriter out = response.getWriter();

        try {
            if ("/repartidor/verificar".equals(servletPath)) {
                procesarVerificacionGoogle(request, out);
            } else {
                procesarRegistroPostulacion(request, out);
            }
        } catch (Exception e) {
            LOG.log(Level.SEVERE, "Error en RepartidorRegistroServlet", e);
            out.print("{\"ok\":false,\"mensaje\":\"Error interno al registrar: " + escape(e.getMessage()) + "\"}");
        }
    }

    private void procesarVerificacionGoogle(HttpServletRequest request, PrintWriter out) throws SQLException {
        String credential = request.getParameter("credential");
        String email = request.getParameter("email");

        if (credential != null && !credential.isBlank()) {
            try {
                String[] parts = credential.split("\\.");
                if (parts.length >= 2) {
                    String payloadJson = new String(Base64.getUrlDecoder().decode(parts[1]), StandardCharsets.UTF_8);
                    String googleEmail = extraerCampo(payloadJson, "email");
                    if (googleEmail != null && !googleEmail.isBlank()) {
                        email = googleEmail.trim();
                    }
                }
            } catch (Exception e) {
                LOG.log(Level.WARNING, "Error al decodificar JWT en verificación repartidor", e);
            }
        }

        if (email == null || email.isBlank()) {
            out.print("{\"ok\":false,\"mensaje\":\"No se pudo obtener el correo de la cuenta.\"}");
            return;
        }

        email = email.trim().toLowerCase();
        boolean existePostulacion = postulacionDAO.existePorEmail(email);
        Usuario u = usuarioDAO.buscarPorUsuario(email);
        boolean esRepartidor = (u != null && u.isRepartidor()) || existePostulacion;

        if (esRepartidor) {
            // Asegurar que en base de datos esté marcado como repartidor si tiene postulación
            if (u != null && !u.isEsRepartidor()) {
                usuarioDAO.marcarComoRepartidor(u.getIdUsuario());
                u.setEsRepartidor(true);
            }
            if (u != null) {
                request.getSession().setAttribute("usuario", u);
            }
            out.print("{\"ok\":true,\"registrado\":true,\"email\":\"" + escape(email) + "\",\"redirect\":\"" + request.getContextPath() + "/repartidor\"}");
        } else {
            out.print("{\"ok\":true,\"registrado\":false,\"email\":\"" + escape(email) + "\",\"mensaje\":\"La cuenta (" + escape(email) + ") no se encuentra registrada como repartidor.\\n\\nPara ingresar a Fastorder Pe debes completar primero el formulario en 'Reparte con nosotros'.\"}");
        }
    }

    private void procesarRegistroPostulacion(HttpServletRequest request, PrintWriter out) throws SQLException {
        String nombres = request.getParameter("nombres");
        String apellidos = request.getParameter("apellidos");
        String email = request.getParameter("email");
        String telefono = request.getParameter("telefono");
        String edadStr = request.getParameter("edad");
        String tipoDocumento = request.getParameter("tipoDocumento");
        String numeroDocumento = request.getParameter("numeroDocumento");
        String tipoVehiculo = request.getParameter("tipoVehiculo");
        String licenciaConducir = request.getParameter("licenciaConducir");
        String soatVigente = request.getParameter("soatVigente");
        String tarjetaPropiedadPlaca = request.getParameter("tarjetaPropiedadPlaca");
        String sistemaOperativoCelular = request.getParameter("sistemaOperativoCelular");
        if (sistemaOperativoCelular == null || sistemaOperativoCelular.isBlank()) {
            sistemaOperativoCelular = "Android / iOS";
        }
        boolean tieneInternetCamara = true;
        String bancoNombre = request.getParameter("bancoNombre");
        String cuentaBancaria = request.getParameter("cuentaBancaria");
        String numeroYapePlin = request.getParameter("numeroYapePlin");
        String metodoPagoPreferido = request.getParameter("metodoPagoPreferido");
        String ruc = request.getParameter("ruc");
        String cuentaDetraccionesBn = request.getParameter("cuentaDetraccionesBn");
        boolean validadoPeyarider = "true".equalsIgnoreCase(request.getParameter("validadoPeyarider"))
                || "on".equalsIgnoreCase(request.getParameter("validadoPeyarider"))
                || "1".equals(request.getParameter("validadoPeyarider"));

        // Validaciones obligatorias
        if (email == null || email.isBlank()) {
            out.print("{\"ok\":false,\"mensaje\":\"El correo electrónico es obligatorio.\"}");
            return;
        }
        if (nombres == null || nombres.isBlank() || apellidos == null || apellidos.isBlank()) {
            out.print("{\"ok\":false,\"mensaje\":\"Nombres y apellidos son obligatorios.\"}");
            return;
        }

        int edad = 0;
        try {
            edad = Integer.parseInt(edadStr);
        } catch (Exception e) {
            edad = 0;
        }

        if (edad < 18) {
            out.print("{\"ok\":false,\"mensaje\":\"Requisito obligatorio: Debes tener como mínimo 18 años para registrarte como repartidor.\"}");
            return;
        }

        if (numeroDocumento == null || numeroDocumento.isBlank()) {
            out.print("{\"ok\":false,\"mensaje\":\"El número de documento vigente es obligatorio.\"}");
            return;
        }

        // Si no ingresó ni Yape ni cuenta bancaria, se usa el celular por defecto para Yape
        if ((numeroYapePlin == null || numeroYapePlin.isBlank()) && (cuentaBancaria == null || cuentaBancaria.isBlank())) {
            numeroYapePlin = telefono != null ? telefono.trim() : "";
        }
        if (metodoPagoPreferido == null || metodoPagoPreferido.isBlank()) {
            metodoPagoPreferido = "Yape / Plin";
        }

        email = email.trim().toLowerCase();

        // Buscar o crear usuario en dbo.usuario con 2 roles: Cliente y Repartidor
        Usuario u = usuarioDAO.buscarPorUsuario(email);
        if (u == null) {
            u = new Usuario();
            u.setEmail(email);
            String username = email.split("@")[0].replaceAll("[^a-zA-Z0-9_.-]", "");
            if (username.length() > 30) username = username.substring(0, 30);
            u.setUsuario(username);
            u.setNombres(nombres.trim());
            u.setApellidos(apellidos.trim());
            u.setDni(numeroDocumento.length() <= 8 ? numeroDocumento.trim() : numeroDocumento.substring(0, 8));
            u.setIdRol(3); // Rol Cliente
            u.setEstado(true);
            u.setPassword(Password.encriptar(UUID.randomUUID().toString()));
            u.setEsRepartidor(true); // Rol secundario Repartidor activo!
            usuarioDAO.insertar(u);
            u = usuarioDAO.buscarPorUsuario(email);
            if (u != null) {
                usuarioDAO.marcarComoRepartidor(u.getIdUsuario());
                u.setEsRepartidor(true);
            }
        } else {
            usuarioDAO.marcarComoRepartidor(u.getIdUsuario());
            u.setEsRepartidor(true);
        }

        // Registrar la postulación completa
        RepartidorPostulacion post = new RepartidorPostulacion();
        post.setIdUsuario(u != null ? u.getIdUsuario() : null);
        post.setEmail(email);
        post.setNombres(safeSubstring(nombres, 95));
        post.setApellidos(safeSubstring(apellidos, 95));
        post.setTelefono(safeSubstring(telefono, 24));
        post.setEdad(edad);
        post.setTipoDocumento(safeSubstring(tipoDocumento != null ? tipoDocumento : "DNI peruano", 45));
        post.setNumeroDocumento(safeSubstring(numeroDocumento, 28));
        post.setTipoVehiculo(safeSubstring(tipoVehiculo != null ? tipoVehiculo : "Moto propia", 28));
        post.setLicenciaConducir(safeSubstring(licenciaConducir, 250));
        post.setSoatVigente(safeSubstring(soatVigente, 250));
        post.setTarjetaPropiedadPlaca(safeSubstring(tarjetaPropiedadPlaca, 95));
        post.setSistemaOperativoCelular(safeSubstring(sistemaOperativoCelular, 95));
        post.setTieneInternetCamara(tieneInternetCamara);
        post.setBancoNombre(safeSubstring(bancoNombre, 95));
        post.setCuentaBancaria(safeSubstring(cuentaBancaria, 55));
        post.setNumeroYapePlin(safeSubstring(numeroYapePlin, 20));
        post.setMetodoPagoPreferido(safeSubstring(metodoPagoPreferido, 45));
        post.setRuc(safeSubstring(ruc, 15));
        post.setCuentaDetraccionesBn(safeSubstring(cuentaDetraccionesBn, 55));
        post.setValidadoPeyarider(validadoPeyarider);
        post.setEstado("Aprobado");

        boolean guardado = postulacionDAO.insertar(post);

        if (guardado) {
            // Actualizar la sesión actual para reflejar los dos roles de inmediato
            if (u != null) {
                request.getSession().setAttribute("usuario", u);
            }
            out.print("{\"ok\":true,\"mensaje\":\"¡Felicidades! Tu registro como repartidor ha sido completado y aprobado con éxito.\\n\\nAhora tu cuenta cuenta con ambos roles (Cliente y Repartidor) y tienes acceso habilitado a Fastorder Pe.\",\"redirect\":\"" + request.getContextPath() + "/repartidor\"}");
        } else {
            out.print("{\"ok\":false,\"mensaje\":\"No se pudo guardar la postulación. Intenta nuevamente.\"}");
        }
    }

    private String safeSubstring(String val, int maxLen) {
        if (val == null) return "";
        val = val.trim();
        return val.length() > maxLen ? val.substring(0, maxLen) : val;
    }

    private String extraerCampo(String json, String campo) {
        Pattern pattern = Pattern.compile("\"" + Pattern.quote(campo) + "\"\\s*:\\s*\"([^\"]*)\"");
        Matcher matcher = pattern.matcher(json);
        return matcher.find() ? matcher.group(1) : null;
    }

    private String escape(String val) {
        if (val == null) return "";
        return val.replace("\\", "\\\\").replace("\"", "\\\"").replace("\n", "\\n").replace("\r", "");
    }
}
