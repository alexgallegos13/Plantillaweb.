package com.example.plantillaweb.security;

import java.io.InputStream;
import java.io.IOException;
import java.util.Arrays;

/**
 * Validador estricto de subidas de archivos mediante Magic Bytes binarios reales
 * para impedir la subida de shells ejecutables (ej. .jsp, .war, .sh, .exe) disfrazados de imágenes.
 */
public class FileSecurityValidator {

    // Firmas de bytes para imágenes comunes
    private static final byte[] JPEG_MAGIC = new byte[]{(byte) 0xFF, (byte) 0xD8, (byte) 0xFF};
    private static final byte[] PNG_MAGIC = new byte[]{(byte) 0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A};
    private static final byte[] WEBP_RIFF = new byte[]{0x52, 0x49, 0x46, 0x46}; // 'RIFF'
    private static final byte[] WEBP_WEBP = new byte[]{0x57, 0x45, 0x42, 0x50}; // 'WEBP' at offset 8

    private FileSecurityValidator() {}

    public static boolean esImagenValida(InputStream is) {
        if (is == null) return false;
        try {
            byte[] header = new byte[16];
            int read = is.read(header);
            if (read < 3) return false;

            // JPEG (primeros 3 bytes: FF D8 FF)
            if (header[0] == JPEG_MAGIC[0] && header[1] == JPEG_MAGIC[1] && header[2] == JPEG_MAGIC[2]) {
                return true;
            }
            // PNG (primeros 8 bytes)
            if (read >= 8 && startsWith(header, PNG_MAGIC)) {
                return true;
            }
            // WEBP (RIFF....WEBP, requiere al menos 12 bytes)
            if (read >= 12 && startsWith(header, WEBP_RIFF)) {
                byte[] sub = Arrays.copyOfRange(header, 8, 12);
                if (Arrays.equals(sub, WEBP_WEBP)) {
                    return true;
                }
            }
            return false;
        } catch (IOException e) {
            return false;
        }
    }

    public static boolean esBytesImagenValidos(byte[] bytes) {
        if (bytes == null || bytes.length < 12) return false;
        if (bytes[0] == JPEG_MAGIC[0] && bytes[1] == JPEG_MAGIC[1] && bytes[2] == JPEG_MAGIC[2]) {
            return true;
        }
        if (startsWith(bytes, PNG_MAGIC)) {
            return true;
        }
        if (startsWith(bytes, WEBP_RIFF)) {
            byte[] sub = Arrays.copyOfRange(bytes, 8, 12);
            return Arrays.equals(sub, WEBP_WEBP);
        }
        return false;
    }

    private static boolean startsWith(byte[] array, byte[] prefix) {
        if (array.length < prefix.length) return false;
        for (int i = 0; i < prefix.length; i++) {
            if (array[i] != prefix[i]) return false;
        }
        return true;
    }

    /**
     * Sanitiza nombres de archivos para prevenir ataques de Path Traversal (../).
     */
    public static String sanitizarNombreArchivo(String nombreOriginal) {
        if (nombreOriginal == null || nombreOriginal.isBlank()) {
            return "archivo_" + System.currentTimeMillis();
        }
        // Normalizar separadores y eliminar rutas relativas
        String limpio = nombreOriginal.replace("\\", "/");
        int lastSlash = limpio.lastIndexOf("/");
        if (lastSlash >= 0) {
            limpio = limpio.substring(lastSlash + 1);
        }
        limpio = limpio.replace("..", "").trim();
        if (limpio.isEmpty()) {
            return "archivo_" + System.currentTimeMillis();
        }
        return limpio;
    }
}
