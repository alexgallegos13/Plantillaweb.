package com.example.plantillaweb.model;

import java.time.LocalDateTime;

/**
 * Representa una fila de la tabla usuario. Solo datos, sin lógica.
 * El campo nombreRol no existe en la tabla usuario: viene del JOIN con rol
 * y se usa para mostrarlo en las vistas sin tener que consultar rol aparte.
 */
public class Usuario implements java.io.Serializable {

    private static final long serialVersionUID = 1L;

    private int idUsuario;
    private String nombres;
    private String apellidos;
    private String dni;
    private String email;
    private String usuario;
    private String password;
    private int idRol;
    private String nombreRol;
    private boolean estado;
    private String foto;
    private LocalDateTime fechaRegistro;
    private boolean esRepartidor;

    public Usuario() {
    }

    public int getIdUsuario() {
        return idUsuario;
    }

    public void setIdUsuario(int idUsuario) {
        this.idUsuario = idUsuario;
    }

    public String getNombres() {
        return nombres;
    }

    public void setNombres(String nombres) {
        this.nombres = nombres;
    }

    public String getApellidos() {
        return apellidos;
    }

    public void setApellidos(String apellidos) {
        this.apellidos = apellidos;
    }

    public String getDni() {
        return dni;
    }

    public void setDni(String dni) {
        this.dni = dni;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getUsuario() {
        return usuario;
    }

    public void setUsuario(String usuario) {
        this.usuario = usuario;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public int getIdRol() {
        return idRol;
    }

    public void setIdRol(int idRol) {
        this.idRol = idRol;
    }

    public String getNombreRol() {
        return nombreRol;
    }

    public void setNombreRol(String nombreRol) {
        this.nombreRol = nombreRol;
    }

    public boolean isEstado() {
        return estado;
    }

    public void setEstado(boolean estado) {
        this.estado = estado;
    }

    public String getFoto() {
        return foto;
    }

    public void setFoto(String foto) {
        this.foto = foto;
    }

    public LocalDateTime getFechaRegistro() {
        return fechaRegistro;
    }

    public void setFechaRegistro(LocalDateTime fechaRegistro) {
        this.fechaRegistro = fechaRegistro;
    }

    /** Nombres + apellidos juntos, para mostrar en pantalla. */
    public String getNombreCompleto() {
        return nombres + " " + apellidos;
    }

    /** Fecha de registro formateada en español (ej. "7 Nov, 2026"). */
    public String getFechaRegistroFormateada() {
        if (fechaRegistro == null) {
            return "Hoy";
        }
        String[] meses = {"Ene", "Feb", "Mar", "Abr", "May", "Jun", "Jul", "Ago", "Set", "Oct", "Nov", "Dic"};
        int mesIdx = fechaRegistro.getMonthValue() - 1;
        String mes = (mesIdx >= 0 && mesIdx < 12) ? meses[mesIdx] : "";
        return fechaRegistro.getDayOfMonth() + " " + mes + ", " + fechaRegistro.getYear();
    }

    public boolean isEsRepartidor() {
        return esRepartidor;
    }

    public void setEsRepartidor(boolean esRepartidor) {
        this.esRepartidor = esRepartidor;
    }

    /** true si el usuario tiene el rol "Administrador". Lo usan las vistas y los filtros. */
    public boolean isAdministrador() {
        return "Administrador".equalsIgnoreCase(nombreRol) || "Admin".equalsIgnoreCase(nombreRol) || idRol == 1;
    }

    public boolean isCliente() {
        return "Cliente".equalsIgnoreCase(nombreRol) || "Usuario".equalsIgnoreCase(nombreRol) || idRol == 3 || idRol == 2 || esRepartidor;
    }

    public boolean isCocina() {
        return "Cocina".equalsIgnoreCase(nombreRol) || "Chef".equalsIgnoreCase(nombres) || idRol == 4;
    }

    public boolean isRepartidor() {
        return "Repartidor".equalsIgnoreCase(nombreRol) || esRepartidor || idRol == 5;
    }

    public boolean isCajero() {
        return "Cajero".equalsIgnoreCase(nombreRol) || idRol == 1003;
    }

    public boolean isMozo() {
        return "Mozo".equalsIgnoreCase(nombreRol) || idRol == 2003 || idRol == 6;
    }

    public String getRutaInicio() {
        if (isAdministrador()) {
            return "/dashboard";
        }
        if (isCajero() || isMozo() || isCocina()) {
            return "/pedidos";
        }
        if (isRepartidor()) {
            return "/repartidor";
        }
        if (isCliente()) {
            return "/cliente";
        }
        return null;
    }
}
