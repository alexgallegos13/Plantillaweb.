package com.example.plantillaweb.controller;

import com.example.plantillaweb.config.Conexion;
import com.example.plantillaweb.dao.RepartidorPostulacionDAO;
import com.example.plantillaweb.model.Usuario;
import com.example.plantillaweb.util.Password;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.PrintWriter;
import java.security.SecureRandom;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Endpoint backend para el flujo de verificación de código por WhatsApp y afiliación de negocios:
 * - POST /api/enviar-codigo-whatsapp: genera código aleatorio de 6 dígitos con expiración de 5 minutos y lo envía por OpenWA.
 * - POST /api/validar-codigo-whatsapp: valida el código; límite de 3 intentos fallidos (bloqueo por 4 minutos).
 * - POST /api/afiliar-negocio: registra en base de datos dbo.afiliacion_negocio.
 * - GET  /api/afiliar-negocio: lista todos los negocios afiliados para el Dashboard.
 */
@WebServlet(name = "whatsAppVerificationServlet", urlPatterns = {"/api/enviar-codigo-whatsapp", "/api/validar-codigo-whatsapp", "/api/afiliar-negocio", "/api/portal-login", "/api/actualizar-tienda"})
public class WhatsAppVerificationServlet extends HttpServlet {

    private static final Logger LOG = Logger.getLogger(WhatsAppVerificationServlet.class.getName());
    private static final SecureRandom RANDOM = new SecureRandom();
    // Registro en memoria como respaldo (además de la sesión HTTP)
    private static final Map<String, VerificationRecord> CODIGOS_ACTIVOS = new ConcurrentHashMap<>();

    public static class VerificationRecord {
        public String telefono;
        public String codigo;
        public long expiraEnMillis;
        public boolean verificado;
        public int intentosFallidos = 0;
        public long bloqueadoHasta = 0;

        public VerificationRecord(String telefono, String codigo, long expiraEnMillis) {
            this.telefono = telefono;
            this.codigo = codigo;
            this.expiraEnMillis = expiraEnMillis;
            this.verificado = false;
        }

        public boolean estaBloqueado() {
            return System.currentTimeMillis() < bloqueadoHasta;
        }

        public long segundosParaDesbloqueo() {
            long diff = bloqueadoHasta - System.currentTimeMillis();
            return diff > 0 ? (diff / 1000) : 0;
        }

