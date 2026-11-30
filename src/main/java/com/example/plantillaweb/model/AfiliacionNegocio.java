package com.example.plantillaweb.model;

import java.io.Serializable;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

public class AfiliacionNegocio implements Serializable {

    private static final long serialVersionUID = 1L;

    private int idAfiliacion;
    private String nombre;
    private String apellido;
    private String email;
    private String telefono;
    private String nombreTienda;
    private String categoria;
    private String direccion;
    private String ruc;
    private boolean telefonoVerificado;
    private LocalDateTime fechaRegistro;
    private String estado;
    private String password;
    private String descripcion;
    private String codigoTienda;
    private String razonSocial;
    private String direccionFiscal;
    private String facebookUrl;
    private String instagramUrl;
    private int facebookSeguidores;
    private int instagramSeguidores;
    private String latitud;
    private String longitud;
    private String logoUrl;
    private String portadaUrl;
    private String fachadaUrl;
    private String dniAnversoUrl;
    private String dniReversoUrl;
    private String contratoUrl;

    public AfiliacionNegocio() {
    }

    public int getIdAfiliacion() { return idAfiliacion; }
    public void setIdAfiliacion(int idAfiliacion) { this.idAfiliacion = idAfiliacion; }

    public String getNombre() { return nombre != null ? nombre : ""; }
    public void setNombre(String nombre) { this.nombre = nombre; }

    public String getApellido() { return apellido != null ? apellido : ""; }
    public void setApellido(String apellido) { this.apellido = apellido; }

    public String getNombreCompleto() {
        String n = getNombre();
        String a = getApellido();
        if (n.isEmpty() && a.isEmpty()) return "Comercio Afiliado";
        return (n + " " + a).trim();
    }

    public String getEmail() { return email != null ? email : ""; }
    public void setEmail(String email) { this.email = email; }

    public String getTelefono() { return telefono != null ? telefono : ""; }
    public void setTelefono(String telefono) { this.telefono = telefono; }

    public String getWhatsAppLink() {
        if (telefono == null || telefono.isBlank()) return "#";
        String digits = telefono.replaceAll("[^0-9]", "");
        if (digits.length() == 9) digits = "51" + digits;
        return "https://wa.me/" + digits + "?text=" + java.net.URLEncoder.encode("Hola " + getNombre() + ", te saludamos de Fastorder Central respecto a tu tienda " + getNombreTienda() + ".", java.nio.charset.StandardCharsets.UTF_8);
    }

    public String getNombreTienda() { return nombreTienda != null ? nombreTienda : "Tienda"; }
    public void setNombreTienda(String nombreTienda) { this.nombreTienda = nombreTienda; }

    public String getCategoria() { return categoria != null && !categoria.isBlank() ? categoria : "Restaurante"; }
    public void setCategoria(String categoria) { this.categoria = categoria; }

    public String getDireccion() { return direccion != null ? direccion : ""; }
    public void setDireccion(String direccion) { this.direccion = direccion; }

    public String getRuc() { return ruc != null ? ruc : ""; }
    public void setRuc(String ruc) { this.ruc = ruc; }

    public boolean isTelefonoVerificado() { return telefonoVerificado; }
    public void setTelefonoVerificado(boolean telefonoVerificado) { this.telefonoVerificado = telefonoVerificado; }

    public LocalDateTime getFechaRegistro() { return fechaRegistro; }
    public void setFechaRegistro(LocalDateTime fechaRegistro) { this.fechaRegistro = fechaRegistro; }

    public String getFechaFormateada() {
        if (fechaRegistro == null) return "Reciente";
        return fechaRegistro.format(DateTimeFormatter.ofPattern("dd/MM/yyyy"));
    }

    public String getHoraFormateada() {
        if (fechaRegistro == null) return "12:00 PM";
        return fechaRegistro.format(DateTimeFormatter.ofPattern("hh:mm a"));
    }

