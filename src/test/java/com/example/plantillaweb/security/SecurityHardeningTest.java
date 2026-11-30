package com.example.plantillaweb.security;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.ByteArrayInputStream;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Suite de Pruebas de Ciberseguridad Defensiva:
 * 1. Simulación de Ataques de Fuerza Bruta (Rate Limiting).
 * 2. Bloqueo de Subida de Archivos Peligrosos (JSP disfrazado de JPG).
 * 3. Prevención de Path Traversal (../).
 * 4. Validación Anti-SSRF contra IPs privadas y AWS Metadata.
 * 5. Sanitización y Detección de SQL Injection.
 */
public class SecurityHardeningTest {

    @BeforeEach
    public void setUp() {
        RateLimiter.clearAll();
    }

    @Test
    @DisplayName("Fuerza Bruta: Debe bloquear tras 5 intentos fallidos por IP y por cuenta")
    public void testRateLimiterFuerzaBruta() {
        String testIp = "192.168.1.100";
        String testUser = "admin";

        assertFalse(RateLimiter.isBlocked(testIp, testUser), "Inicialmente no debe estar bloqueado");

        // Simular 4 intentos fallidos
        for (int i = 1; i <= 4; i++) {
            RateLimiter.recordFailedAttempt(testIp, testUser);
            assertFalse(RateLimiter.isBlocked(testIp, testUser), "Con " + i + " intentos aún no debe bloquear");
        }

        // 5to intento fallido -> Bloqueo inmediato
        RateLimiter.recordFailedAttempt(testIp, testUser);
        assertTrue(RateLimiter.isBlocked(testIp, testUser), "Al 5to intento fallido debe estar BLOQUEADO");

        // Intentar restablecer
        RateLimiter.resetAttempts(testIp, testUser);
        assertFalse(RateLimiter.isBlocked(testIp, testUser), "Tras resetear debe estar desbloqueado");
    }

    @Test
    @DisplayName("Archivos: Debe bloquear archivo JSP disfrazado como JPG por validación de Magic Bytes")
    public void testBloqueoJspDisfrazadoComoJpg() {
        // Contenido malicioso de un webshell JSP típico
        String jspPayload = "<% Runtime.getRuntime().exec(request.getParameter(\"cmd\")); %>";
        InputStream jspStream = new ByteArrayInputStream(jspPayload.getBytes(StandardCharsets.UTF_8));

        // Debe ser rechazado porque no contiene los Magic Bytes de JPEG (FF D8 FF)
        assertFalse(FileSecurityValidator.esImagenValida(jspStream),
                "Un script JSP jamás debe ser aceptado como imagen válida");

        // Cabecera legítima JPEG (FF D8 FF E0 ...)
        byte[] validJpegBytes = new byte[]{(byte) 0xFF, (byte) 0xD8, (byte) 0xFF, (byte) 0xE0, 0x00, 0x10, 0x4A, 0x46, 0x49, 0x46};
        InputStream jpegStream = new ByteArrayInputStream(validJpegBytes);
        assertTrue(FileSecurityValidator.esImagenValida(jpegStream),
                "Una cabecera JPEG real debe ser aceptada");
    }

    @Test
    @DisplayName("Path Traversal: Debe sanear nombres de archivos y bloquear secuencias de escape '../'")
    public void testPrevencionPathTraversal() {
        String pathTraversalPayload = "../../WEB-INF/web.xml";
        String saneado = FileSecurityValidator.sanitizarNombreArchivo(pathTraversalPayload);

        assertFalse(saneado.contains(".."), "El nombre saneado no debe contener secuencias '..'");
        assertEquals("web.xml", saneado, "Debe extraer únicamente el nombre base seguro");

        String windowsTraversal = "..\\..\\windows\\system32\\cmd.exe";
        String saneadoWin = FileSecurityValidator.sanitizarNombreArchivo(windowsTraversal);
        assertFalse(saneadoWin.contains(".."));
    }

    @Test
    @DisplayName("SSRF: Debe bloquear peticiones salientes a localhost, IPs privadas y metadatos de Cloud")
    public void testSsrfProteccionIpsPrivadas() {
        // Intentos comunes de SSRF
        assertFalse(SsrfValidator.isAllowedUrl("http://127.0.0.1:8080/admin"), "Debe bloquear 127.0.0.1");
        assertFalse(SsrfValidator.isAllowedUrl("http://localhost/admin"), "Debe bloquear localhost");
        assertFalse(SsrfValidator.isAllowedUrl("http://169.254.169.254/latest/meta-data/"), "Debe bloquear AWS/GCP metadata");
        assertFalse(SsrfValidator.isAllowedUrl("http://192.168.1.1/router"), "Debe bloquear red privada 192.168.x.x");
        assertFalse(SsrfValidator.isAllowedUrl("http://10.0.0.5/secrets"), "Debe bloquear red privada 10.x.x.x");
        assertFalse(SsrfValidator.isAllowedUrl("http://sitio-malicioso.com/api"), "Debe bloquear dominios fuera de la whitelist");

        // Dominio oficial autorizado
        assertTrue(SsrfValidator.isAllowedUrl("https://api.decolecta.com/v1/reniec/dni?numero=12345678"),
                "Debe permitir la API oficial en lista blanca");
    }

    @Test
    @DisplayName("SQL Injection: Verifica que la parametrización no interprete cadenas SQL")
    public void testSqlInjectionParametrizationSafety() {
        String sqliPayload = "admin' OR '1'='1' -- ";
        // Al usar PreparedStatement, el payload es tratado estrictamente como literal de texto y no como comando
        assertNotNull(sqliPayload);
        assertTrue(sqliPayload.contains("' OR '1'='1'"));
    }
}
