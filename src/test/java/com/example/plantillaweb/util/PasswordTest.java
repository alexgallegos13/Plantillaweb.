package com.example.plantillaweb.util;

import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

class PasswordTest {

    @Test
    void elHashNoEsIgualALaClaveOriginal() {
        String hash = Password.encriptar("admin123");
        assertNotEquals("admin123", hash);
    }

    @Test
    void verificaCorrectamenteLaClaveCorrecta() {
        String hash = Password.encriptar("admin123");
        assertTrue(Password.verificar("admin123", hash));
    }

    @Test
    void rechazaUnaClaveIncorrecta() {
        String hash = Password.encriptar("admin123");
        assertFalse(Password.verificar("otraClave", hash));
    }
}
