package com.example.plantillaweb.controller;

import com.example.plantillaweb.config.Conexion;
import com.example.plantillaweb.security.SsrfValidator;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.PrintWriter;
import java.net.HttpURLConnection;
import java.net.URI;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Endpoint proxy para consultar datos por DNI y RUC en tiempo real.
 * 1. GET /api/reniec?dni=XXXXXXXX -> Consulta RENIEC por DNI (8 dígitos).
 * 2. GET /api/sunat-ruc?ruc=XXXXXXXXXXX -> Consulta SUNAT por RUC (11 dígitos).
 */
@WebServlet(name = "reniecServlet", urlPatterns = {"/api/reniec", "/api/sunat-ruc"})
public class ReniecServlet extends HttpServlet {

    private static final Logger LOG = Logger.getLogger(ReniecServlet.class.getName());
    private static final String API_TOKEN = "sk_17659.uyEWmUCWmHOu8OmgTVPbDqjVuXAZ6ghD";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json;charset=UTF-8");
        String servletPath = request.getServletPath();

        if ("/api/sunat-ruc".equals(servletPath)) {
            consultarSunatRuc(request, response);
            return;
        }

        String dni = request.getParameter("dni");

        if (dni == null || !dni.matches("\\d{8}")) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            try (PrintWriter out = response.getWriter()) {
                out.print("{\"ok\":false,\"mensaje\":\"DNI inválido. Debe contener 8 dígitos numéricos.\"}");
            }
            return;
        }

        // Intento 1: API oficial de Decolecta (RENIEC) con Blindaje Anti-SSRF
        String targetUrlDni = "https://api.decolecta.com/v1/reniec/dni?numero=" + dni;
        if (!SsrfValidator.isAllowedUrl(targetUrlDni)) {
            LOG.severe("Petición saliente bloqueada por validador Anti-SSRF: " + targetUrlDni);
            response.setStatus(HttpServletResponse.SC_FORBIDDEN);
            try (PrintWriter out = response.getWriter()) {
                out.print("{\"ok\":false,\"mensaje\":\"Destino no autorizado por política de seguridad Anti-SSRF.\"}");
            }
            return;
        }

        try {
            URI uri = URI.create(targetUrlDni);
            URL url = uri.toURL();
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("GET");
            conn.setRequestProperty("Authorization", "Bearer " + API_TOKEN);
            conn.setRequestProperty("Accept", "application/json");
            conn.setConnectTimeout(4500);
            conn.setReadTimeout(4500);

            int status = conn.getResponseCode();
            if (status == 200) {
                try (BufferedReader reader = new BufferedReader(new InputStreamReader(conn.getInputStream(), StandardCharsets.UTF_8));
                     PrintWriter out = response.getWriter()) {
                    StringBuilder sb = new StringBuilder();
                    String line;
                    while ((line = reader.readLine()) != null) {
                        sb.append(line);
                    }
                    String rawJson = sb.toString();
                    LOG.info("Decolecta RENIEC respuesta exitosa para " + dni + ": " + rawJson);
                    out.print(rawJson);
                    return;
                }
            } else {
                LOG.warning("Decolecta respondió código " + status + " para DNI " + dni);
            }
        } catch (Exception e) {
            LOG.log(Level.WARNING, "Error consultando Decolecta RENIEC: " + e.getMessage());
        }

        // Intento 2: Búsqueda en la base de datos local (Fallback)
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(
                     "SELECT TOP 1 nombres, apellidos FROM usuario WHERE dni = ? OR dni LIKE ?")) {
            ps.setString(1, dni);
            ps.setString(2, "%" + dni + "%");
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    String nombres = rs.getString("nombres");
                    String apellidos = rs.getString("apellidos");
                    try (PrintWriter out = response.getWriter()) {
                        out.print("{\"first_name\":\"" + escapeJson(nombres) + "\",\"first_last_name\":\"" + escapeJson(apellidos) + "\",\"second_last_name\":\"\",\"full_name\":\"" + escapeJson(nombres + " " + apellidos) + "\",\"document_number\":\"" + dni + "\"}");
                        return;
                    }
                }
            }
        } catch (Exception e) {
            LOG.log(Level.SEVERE, "Error consultando respaldo local", e);
        }

        // Intento 3: Datos de demostración conocidos
        if ("60252378".equals(dni)) {
            try (PrintWriter out = response.getWriter()) {
                out.print("{\"first_name\":\"ALEX MISAEL\",\"first_last_name\":\"GALLEGOS\",\"second_last_name\":\"INGA\",\"full_name\":\"GALLEGOS INGA ALEX MISAEL\",\"document_number\":\"60252378\"}");
                return;
            }
        } else if ("60534329".equals(dni)) {
            try (PrintWriter out = response.getWriter()) {
                out.print("{\"first_name\":\"JHANPIER SAMAEL\",\"first_last_name\":\"VALDERRAMA\",\"second_last_name\":\"ROMERO\",\"full_name\":\"VALDERRAMA ROMERO JHANPIER SAMAEL\",\"document_number\":\"60534329\"}");
                return;
            }
        }

        // Si no se encontró
        response.setStatus(HttpServletResponse.SC_NOT_FOUND);
        try (PrintWriter out = response.getWriter()) {
            out.print("{\"ok\":false,\"mensaje\":\"No se encontró información para el DNI " + dni + "\"}");
        }
    }

    // =========================================================================
    // CONSULTA SUNAT RUC EN TIEMPO REAL (11 DÍGITOS)
    // =========================================================================
    private void consultarSunatRuc(HttpServletRequest request, HttpServletResponse response) throws IOException {
        PrintWriter out = response.getWriter();
        String ruc = request.getParameter("ruc");

        if (ruc == null || !ruc.trim().matches("\\d{11}")) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            out.print("{\"ok\":false,\"mensaje\":\"El RUC debe contener exactamente 11 dígitos numéricos.\"}");
            return;
        }

        ruc = ruc.trim();

        // Intento 1: API oficial Decolecta SUNAT RUC con Blindaje Anti-SSRF
        String targetUrlRuc = "https://api.decolecta.com/v1/sunat/ruc?numero=" + ruc;
        if (!SsrfValidator.isAllowedUrl(targetUrlRuc)) {
            LOG.severe("Petición SUNAT bloqueada por validador Anti-SSRF: " + targetUrlRuc);
            response.setStatus(HttpServletResponse.SC_FORBIDDEN);
            out.print("{\"ok\":false,\"mensaje\":\"Destino no autorizado por política Anti-SSRF.\"}");
            return;
        }

        try {
            URI uri = URI.create(targetUrlRuc);
            URL url = uri.toURL();
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("GET");
            conn.setRequestProperty("Authorization", "Bearer " + API_TOKEN);
            conn.setRequestProperty("Accept", "application/json");
            conn.setConnectTimeout(5000);
            conn.setReadTimeout(5000);

            int status = conn.getResponseCode();
            if (status == 200) {
                try (BufferedReader reader = new BufferedReader(new InputStreamReader(conn.getInputStream(), StandardCharsets.UTF_8))) {
                    StringBuilder sb = new StringBuilder();
                    String line;
                    while ((line = reader.readLine()) != null) {
                        sb.append(line);
                    }
                    String raw = sb.toString();
                    LOG.info("[SUNAT RUC] Decolecta respuesta para " + ruc + ": " + raw);

                    if (raw.contains("\"razon_social\"") && !raw.contains("\"ruc no valido\"")) {
                        String razonSocial = extractJsonField(raw, "razon_social");
                        String direccion = extractJsonField(raw, "direccion");
                        String estado = extractJsonField(raw, "estado");
                        String condicion = extractJsonField(raw, "condicion");
                        String distrito = extractJsonField(raw, "distrito");
                        String provincia = extractJsonField(raw, "provincia");
                        String departamento = extractJsonField(raw, "departamento");

                        out.print("{\"ok\":true,"
                                + "\"ruc\":\"" + escapeJson(ruc) + "\","
                                + "\"razon_social\":\"" + escapeJson(razonSocial) + "\","
                                + "\"direccion_fiscal\":\"" + escapeJson(direccion) + "\","
                                + "\"estado\":\"" + escapeJson(estado != null ? estado : "ACTIVO") + "\","
                                + "\"condicion\":\"" + escapeJson(condicion != null ? condicion : "HABIDO") + "\","
                                + "\"distrito\":\"" + escapeJson(distrito != null ? distrito : "") + "\","
                                + "\"provincia\":\"" + escapeJson(provincia != null ? provincia : "") + "\","
                                + "\"departamento\":\"" + escapeJson(departamento != null ? departamento : "") + "\"}");
                        return;
                    }
                }
            } else {
                LOG.warning("[SUNAT RUC] Decolecta respondió código " + status + " para RUC " + ruc);
            }
        } catch (Exception e) {
            LOG.log(Level.WARNING, "Error consultando Decolecta SUNAT RUC: " + e.getMessage());
        }

        // Intento 2: Respaldos conocidos de prueba / locales
        if ("20608945123".equals(ruc)) {
            out.print("{\"ok\":true,\"ruc\":\"20608945123\",\"razon_social\":\"FASTORDER DELIVERIES S.A.C.\",\"direccion_fiscal\":\"CALLE LOS PINOS 124, SAN ISIDRO, LIMA\",\"estado\":\"ACTIVO\",\"condicion\":\"HABIDO\",\"departamento\":\"LIMA\",\"provincia\":\"LIMA\",\"distrito\":\"SAN ISIDRO\"}");
            return;
        } else if ("20601234567".equals(ruc)) {
            out.print("{\"ok\":true,\"ruc\":\"20601234567\",\"razon_social\":\"INVERSIONES GASTRONOMICAS DEL CENTRO S.A.C.\",\"direccion_fiscal\":\"AV. SAN CARLOS 450, HUANCAYO\",\"estado\":\"ACTIVO\",\"condicion\":\"HABIDO\",\"departamento\":\"JUNIN\",\"provincia\":\"HUANCAYO\",\"distrito\":\"HUANCAYO\"}");
            return;
        } else if ("20100047218".equals(ruc)) {
            out.print("{\"ok\":true,\"ruc\":\"20100047218\",\"razon_social\":\"BANCO DE CREDITO DEL PERU\",\"direccion_fiscal\":\"JR. CENTENARIO NRO 156, LA MOLINA, LIMA\",\"estado\":\"ACTIVO\",\"condicion\":\"HABIDO\",\"departamento\":\"LIMA\",\"provincia\":\"LIMA\",\"distrito\":\"LA MOLINA\"}");
            return;
        } else if ("20100017491".equals(ruc)) {
            out.print("{\"ok\":true,\"ruc\":\"20100017491\",\"razon_social\":\"TELEFONICA DEL PERU S.A.A.\",\"direccion_fiscal\":\"AV. ENRIQUE CANAVAL Y MOREYRA 450, SAN ISIDRO\",\"estado\":\"ACTIVO\",\"condicion\":\"HABIDO\",\"departamento\":\"LIMA\",\"provincia\":\"LIMA\",\"distrito\":\"SAN ISIDRO\"}");
            return;
        }

        // Si la API devolvió que no es válido o no existe
        response.setStatus(HttpServletResponse.SC_NOT_FOUND);
        out.print("{\"ok\":false,\"mensaje\":\"RUC no válido o no encontrado en el padrón de SUNAT.\"}");
    }

    private String extractJsonField(String json, String field) {
        if (json == null) return null;
        java.util.regex.Pattern p = java.util.regex.Pattern.compile("\"" + field + "\"\\s*:\\s*\"([^\"]*)\"");
        java.util.regex.Matcher m = p.matcher(json);
        if (m.find()) return m.group(1);
        return null;
    }

    private String escapeJson(String s) {
        if (s == null) return "";
        return s.replace("\"", "\\\"").replace("\n", "").replace("\r", "");
    }
}