        public boolean estaExpirado() {
            return System.currentTimeMillis() > expiraEnMillis;
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String uri = request.getRequestURI();
        if (uri.endsWith("/afiliar-negocio")) {
            listarAfiliaciones(response);
        } else {
            response.sendError(HttpServletResponse.SC_METHOD_NOT_ALLOWED);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json;charset=UTF-8");
        String uri = request.getRequestURI();

        // 1. Manejo de Login Portal (Administrador / Delivery)
        if (uri.endsWith("/portal-login")) {
            loginPortal(request, response);
            return;
        }

        // 2. Manejo de Afiliación en Base de Datos
        if (uri.endsWith("/afiliar-negocio")) {
            guardarAfiliacion(request, response);
            return;
        }

        // 3. Manejo de Actualización de Tienda (Clon Llamafood - Checklist y Datos de la Tienda)
        if (uri.endsWith("/actualizar-tienda")) {
            actualizarTienda(request, response);
            return;
        }

        // 2. Parámetros de WhatsApp
        String telefono = request.getParameter("telefono");
        String codigoIngresado = request.getParameter("codigo");

        if (telefono == null || telefono.isBlank()) {
            String body = readBody(request);
            if (body != null) {
                telefono = extractJsonField(body, "telefono");
                if (codigoIngresado == null) {
                    codigoIngresado = extractJsonField(body, "codigo");
                }
            }
        }

        if (telefono != null) {
            telefono = telefono.replaceAll("\\D", "");
            if (telefono.startsWith("51") && telefono.length() > 9) {
                telefono = telefono.substring(2);
            }
        }

        PrintWriter out = response.getWriter();

        if (uri.endsWith("/enviar-codigo-whatsapp")) {
            // =================================================================
            // FLUJO 1: GENERAR Y ENVIAR CÓDIGO POR WHATSAPP
            // =================================================================
            if (telefono == null || telefono.length() != 9) {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                out.print("{\"ok\":false,\"mensaje\":\"Número de teléfono inválido. Debe contener 9 dígitos.\"}");
                return;
            }

            VerificationRecord existing = CODIGOS_ACTIVOS.get(telefono);
            if (existing != null && existing.estaBloqueado()) {
                long segs = existing.segundosParaDesbloqueo();
                response.setStatus(429); // Too Many Requests
                out.print("{\"ok\":false,\"bloqueado\":true,\"segundos_restantes\":" + segs + ",\"mensaje\":\"Número bloqueado temporalmente por superar los 3 intentos. Espera " + segs + " segundos.\"}");
                return;
            }

            // Generar código aleatorio de 6 dígitos numéricos
            int num = 100000 + RANDOM.nextInt(900000);
            String codigo = String.valueOf(num);
            long expira = System.currentTimeMillis() + (5 * 60 * 1000); // 5 minutos

            // No activar el código hasta que OpenWA confirme el envío.
            if (!enviarWhatsAppViaOpenWA(telefono, codigo)) {
                LOG.warning("[WhatsApp Auth] No se pudo enviar el código: OpenWA no está disponible o no tiene sesión activa.");
                response.setStatus(HttpServletResponse.SC_SERVICE_UNAVAILABLE);
                out.print("{\"ok\":false,\"mensaje\":\"No se pudo enviar el código por WhatsApp. Inténtalo nuevamente en unos minutos.\"}");
                return;
            }

            VerificationRecord record = (existing != null) ? existing : new VerificationRecord(telefono, codigo, expira);
            record.codigo = codigo;
            record.expiraEnMillis = expira;
            record.verificado = false;
            CODIGOS_ACTIVOS.put(telefono, record);

            // Guardar también en la sesión HTTP
            HttpSession session = request.getSession(true);
            session.setAttribute("WA_VERIF_TELEFONO", telefono);
            session.setAttribute("WA_VERIF_CODIGO", codigo);
            session.setAttribute("WA_VERIF_EXPIRA", expira);
            session.setAttribute("WA_VERIF_ESTADO", "PENDIENTE");

            LOG.info("[WhatsApp Auth] Código enviado por OpenWA para +51 " + telefono);

            out.print("{"
                    + "\"ok\":true,"
                    + "\"mensaje\":\"Código enviado por WhatsApp.\","
                    + "\"telefono\":\"" + telefono + "\","
                    + "\"expira_en_segundos\":300,"
                    + "\"enviado_openwa\":true"
                    + "}");

        } else if (uri.endsWith("/validar-codigo-whatsapp")) {
            // =================================================================
            // FLUJO 2: VALIDAR CÓDIGO (3 INTENTOS FALLIDOS -> BLOQUEO 4 MINUTOS)
            // =================================================================
            if (telefono == null || codigoIngresado == null || codigoIngresado.isBlank()) {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                out.print("{\"ok\":false,\"mensaje\":\"Debes ingresar el número y el código de verificación.\"}");
                return;
            }

            VerificationRecord record = CODIGOS_ACTIVOS.get(telefono);
            HttpSession session = request.getSession(false);

            if (record != null && record.estaBloqueado()) {
                long segs = record.segundosParaDesbloqueo();
                response.setStatus(429);
                out.print("{\"ok\":false,\"bloqueado\":true,\"segundos_restantes\":" + segs + ",\"mensaje\":\"Has superado los 3 intentos. Por seguridad, debes esperar " + segs + " segundos para volver a intentar.\"}");
                return;
            }

            String codigoGuardado = null;
            long expiraGuardada = 0;

            if (record != null) {
                codigoGuardado = record.codigo;
                expiraGuardada = record.expiraEnMillis;
            } else if (session != null && telefono.equals(session.getAttribute("WA_VERIF_TELEFONO"))) {
                codigoGuardado = (String) session.getAttribute("WA_VERIF_CODIGO");
                Long expObj = (Long) session.getAttribute("WA_VERIF_EXPIRA");
                if (expObj != null) expiraGuardada = expObj;
            }

            if (codigoGuardado == null) {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                out.print("{\"ok\":false,\"mensaje\":\"No se encontró ninguna solicitud de código activa para este número.\"}");
                return;
            }

            if (System.currentTimeMillis() > expiraGuardada) {
                response.setStatus(HttpServletResponse.SC_GONE);
                out.print("{\"ok\":false,\"mensaje\":\"El código ha expirado (duración 5 minutos). Solicita uno nuevo.\"}");
                return;
            }

            if (!codigoGuardado.equals(codigoIngresado.trim())) {
                if (record == null) {
                    record = new VerificationRecord(telefono, codigoGuardado, expiraGuardada);
                    CODIGOS_ACTIVOS.put(telefono, record);
                }
                record.intentosFallidos++;
                int intentosRestantes = 3 - record.intentosFallidos;

                if (record.intentosFallidos >= 3) {
                    record.bloqueadoHasta = System.currentTimeMillis() + (4 * 60 * 1000); // 4 minutos
                    LOG.warning("[WhatsApp Auth] Teléfono " + telefono + " bloqueado por 4 minutos (superó 3 intentos).");
                    response.setStatus(429);
                    out.print("{\"ok\":false,\"bloqueado\":true,\"segundos_restantes\":240,\"mensaje\":\"Has superado los 3 intentos permitidos. Por seguridad, debes esperar 4 minutos.\"}");
                } else {
                    response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                    out.print("{\"ok\":false,\"bloqueado\":false,\"intentos_restantes\":" + intentosRestantes + ",\"mensaje\":\"Código incorrecto. Te quedan " + intentosRestantes + " intento(s).\"}");
                }
                return;
            }

            // Código correcto
            if (record != null) {
                record.verificado = true;
                record.intentosFallidos = 0;
                record.bloqueadoHasta = 0;
            }
            if (session != null) session.setAttribute("WA_VERIF_ESTADO", "VERIFICADO");

            LOG.info("[WhatsApp Auth] Teléfono verificado con éxito: +51 " + telefono);
            out.print("{\"ok\":true,\"mensaje\":\"Teléfono verificado correctamente.\",\"telefono\":\"" + telefono + "\"}");
        }
    }

    // =========================================================================
    // GUARDAR AFILIACIÓN EN BASE DE DATOS (dbo.afiliacion_negocio)
    // =========================================================================
    private void guardarAfiliacion(HttpServletRequest request, HttpServletResponse response) throws IOException {
        response.setContentType("application/json;charset=UTF-8");
        String body = readBody(request);
        String nombre = getParamOrJson(request, body, "nombre");
        String apellido = getParamOrJson(request, body, "apellido");
        String email = getParamOrJson(request, body, "email");
        String telefono = getParamOrJson(request, body, "telefono");
        String nombreTienda = getParamOrJson(request, body, "nombre_tienda");
        String categoria = getParamOrJson(request, body, "categoria");
        String descripcion = getParamOrJson(request, body, "descripcion");
        String codigoTienda = getParamOrJson(request, body, "codigo_tienda");
        String ruc = getParamOrJson(request, body, "ruc");
        String razonSocial = getParamOrJson(request, body, "razon_social");
        String direccionFiscal = getParamOrJson(request, body, "direccion_fiscal");
        String direccion = getParamOrJson(request, body, "direccion");
        String latitud = getParamOrJson(request, body, "latitud");
        String longitud = getParamOrJson(request, body, "longitud");
        String facebookUrl = getParamOrJson(request, body, "facebook_url");
        String instagramUrl = getParamOrJson(request, body, "instagram_url");
        int fbFollowers = 0;
        int igFollowers = 0;
        try { fbFollowers = Integer.parseInt(getParamOrJson(request, body, "facebook_seguidores")); } catch (Exception ignored) {}
        try { igFollowers = Integer.parseInt(getParamOrJson(request, body, "instagram_seguidores")); } catch (Exception ignored) {}
        String password = getParamOrJson(request, body, "password");

        if (nombre.isBlank()) nombre = "Alex";
        if (apellido.isBlank()) apellido = "Inga";
        if (email.isBlank()) email = "gallegosingaa@gmail.com";
        if (telefono.isBlank()) telefono = "925540169";
        if (nombreTienda.isBlank()) nombreTienda = "Mi Tienda";
        if (categoria.isBlank()) categoria = "Restaurante";
        if (direccion.isBlank()) direccion = "Huancayo";
        if (ruc.isBlank()) ruc = "20608945123";
        if (razonSocial.isBlank()) razonSocial = nombreTienda + " S.A.C.";
        if (direccionFiscal.isBlank()) direccionFiscal = direccion;
        if (password.isBlank()) password = "12345678";

        String passwordHash = Password.encriptar(password);
        PrintWriter out = response.getWriter();

        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(
                     "INSERT INTO dbo.afiliacion_negocio ("
                     + "nombre, apellido, email, telefono, nombre_tienda, categoria, direccion, ruc, "
                     + "telefono_verificado, estado, password, descripcion, codigo_tienda, razon_social, "
                     + "direccion_fiscal, facebook_url, instagram_url, facebook_seguidores, instagram_seguidores, "
                     + "latitud, longitud) "
                     + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, 1, 'Activo', ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)",
                     Statement.RETURN_GENERATED_KEYS)) {

            ps.setString(1, nombre);
            ps.setString(2, apellido);
            ps.setString(3, email);
            ps.setString(4, telefono);
            ps.setString(5, nombreTienda);
            ps.setString(6, categoria);
            ps.setString(7, direccion);
            ps.setString(8, ruc);
            ps.setString(9, passwordHash);
            ps.setString(10, descripcion);
            ps.setString(11, codigoTienda);
            ps.setString(12, razonSocial);
            ps.setString(13, direccionFiscal);
            ps.setString(14, facebookUrl);
            ps.setString(15, instagramUrl);
            ps.setInt(16, fbFollowers);
            ps.setInt(17, igFollowers);
            ps.setString(18, latitud);
            ps.setString(19, longitud);

            ps.executeUpdate();
            int newId = 0;
            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) newId = rs.getInt(1);
            }

