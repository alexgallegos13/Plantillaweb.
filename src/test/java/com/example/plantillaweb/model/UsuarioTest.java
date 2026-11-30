package com.example.plantillaweb.model;

import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNull;

class UsuarioTest {

    @Test
    void asignaLaPantallaInicialSegunElRol() {
        assertEquals("/dashboard", usuario("Administrador").getRutaInicio());
        assertEquals("/cliente", usuario("Cliente").getRutaInicio());
        assertEquals("/cliente", usuario("Usuario").getRutaInicio());
        assertEquals("/pedidos", usuario("Cocina").getRutaInicio());
        assertEquals("/repartidor", usuario("Repartidor").getRutaInicio());
    }

    @Test
    void noAsignaPantallaAUnRolDesconocido() {
        assertNull(usuario("Invitado").getRutaInicio());
    }

    private Usuario usuario(String rol) {
        Usuario usuario = new Usuario();
        usuario.setNombreRol(rol);
        return usuario;
    }
}
