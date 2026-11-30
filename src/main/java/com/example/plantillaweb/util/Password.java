package com.example.plantillaweb.util;

import org.mindrot.jbcrypt.BCrypt;

/**
 * Encripta y verifica contraseñas con BCrypt. Nunca se guarda ni se compara
 * una contraseña en texto plano: siempre se trabaja con su hash.
 */
public class Password {

    private Password() {
        // Clase de utilidad: no se instancia
    }

    /** Genera el hash que se guarda en la base de datos. */
    public static String encriptar(String clave) {
        return BCrypt.hashpw(clave, BCrypt.gensalt());
    }

    /** Compara una clave en texto plano contra el hash guardado. */
    public static boolean verificar(String clave, String hash) {
        if (clave == null || hash == null || hash.isBlank()) {
            return false;
        }
        try {
            return BCrypt.checkpw(clave, hash);
        } catch (IllegalArgumentException e) {
            return false;
        }
    }

    /** Utilidad de consola: imprime el hash de "admin123" o del argumento para pegarlo en el script SQL. */
    public static void main(String[] args) {
        String texto = (args != null && args.length > 0) ? args[0] : "cajero";
        System.out.println("HASH_OUTPUT:" + encriptar(texto));
    }
}