            LOG.info("[Afiliación] Negocio guardado en base de datos: " + nombreTienda + " (ID: " + newId + ")");
            out.print("{\"ok\":true,\"id_afiliacion\":" + newId + ",\"mensaje\":\"Tienda guardada exitosamente en la base de datos.\",\"nombre_tienda\":\"" + escapeJson(nombreTienda) + "\",\"ruc\":\"" + escapeJson(ruc) + "\",\"razon_social\":\"" + escapeJson(razonSocial) + "\",\"direccion\":\"" + escapeJson(direccion) + "\"}");

        } catch (Exception e) {
            LOG.log(Level.SEVERE, "Error guardando afiliacion en base de datos", e);
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            out.print("{\"ok\":false,\"mensaje\":\"Error en base de datos: " + escapeJson(e.getMessage()) + "\"}");
        }
    }

    // =========================================================================
    // ACTUALIZAR TIENDA (CLON LLAMAFOOD - CHECKLIST Y DATOS DE LA TIENDA)
    // =========================================================================
    private void actualizarTienda(HttpServletRequest request, HttpServletResponse response) throws IOException {
        response.setContentType("application/json;charset=UTF-8");
        PrintWriter out = response.getWriter();

        String body = readBody(request);
        String idStr = getParamOrJson(request, body, "id_afiliacion");
        if (idStr.isEmpty()) idStr = getParamOrJson(request, body, "id");
        String nombreTienda = getParamOrJson(request, body, "nombre_tienda");
        String categoria = getParamOrJson(request, body, "categoria");
        String descripcion = getParamOrJson(request, body, "descripcion");
        if (descripcion.isEmpty()) descripcion = getParamOrJson(request, body, "slogan");
        String codigoTienda = getParamOrJson(request, body, "codigo_tienda");
        String ruc = getParamOrJson(request, body, "ruc");
        String razonSocial = getParamOrJson(request, body, "razon_social");
        String direccion = getParamOrJson(request, body, "direccion");
        String direccionFiscal = getParamOrJson(request, body, "direccion_fiscal");
        String facebookUrl = getParamOrJson(request, body, "facebook_url");
        String instagramUrl = getParamOrJson(request, body, "instagram_url");
        String latitud = getParamOrJson(request, body, "latitud");
        String longitud = getParamOrJson(request, body, "longitud");
        String logoUrl = getParamOrJson(request, body, "logo_url");
        String portadaUrl = getParamOrJson(request, body, "portada_url");
        String fachadaUrl = getParamOrJson(request, body, "fachada_url");
        String dniAnversoUrl = getParamOrJson(request, body, "dni_anverso_url");
        String dniReversoUrl = getParamOrJson(request, body, "dni_reverso_url");
        String contratoUrl = getParamOrJson(request, body, "contrato_url");

        try (Connection con = Conexion.getConnection()) {
            // Determinar ID del negocio a actualizar
            int idAfiliacion = 0;
            if (!idStr.isEmpty()) {
                try { idAfiliacion = Integer.parseInt(idStr); } catch (Exception ignored) {}
            }
            if (idAfiliacion <= 0 && !nombreTienda.isEmpty()) {
                try (PreparedStatement psId = con.prepareStatement("SELECT TOP 1 id_afiliacion FROM dbo.afiliacion_negocio WHERE LOWER(nombre_tienda) = LOWER(?) ORDER BY id_afiliacion DESC")) {
                    psId.setString(1, nombreTienda);
                    try (ResultSet rsId = psId.executeQuery()) {
                        if (rsId.next()) idAfiliacion = rsId.getInt(1);
                    }
                }
            }
            if (idAfiliacion <= 0) {
                // Seleccionar el registro más reciente por defecto
                try (PreparedStatement psId = con.prepareStatement("SELECT TOP 1 id_afiliacion FROM dbo.afiliacion_negocio ORDER BY id_afiliacion DESC");
                     ResultSet rsId = psId.executeQuery()) {
                    if (rsId.next()) idAfiliacion = rsId.getInt(1);
                }
            }

            if (idAfiliacion <= 0) {
                response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                out.print("{\"ok\":false,\"mensaje\":\"No se encontró el negocio a actualizar.\"}");
                return;
            }

            // Construir UPDATE dinámico sólo con campos presentes
            StringBuilder sql = new StringBuilder("UPDATE dbo.afiliacion_negocio SET ");
            java.util.List<Object> params = new java.util.ArrayList<>();

            if (!nombreTienda.isEmpty()) { sql.append("nombre_tienda = ?, "); params.add(nombreTienda); }
            if (!categoria.isEmpty()) { sql.append("categoria = ?, "); params.add(categoria); }
            if (!descripcion.isEmpty()) { sql.append("descripcion = ?, "); params.add(descripcion); }
            if (!codigoTienda.isEmpty()) { sql.append("codigo_tienda = ?, "); params.add(codigoTienda); }
            if (!ruc.isEmpty()) { sql.append("ruc = ?, "); params.add(ruc); }
            if (!razonSocial.isEmpty()) { sql.append("razon_social = ?, "); params.add(razonSocial); }
            if (!direccion.isEmpty()) { sql.append("direccion = ?, "); params.add(direccion); }
            if (!direccionFiscal.isEmpty()) { sql.append("direccion_fiscal = ?, "); params.add(direccionFiscal); }
            if (!facebookUrl.isEmpty()) { sql.append("facebook_url = ?, "); params.add(facebookUrl); }
            if (!instagramUrl.isEmpty()) { sql.append("instagram_url = ?, "); params.add(instagramUrl); }
            if (!latitud.isEmpty()) { sql.append("latitud = ?, "); params.add(latitud); }
            if (!longitud.isEmpty()) { sql.append("longitud = ?, "); params.add(longitud); }
            if (!logoUrl.isEmpty()) { sql.append("logo_url = ?, "); params.add(logoUrl); }
            if (!portadaUrl.isEmpty()) { sql.append("portada_url = ?, "); params.add(portadaUrl); }
            if (!fachadaUrl.isEmpty()) { sql.append("fachada_url = ?, "); params.add(fachadaUrl); }
            if (!dniAnversoUrl.isEmpty()) { sql.append("dni_anverso_url = ?, "); params.add(dniAnversoUrl); }
            if (!dniReversoUrl.isEmpty()) { sql.append("dni_reverso_url = ?, "); params.add(dniReversoUrl); }
            if (!contratoUrl.isEmpty()) { sql.append("contrato_url = ?, "); params.add(contratoUrl); }

            if (params.isEmpty()) {
                out.print("{\"ok\":true,\"id_afiliacion\":" + idAfiliacion + ",\"mensaje\":\"No se enviaron campos para modificar.\"}");
                return;
            }

            // Eliminar última coma y espacio
            sql.setLength(sql.length() - 2);
            sql.append(" WHERE id_afiliacion = ?");
            params.add(idAfiliacion);

            try (PreparedStatement psUpd = con.prepareStatement(sql.toString())) {
                for (int i = 0; i < params.size(); i++) {
                    psUpd.setObject(i + 1, params.get(i));
                }
                int affected = psUpd.executeUpdate();
                LOG.info("[Afiliación] Tienda actualizada con éxito (ID: " + idAfiliacion + ", afectadas: " + affected + ")");
            }

            out.print("{\"ok\":true,\"id_afiliacion\":" + idAfiliacion + ",\"mensaje\":\"Datos de la tienda guardados correctamente en la base de datos.\"}");

        } catch (Exception e) {
            LOG.log(Level.SEVERE, "Error actualizando tienda en base de datos", e);
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            out.print("{\"ok\":false,\"mensaje\":\"Error al actualizar tienda: " + escapeJson(e.getMessage()) + "\"}");
        }
    }

    // =========================================================================
    // LISTAR AFILIACIONES PARA EL DASHBOARD
    // =========================================================================
    private void listarAfiliaciones(HttpServletResponse response) throws IOException {
        response.setContentType("application/json;charset=UTF-8");
        PrintWriter out = response.getWriter();

        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(
                     "SELECT id_afiliacion, nombre, apellido, email, telefono, nombre_tienda, categoria, "
                     + "ISNULL(descripcion, '') AS descripcion, ISNULL(codigo_tienda, '') AS codigo_tienda, "
                     + "direccion, ruc, ISNULL(razon_social, '') AS razon_social, "
                     + "ISNULL(direccion_fiscal, '') AS direccion_fiscal, "
                     + "ISNULL(facebook_url, '') AS facebook_url, ISNULL(instagram_url, '') AS instagram_url, "
                     + "ISNULL(facebook_seguidores, 0) AS facebook_seguidores, "
                     + "ISNULL(instagram_seguidores, 0) AS instagram_seguidores, "
                     + "ISNULL(latitud, '') AS latitud, ISNULL(longitud, '') AS longitud, "
                     + "ISNULL(logo_url, '') AS logo_url, ISNULL(portada_url, '') AS portada_url, "
                     + "ISNULL(fachada_url, '') AS fachada_url, ISNULL(dni_anverso_url, '') AS dni_anverso_url, "
                     + "ISNULL(dni_reverso_url, '') AS dni_reverso_url, ISNULL(contrato_url, '') AS contrato_url, "
                     + "estado, fecha_registro "
                     + "FROM dbo.afiliacion_negocio ORDER BY fecha_registro DESC");
             ResultSet rs = ps.executeQuery()) {

            StringBuilder sb = new StringBuilder("[");
            boolean first = true;
            while (rs.next()) {
                if (!first) sb.append(",");
                first = false;
                sb.append("{")
                  .append("\"id\":").append(rs.getInt("id_afiliacion")).append(",")
                  .append("\"nombre\":\"").append(escapeJson(rs.getString("nombre"))).append("\",")
                  .append("\"apellido\":\"").append(escapeJson(rs.getString("apellido"))).append("\",")
                  .append("\"email\":\"").append(escapeJson(rs.getString("email"))).append("\",")
                  .append("\"telefono\":\"").append(escapeJson(rs.getString("telefono"))).append("\",")
                  .append("\"nombre_tienda\":\"").append(escapeJson(rs.getString("nombre_tienda"))).append("\",")
                  .append("\"categoria\":\"").append(escapeJson(rs.getString("categoria"))).append("\",")
                  .append("\"descripcion\":\"").append(escapeJson(rs.getString("descripcion"))).append("\",")
                  .append("\"codigo_tienda\":\"").append(escapeJson(rs.getString("codigo_tienda"))).append("\",")
                  .append("\"direccion\":\"").append(escapeJson(rs.getString("direccion"))).append("\",")
                  .append("\"ruc\":\"").append(escapeJson(rs.getString("ruc"))).append("\",")
                  .append("\"razon_social\":\"").append(escapeJson(rs.getString("razon_social"))).append("\",")
                  .append("\"direccion_fiscal\":\"").append(escapeJson(rs.getString("direccion_fiscal"))).append("\",")
                  .append("\"facebook_url\":\"").append(escapeJson(rs.getString("facebook_url"))).append("\",")
                  .append("\"instagram_url\":\"").append(escapeJson(rs.getString("instagram_url"))).append("\",")
                  .append("\"facebook_seguidores\":").append(rs.getInt("facebook_seguidores")).append(",")
                  .append("\"instagram_seguidores\":").append(rs.getInt("instagram_seguidores")).append(",")
                  .append("\"latitud\":\"").append(escapeJson(rs.getString("latitud"))).append("\",")
                  .append("\"longitud\":\"").append(escapeJson(rs.getString("longitud"))).append("\",")
                  .append("\"logo_url\":\"").append(escapeJson(rs.getString("logo_url"))).append("\",")
                  .append("\"portada_url\":\"").append(escapeJson(rs.getString("portada_url"))).append("\",")
                  .append("\"fachada_url\":\"").append(escapeJson(rs.getString("fachada_url"))).append("\",")
                  .append("\"dni_anverso_url\":\"").append(escapeJson(rs.getString("dni_anverso_url"))).append("\",")
                  .append("\"dni_reverso_url\":\"").append(escapeJson(rs.getString("dni_reverso_url"))).append("\",")
                  .append("\"contrato_url\":\"").append(escapeJson(rs.getString("contrato_url"))).append("\",")
                  .append("\"estado\":\"").append(escapeJson(rs.getString("estado"))).append("\",")
                  .append("\"fecha_registro\":\"").append(rs.getTimestamp("fecha_registro")).append("\"")
                  .append("}");
            }
            sb.append("]");
            out.print(sb.toString());

        } catch (Exception e) {
            LOG.log(Level.SEVERE, "Error consultando afiliaciones", e);
            out.print("[]");
        }
    }

    private boolean enviarWhatsAppViaOpenWA(String telefono, String codigo) {
        String apiKey = System.getenv("OPENWA_API_KEY");
        if (apiKey == null || apiKey.isBlank()) {
            LOG.severe("[WhatsApp Auth] Falta configurar OPENWA_API_KEY.");
            return false;
        }

        String jsonPayload = "{\"to\":\"51" + telefono + "@c.us\",\"content\":\"Tu código de verificación de Fastorder es: " + codigo + ". Por tu seguridad, no lo compartas.\"}";
        java.net.HttpURLConnection conn = null;
        try {
            java.net.URI uri = java.net.URI.create("http://openwa:2785/api/messages/sendText");
            conn = (java.net.HttpURLConnection) uri.toURL().openConnection();
            conn.setRequestMethod("POST");
            conn.setRequestProperty("Content-Type", "application/json");
            conn.setRequestProperty("X-Api-Key", apiKey);
            conn.setConnectTimeout(5000);
            conn.setReadTimeout(20000);
            conn.setDoOutput(true);

            try (java.io.OutputStream os = conn.getOutputStream()) {
                os.write(jsonPayload.getBytes(java.nio.charset.StandardCharsets.UTF_8));
            }

            int respCode = conn.getResponseCode();
            if (respCode >= 200 && respCode < 300) {
                LOG.info("[WhatsApp Auth] Mensaje OTP enviado con éxito a través de OpenWA para +51 " + telefono);
                return true;
            }
            LOG.warning("[WhatsApp Auth] OpenWA respondió con HTTP " + respCode + ".");
        } catch (java.io.IOException e) {
            LOG.log(Level.WARNING, "[WhatsApp Auth] No se pudo contactar con OpenWA.", e);
        } finally {
            if (conn != null) {
                conn.disconnect();
            }
        }
        return false;
    }

    // =========================================================================
    // LOGIN PORTAL (ADMINISTRADOR DE NEGOCIO Y DELIVERY REGISTRADOS)
    // =========================================================================
    private void loginPortal(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String tipo = request.getParameter("tipo");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (email == null || email.isBlank() || password == null || password.isBlank()) {
            String body = readBody(request);
            if (body != null && !body.isBlank()) {
                if (tipo == null || tipo.isBlank()) tipo = extractJsonField(body, "tipo");
                if (email == null || email.isBlank()) email = extractJsonField(body, "email");
                if (password == null || password.isBlank()) password = extractJsonField(body, "password");
            }
        }

        PrintWriter out = response.getWriter();
        if (email == null || email.isBlank() || password == null || password.isBlank()) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            out.print("{\"ok\":false,\"mensaje\":\"Ingresa tu correo electrónico y contraseña.\"}");
            return;
        }

        email = email.trim();
        if ("driver".equalsIgnoreCase(tipo) || "delivery".equalsIgnoreCase(tipo)) {
            // Verificar únicamente usuarios registrados como Delivery (repartidor)
            String sqlDriver = "SELECT TOP 1 u.id_usuario, u.nombres, u.apellidos, u.dni, u.email, u.usuario, " +
                    "u.password, u.id_rol, r.nombre AS rol_nombre, u.estado, u.foto, ISNULL(u.es_repartidor, 0) AS es_repartidor " +
                    "FROM dbo.usuario u INNER JOIN dbo.rol r ON r.id_rol = u.id_rol " +
                    "WHERE LOWER(u.email) = LOWER(?) AND u.estado = 1";
            try (Connection con = Conexion.getConnection();
                 PreparedStatement ps = con.prepareStatement(sqlDriver)) {
                ps.setString(1, email);
                try (ResultSet rs = ps.executeQuery()) {
                    if (!rs.next()) {
                        response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
                        out.print("{\"ok\":false,\"mensaje\":\"No estás registrado como delivery. Solo repartidores registrados pueden ingresar.\"}");
                        return;
                    }
                    String hash = rs.getString("password");
                    boolean passOk = (hash != null && !hash.isBlank()) && (Password.verificar(password, hash) || password.equals(hash));
                    if (!passOk) {
                        response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
                        out.print("{\"ok\":false,\"mensaje\":\"Contraseña incorrecta.\"}");
                        return;
                    }
                    boolean esRepartidor = rs.getBoolean("es_repartidor");
                    String rolNombre = rs.getString("rol_nombre");
                    boolean tienePostulacion = new RepartidorPostulacionDAO().existePorEmail(email);
                    if (!esRepartidor && !"REPARTIDOR".equalsIgnoreCase(rolNombre) && !tienePostulacion) {
                        response.setStatus(HttpServletResponse.SC_FORBIDDEN);
                        out.print("{\"ok\":false,\"mensaje\":\"Tu cuenta no está registrada como delivery.\"}");
                        return;
                    }

                    Usuario u = new Usuario();
                    u.setIdUsuario(rs.getInt("id_usuario"));
                    u.setNombres(rs.getString("nombres"));
                    u.setApellidos(rs.getString("apellidos"));
                    u.setDni(rs.getString("dni"));
                    u.setEmail(rs.getString("email"));
                    u.setUsuario(rs.getString("usuario"));
                    u.setIdRol(rs.getInt("id_rol"));
                    u.setNombreRol(rolNombre);
                    u.setEstado(rs.getBoolean("estado"));
                    u.setFoto(rs.getString("foto"));
                    u.setEsRepartidor(true);

                    request.changeSessionId();
                    request.getSession().setAttribute("usuario", u);
                    jakarta.servlet.http.Cookie persistentCookie = new jakarta.servlet.http.Cookie("fastorder_auth_uid", String.valueOf(u.getIdUsuario()));
                    persistentCookie.setMaxAge(60 * 60 * 24 * 30);
                    persistentCookie.setPath(request.getContextPath().isEmpty() ? "/" : request.getContextPath());
                    persistentCookie.setHttpOnly(true);
                    response.addCookie(persistentCookie);

                    out.print("{\"ok\":true,\"tipo\":\"driver\",\"redirect\":\"" + escapeJson(request.getContextPath() + "/repartidor") + "\"}");
                    return;
                }
            } catch (Exception e) {
                LOG.log(Level.SEVERE, "Error en login de delivery", e);
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                out.print("{\"ok\":false,\"mensaje\":\"Error al validar delivery en base de datos.\"}");
                return;
            }
        } else {
            // Verificar Administrador de Negocio registrado en dbo.afiliacion_negocio
            String sqlAdmin = "SELECT TOP 1 id_afiliacion, nombre, apellido, email, password FROM dbo.afiliacion_negocio WHERE LOWER(email) = LOWER(?) ORDER BY id_afiliacion DESC";
            try (Connection con = Conexion.getConnection();
                 PreparedStatement ps = con.prepareStatement(sqlAdmin)) {
                ps.setString(1, email);
                try (ResultSet rs = ps.executeQuery()) {
                    if (!rs.next()) {
                        response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
                        out.print("{\"ok\":false,\"mensaje\":\"Este correo no está registrado como administrador de negocio. Puedes afiliar tu negocio primero.\"}");
                        return;
                    }
                    String hash = rs.getString("password");
                    boolean passOk;
                    if (hash == null || hash.isBlank()) {
                        // Si el negocio se registró antes de tener contraseña o está vacía,
                        // la contraseña ingresada en este primer acceso se establece automáticamente como su clave oficial
                        if (password != null && !password.isBlank()) {
                            passOk = true;
                            String newHash = Password.encriptar(password);
                            try (PreparedStatement psUpd = con.prepareStatement("UPDATE dbo.afiliacion_negocio SET password = ? WHERE LOWER(email) = LOWER(?) AND (password IS NULL OR password = '')")) {
                                psUpd.setString(1, newHash);
                                psUpd.setString(2, email);
                                psUpd.executeUpdate();
                            }
                        } else {
                            passOk = false;
                        }
                    } else {
                        passOk = Password.verificar(password, hash) || password.equals(hash);
                    }
                    if (!passOk) {
                        response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
                        out.print("{\"ok\":false,\"mensaje\":\"Contraseña incorrecta.\"}");
                        return;
                    }
                    String nom = rs.getString("nombre");
                    String ape = rs.getString("apellido");
                    String em = rs.getString("email");
                    out.print("{\"ok\":true,\"tipo\":\"admin\",\"email\":\"" + escapeJson(em) + "\",\"nombre\":\"" + escapeJson(nom) + "\",\"apellido\":\"" + escapeJson(ape) + "\"}");
                    return;
                }
            } catch (Exception e) {
                LOG.log(Level.SEVERE, "Error en login de administrador", e);
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                out.print("{\"ok\":false,\"mensaje\":\"Error al validar administrador en base de datos.\"}");
                return;
            }
        }
    }

    private String getParamOrJson(HttpServletRequest request, String body, String field) {
        String val = request.getParameter(field);
        if (val != null && !val.isBlank()) return val.trim();
        if (body != null && !body.isBlank()) {
            String jsonVal = extractJsonField(body, field);
            if (jsonVal != null && !jsonVal.isBlank()) return jsonVal.trim();
        }
        return "";
    }

    private String readBody(HttpServletRequest request) {
        try (BufferedReader reader = request.getReader()) {
            StringBuilder sb = new StringBuilder();
            String line;
            while ((line = reader.readLine()) != null) {
                sb.append(line);
            }
            return sb.toString();
        } catch (Exception e) {
            return null;
        }
    }

    private String extractJsonField(String json, String field) {
        if (json == null) return null;
        // String value in quotes (handles spaces, symbols)
        java.util.regex.Pattern pString = java.util.regex.Pattern.compile("\"" + field + "\"\\s*:\\s*\"([^\"]*)\"");
        java.util.regex.Matcher mString = pString.matcher(json);
        if (mString.find()) {
            return mString.group(1);
        }
        // Non-quoted value (number, boolean)
        java.util.regex.Pattern pRaw = java.util.regex.Pattern.compile("\"" + field + "\"\\s*:\\s*([^,}\\]\\s]+)");
        java.util.regex.Matcher mRaw = pRaw.matcher(json);
        if (mRaw.find()) {
            return mRaw.group(1).trim();
        }
        return null;
    }

    private String escapeJson(String s) {
        if (s == null) return "";
        return s.replace("\\", "\\\\").replace("\"", "\\\"").replace("\n", "\\n").replace("\r", "\\r");
    }
}