    public String getEstado() { return estado != null && !estado.isBlank() ? estado : "Activo"; }
    public void setEstado(String estado) { this.estado = estado; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getDescripcion() { return descripcion != null ? descripcion : ""; }
    public void setDescripcion(String descripcion) { this.descripcion = descripcion; }

    public String getCodigoTienda() { return codigoTienda != null ? codigoTienda : ""; }
    public void setCodigoTienda(String codigoTienda) { this.codigoTienda = codigoTienda; }

    public String getRazonSocial() { return razonSocial != null ? razonSocial : ""; }
    public void setRazonSocial(String razonSocial) { this.razonSocial = razonSocial; }

    public String getDireccionFiscal() { return direccionFiscal != null ? direccionFiscal : ""; }
    public void setDireccionFiscal(String direccionFiscal) { this.direccionFiscal = direccionFiscal; }

    public String getFacebookUrl() { return facebookUrl != null ? facebookUrl : ""; }
    public void setFacebookUrl(String facebookUrl) { this.facebookUrl = facebookUrl; }

    public String getInstagramUrl() { return instagramUrl != null ? instagramUrl : ""; }
    public void setInstagramUrl(String instagramUrl) { this.instagramUrl = instagramUrl; }

    public int getFacebookSeguidores() { return facebookSeguidores; }
    public void setFacebookSeguidores(int facebookSeguidores) { this.facebookSeguidores = facebookSeguidores; }

    public int getInstagramSeguidores() { return instagramSeguidores; }
    public void setInstagramSeguidores(int instagramSeguidores) { this.instagramSeguidores = instagramSeguidores; }

    public String getLatitud() { return latitud != null ? latitud : ""; }
    public void setLatitud(String latitud) { this.latitud = latitud; }

    public String getLongitud() { return longitud != null ? longitud : ""; }
    public void setLongitud(String longitud) { this.longitud = longitud; }

    public String getLogoUrl() { return logoUrl != null ? logoUrl : ""; }
    public void setLogoUrl(String logoUrl) { this.logoUrl = logoUrl; }

    public String getPortadaUrl() { return portadaUrl != null ? portadaUrl : ""; }
    public void setPortadaUrl(String portadaUrl) { this.portadaUrl = portadaUrl; }

    public String getFachadaUrl() { return fachadaUrl != null ? fachadaUrl : ""; }
    public void setFachadaUrl(String fachadaUrl) { this.fachadaUrl = fachadaUrl; }

    public String getDniAnversoUrl() { return dniAnversoUrl != null ? dniAnversoUrl : ""; }
    public void setDniAnversoUrl(String dniAnversoUrl) { this.dniAnversoUrl = dniAnversoUrl; }

    public String getDniReversoUrl() { return dniReversoUrl != null ? dniReversoUrl : ""; }
    public void setDniReversoUrl(String dniReversoUrl) { this.dniReversoUrl = dniReversoUrl; }

    public String getContratoUrl() { return contratoUrl != null ? contratoUrl : ""; }
    public void setContratoUrl(String contratoUrl) { this.contratoUrl = contratoUrl; }

    // Validación de requisitos
    public boolean tieneRucCompleto() {
        return ruc != null && !ruc.isBlank() && ruc.trim().length() == 11;
    }

    public boolean tieneRedes() {
        return (facebookUrl != null && !facebookUrl.isBlank()) || (instagramUrl != null && !instagramUrl.isBlank());
    }

    public boolean tieneFachada() {
        return fachadaUrl != null && !fachadaUrl.isBlank();
    }

    public boolean tieneDni() {
        return (dniAnversoUrl != null && !dniAnversoUrl.isBlank()) || (dniReversoUrl != null && !dniReversoUrl.isBlank());
    }

    public boolean tieneContrato() {
        return contratoUrl != null && !contratoUrl.isBlank();
    }

    public int getRequisitosCompletados() {
        int c = 0;
        if (tieneRucCompleto()) c++;
        if (tieneRedes()) c++;
        if (tieneFachada()) c++;
        if (tieneDni()) c++;
        if (tieneContrato()) c++;
        if (logoUrl != null && !logoUrl.isBlank()) c++;
        return c;
    }

    public String toJson() {
        StringBuilder sb = new StringBuilder();
        sb.append("{");
        sb.append("\"id\":").append(idAfiliacion).append(",");
        sb.append("\"nombre\":\"").append(escapeJson(nombre)).append("\",");
        sb.append("\"apellido\":\"").append(escapeJson(apellido)).append("\",");
        sb.append("\"nombreCompleto\":\"").append(escapeJson(getNombreCompleto())).append("\",");
        sb.append("\"email\":\"").append(escapeJson(email)).append("\",");
        sb.append("\"telefono\":\"").append(escapeJson(telefono)).append("\",");
        sb.append("\"nombreTienda\":\"").append(escapeJson(nombreTienda)).append("\",");
        sb.append("\"categoria\":\"").append(escapeJson(categoria)).append("\",");
        sb.append("\"descripcion\":\"").append(escapeJson(descripcion)).append("\",");
        sb.append("\"codigoTienda\":\"").append(escapeJson(codigoTienda)).append("\",");
        sb.append("\"direccion\":\"").append(escapeJson(direccion)).append("\",");
        sb.append("\"ruc\":\"").append(escapeJson(ruc)).append("\",");
        sb.append("\"razonSocial\":\"").append(escapeJson(razonSocial)).append("\",");
        sb.append("\"direccionFiscal\":\"").append(escapeJson(direccionFiscal)).append("\",");
        sb.append("\"facebookUrl\":\"").append(escapeJson(facebookUrl)).append("\",");
        sb.append("\"instagramUrl\":\"").append(escapeJson(instagramUrl)).append("\",");
        sb.append("\"facebookSeguidores\":").append(facebookSeguidores).append(",");
        sb.append("\"instagramSeguidores\":").append(instagramSeguidores).append(",");
        sb.append("\"latitud\":\"").append(escapeJson(latitud)).append("\",");
        sb.append("\"longitud\":\"").append(escapeJson(longitud)).append("\",");
        sb.append("\"logoUrl\":\"").append(escapeJson(logoUrl)).append("\",");
        sb.append("\"portadaUrl\":\"").append(escapeJson(portadaUrl)).append("\",");
        sb.append("\"fachadaUrl\":\"").append(escapeJson(fachadaUrl)).append("\",");
        sb.append("\"dniAnversoUrl\":\"").append(escapeJson(dniAnversoUrl)).append("\",");
        sb.append("\"dniReversoUrl\":\"").append(escapeJson(dniReversoUrl)).append("\",");
        sb.append("\"contratoUrl\":\"").append(escapeJson(contratoUrl)).append("\",");
        sb.append("\"estado\":\"").append(escapeJson(estado)).append("\",");
        sb.append("\"fecha\":\"").append(escapeJson(getFechaFormateada())).append("\",");
        sb.append("\"hora\":\"").append(escapeJson(getHoraFormateada())).append("\"");
        sb.append("}");
        return sb.toString();
    }

    private String escapeJson(String valor) {
        if (valor == null) return "";
        return valor.replace("\\", "\\\\")
                    .replace("\"", "\\\"")
                    .replace("\b", "\\b")
                    .replace("\f", "\\f")
                    .replace("\n", "\\n")
                    .replace("\r", "\\r")
                    .replace("\t", "\\t");
    }
}
