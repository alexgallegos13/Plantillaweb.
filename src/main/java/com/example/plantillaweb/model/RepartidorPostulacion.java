package com.example.plantillaweb.model;

import java.io.Serializable;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

public class RepartidorPostulacion implements Serializable {

    private static final long serialVersionUID = 1L;

    private int idPostulacion;
    private Integer idUsuario;
    private String email;
    private String nombres;
    private String apellidos;
    private String telefono;
    private int edad;
    private String tipoDocumento;
    private String numeroDocumento;
    private String tipoVehiculo;
    private String licenciaConducir;
    private String soatVigente;
    private String tarjetaPropiedadPlaca;
    private String sistemaOperativoCelular;
    private boolean tieneInternetCamara;
    private String bancoNombre;
    private String cuentaBancaria;
    private String numeroYapePlin;
    private String metodoPagoPreferido;
    private String ruc;
    private String cuentaDetraccionesBn;
    private boolean validadoPeyarider;
    private String estado;
    private LocalDateTime fechaRegistro;

    // Delivery Inteligente
    private boolean conectado = true;
    private boolean autoaceptacion = true;
    private Double latitud = -12.067;
    private Double longitud = -75.210;
    private boolean selfieVerificada = true;
    private java.math.BigDecimal saldoGanancias = java.math.BigDecimal.ZERO;

    public boolean isConectado() { return conectado; }
    public void setConectado(boolean conectado) { this.conectado = conectado; }

    public boolean isAutoaceptacion() { return autoaceptacion; }
    public void setAutoaceptacion(boolean autoaceptacion) { this.autoaceptacion = autoaceptacion; }

    public Double getLatitud() { return latitud; }
    public void setLatitud(Double latitud) { this.latitud = latitud; }

    public Double getLongitud() { return longitud; }
    public void setLongitud(Double longitud) { this.longitud = longitud; }

    public boolean isSelfieVerificada() { return selfieVerificada; }
    public void setSelfieVerificada(boolean selfieVerificada) { this.selfieVerificada = selfieVerificada; }

    public java.math.BigDecimal getSaldoGanancias() { return saldoGanancias != null ? saldoGanancias : java.math.BigDecimal.ZERO; }
    public void setSaldoGanancias(java.math.BigDecimal saldoGanancias) { this.saldoGanancias = saldoGanancias; }

    public RepartidorPostulacion() {
        this.tieneInternetCamara = true;
        this.validadoPeyarider = true;
        this.estado = "Aprobado";
    }

    public int getIdPostulacion() {
        return idPostulacion;
    }

    public void setIdPostulacion(int idPostulacion) {
        this.idPostulacion = idPostulacion;
    }

    public Integer getIdUsuario() {
        return idUsuario;
    }

    public void setIdUsuario(Integer idUsuario) {
        this.idUsuario = idUsuario;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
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

    public String getNombreCompleto() {
        return (nombres != null ? nombres : "") + " " + (apellidos != null ? apellidos : "");
    }

    public String getTelefono() {
        return telefono;
    }

    public void setTelefono(String telefono) {
        this.telefono = telefono;
    }

    public int getEdad() {
        return edad;
    }

    public void setEdad(int edad) {
        this.edad = edad;
    }

    public String getTipoDocumento() {
        return tipoDocumento;
    }

    public void setTipoDocumento(String tipoDocumento) {
        this.tipoDocumento = tipoDocumento;
    }

    public String getNumeroDocumento() {
        return numeroDocumento;
    }

    public void setNumeroDocumento(String numeroDocumento) {
        this.numeroDocumento = numeroDocumento;
    }

    public String getTipoVehiculo() {
        return tipoVehiculo;
    }

    public void setTipoVehiculo(String tipoVehiculo) {
        this.tipoVehiculo = tipoVehiculo;
    }

    public String getLicenciaConducir() {
        return licenciaConducir;
    }

    public void setLicenciaConducir(String licenciaConducir) {
        this.licenciaConducir = licenciaConducir;
    }

    public String getSoatVigente() {
        return soatVigente;
    }

    public void setSoatVigente(String soatVigente) {
        this.soatVigente = soatVigente;
    }

    public String getTarjetaPropiedadPlaca() {
        return tarjetaPropiedadPlaca;
    }

    public void setTarjetaPropiedadPlaca(String tarjetaPropiedadPlaca) {
        this.tarjetaPropiedadPlaca = tarjetaPropiedadPlaca;
    }

    public String getSistemaOperativoCelular() {
        return sistemaOperativoCelular;
    }

    public void setSistemaOperativoCelular(String sistemaOperativoCelular) {
        this.sistemaOperativoCelular = sistemaOperativoCelular;
    }

    public boolean isTieneInternetCamara() {
        return tieneInternetCamara;
    }

    public void setTieneInternetCamara(boolean tieneInternetCamara) {
        this.tieneInternetCamara = tieneInternetCamara;
    }

    public String getBancoNombre() {
        return bancoNombre;
    }

    public void setBancoNombre(String bancoNombre) {
        this.bancoNombre = bancoNombre;
    }

    public String getCuentaBancaria() {
        return cuentaBancaria;
    }

    public void setCuentaBancaria(String cuentaBancaria) {
        this.cuentaBancaria = cuentaBancaria;
    }

    public String getNumeroYapePlin() {
        return numeroYapePlin;
    }

    public void setNumeroYapePlin(String numeroYapePlin) {
        this.numeroYapePlin = numeroYapePlin;
    }

    public String getMetodoPagoPreferido() {
        return metodoPagoPreferido;
    }

    public void setMetodoPagoPreferido(String metodoPagoPreferido) {
        this.metodoPagoPreferido = metodoPagoPreferido;
    }

    public String getRuc() {
        return ruc;
    }

    public void setRuc(String ruc) {
        this.ruc = ruc;
    }

    public String getCuentaDetraccionesBn() {
        return cuentaDetraccionesBn;
    }

    public void setCuentaDetraccionesBn(String cuentaDetraccionesBn) {
        this.cuentaDetraccionesBn = cuentaDetraccionesBn;
    }

    public boolean isValidadoPeyarider() {
        return validadoPeyarider;
    }

    public void setValidadoPeyarider(boolean validadoPeyarider) {
        this.validadoPeyarider = validadoPeyarider;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    public LocalDateTime getFechaRegistro() {
        return fechaRegistro;
    }

    public void setFechaRegistro(LocalDateTime fechaRegistro) {
        this.fechaRegistro = fechaRegistro;
    }

    public String getFechaRegistroFormateada() {
        if (fechaRegistro == null) return "Hoy";
        return fechaRegistro.format(DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm:ss"));
    }

    public String getFechaFormateada() {
        if (fechaRegistro == null) return "Hoy";
        return fechaRegistro.format(DateTimeFormatter.ofPattern("dd/MM/yyyy"));
    }

    public String getHoraFormateada() {
        if (fechaRegistro == null) return "--:--";
        return fechaRegistro.format(DateTimeFormatter.ofPattern("hh:mm:ss a"));
    }

    public String toJson() {
        StringBuilder sb = new StringBuilder("{");
        sb.append("\"idPostulacion\":").append(idPostulacion).append(",");
        sb.append("\"idUsuario\":").append(idUsuario != null ? idUsuario : "null").append(",");
        sb.append("\"email\":\"").append(escape(email)).append("\",");
        sb.append("\"nombres\":\"").append(escape(nombres)).append("\",");
        sb.append("\"apellidos\":\"").append(escape(apellidos)).append("\",");
        sb.append("\"nombreCompleto\":\"").append(escape(getNombreCompleto())).append("\",");
        sb.append("\"telefono\":\"").append(escape(telefono)).append("\",");
        sb.append("\"edad\":").append(edad).append(",");
        sb.append("\"tipoDocumento\":\"").append(escape(tipoDocumento)).append("\",");
        sb.append("\"numeroDocumento\":\"").append(escape(numeroDocumento)).append("\",");
        sb.append("\"tipoVehiculo\":\"").append(escape(tipoVehiculo)).append("\",");
        sb.append("\"licenciaConducir\":\"").append(escape(licenciaConducir)).append("\",");
        sb.append("\"soatVigente\":\"").append(escape(soatVigente)).append("\",");
        sb.append("\"tarjetaPropiedadPlaca\":\"").append(escape(tarjetaPropiedadPlaca)).append("\",");
        sb.append("\"sistemaOperativoCelular\":\"").append(escape(sistemaOperativoCelular)).append("\",");
        sb.append("\"tieneInternetCamara\":").append(tieneInternetCamara).append(",");
        sb.append("\"bancoNombre\":\"").append(escape(bancoNombre)).append("\",");
        sb.append("\"cuentaBancaria\":\"").append(escape(cuentaBancaria)).append("\",");
        sb.append("\"numeroYapePlin\":\"").append(escape(numeroYapePlin)).append("\",");
        sb.append("\"metodoPagoPreferido\":\"").append(escape(metodoPagoPreferido)).append("\",");
        sb.append("\"ruc\":\"").append(escape(ruc)).append("\",");
        sb.append("\"cuentaDetraccionesBn\":\"").append(escape(cuentaDetraccionesBn)).append("\",");
        sb.append("\"validadoPeyarider\":").append(validadoPeyarider).append(",");
        sb.append("\"estado\":\"").append(escape(estado)).append("\",");
        sb.append("\"fecha\":\"").append(getFechaFormateada()).append("\",");
        sb.append("\"hora\":\"").append(getHoraFormateada()).append("\",");
        sb.append("\"fechaRegistro\":\"").append(getFechaRegistroFormateada()).append("\"");
        sb.append("}");
        return sb.toString();
    }

    private String escape(String val) {
        if (val == null) return "";
        return val.replace("\\", "\\\\").replace("\"", "\\\"").replace("\n", " ").replace("\r", "");
    }
}
