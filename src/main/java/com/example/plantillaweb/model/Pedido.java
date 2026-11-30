package com.example.plantillaweb.model;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

/**
 * Modelo de datos para las comandas y pedidos de delivery de Fastorder.
 */
public class Pedido {

    private static final DateTimeFormatter FORMATO_HORA = DateTimeFormatter.ofPattern("hh:mm a");
    private static final DateTimeFormatter FORMATO_FECHA_HORA = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");

    private int id;
    private String numero = "";
    private String cliente = "";
    private String telefono = "";
    private String ubicacion = "";
    private Double latitud;
    private Double longitud;
    private String productosResumen = "";
    private String nota = "";
    private BigDecimal total = BigDecimal.ZERO;
    private String metodoPago = "Yape";
    private String estadoPago = "Pendiente";
    private String estado = "pago_pendiente"; // 'pago_pendiente', 'espera', 'preparando', 'listo', 'camino', 'entregado'
    private String tiempoEstimado = "20 min";
    private String comprobante = "";
    private String fotoCliente = "";
    private String emailCliente = "";
    private LocalDateTime fechaCreacion;
    private LocalDateTime fechaListo;
    private LocalDateTime fechaEntrega;

    // Campos de Sistema de Delivery Inteligente (estilo Rappi)
    private Integer idRepartidor;
    private String codigoEntrega = "1234";
    private BigDecimal distanciaKm = new BigDecimal("2.1");
    private BigDecimal tarifaDelivery = new BigDecimal("5.00");
    private BigDecimal propina = BigDecimal.ZERO;
    private BigDecimal montoEfectivoRecibido;
    private BigDecimal cambioVuelto;
    private String tipoServicio = "Restaurante"; // 'Restaurante', 'Pedido Doble', 'Rappi Favor'
    private String restauranteNombre = "Chef Burgers Fastorder";
    private Double restauranteLat = -12.0682;
    private Double restauranteLng = -75.2098;

    public Integer getIdRepartidor() { return idRepartidor; }
    public void setIdRepartidor(Integer idRepartidor) { this.idRepartidor = idRepartidor; }

    public String getCodigoEntrega() { return codigoEntrega; }
    public void setCodigoEntrega(String codigoEntrega) { this.codigoEntrega = codigoEntrega; }

    public BigDecimal getDistanciaKm() { return distanciaKm; }
    public void setDistanciaKm(BigDecimal distanciaKm) { this.distanciaKm = distanciaKm; }

    public BigDecimal getTarifaDelivery() { return tarifaDelivery; }
    public void setTarifaDelivery(BigDecimal tarifaDelivery) { this.tarifaDelivery = tarifaDelivery; }

    public BigDecimal getPropina() { return propina; }
    public void setPropina(BigDecimal propina) { this.propina = propina; }

    public BigDecimal getMontoEfectivoRecibido() { return montoEfectivoRecibido; }
    public void setMontoEfectivoRecibido(BigDecimal montoEfectivoRecibido) { this.montoEfectivoRecibido = montoEfectivoRecibido; }

    public BigDecimal getCambioVuelto() { return cambioVuelto; }
    public void setCambioVuelto(BigDecimal cambioVuelto) { this.cambioVuelto = cambioVuelto; }

    public String getTipoServicio() { return tipoServicio; }
    public void setTipoServicio(String tipoServicio) { this.tipoServicio = tipoServicio; }

    public String getRestauranteNombre() { return restauranteNombre; }
    public void setRestauranteNombre(String restauranteNombre) { this.restauranteNombre = restauranteNombre; }

    public Double getRestauranteLat() { return restauranteLat; }
    public void setRestauranteLat(Double restauranteLat) { this.restauranteLat = restauranteLat; }

    public Double getRestauranteLng() { return restauranteLng; }
    public void setRestauranteLng(Double restauranteLng) { this.restauranteLng = restauranteLng; }

    public BigDecimal getGananciaRepartidor() {
        BigDecimal base = (tarifaDelivery != null) ? tarifaDelivery : new BigDecimal("5.00");
        BigDecimal prop = (propina != null) ? propina : BigDecimal.ZERO;
        return base.add(prop);
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getNumero() { return numero; }
    public void setNumero(String numero) { this.numero = numero; }

    public String getCliente() { return cliente; }
    public void setCliente(String cliente) { this.cliente = cliente; }

    public String getFotoCliente() { return fotoCliente; }
    public void setFotoCliente(String fotoCliente) { this.fotoCliente = fotoCliente != null ? fotoCliente : ""; }

    public String getEmailCliente() { return emailCliente; }
    public void setEmailCliente(String emailCliente) { this.emailCliente = emailCliente != null ? emailCliente : ""; }

    public String getTelefono() { return telefono; }
    public void setTelefono(String telefono) { this.telefono = telefono; }

    public String getUbicacion() { return ubicacion; }
    public void setUbicacion(String ubicacion) { this.ubicacion = ubicacion; }

    public Double getLatitud() { return latitud; }
    public void setLatitud(Double latitud) { this.latitud = latitud; }

    public Double getLongitud() { return longitud; }
    public void setLongitud(Double longitud) { this.longitud = longitud; }

    public String getProductosResumen() { return productosResumen; }
    public void setProductosResumen(String productosResumen) { this.productosResumen = productosResumen; }

    public String getNota() { return nota; }
    public void setNota(String nota) { this.nota = nota; }

    public BigDecimal getTotal() { return total; }
    public void setTotal(BigDecimal total) { this.total = total; }

    public String getMetodoPago() { return metodoPago; }
    public void setMetodoPago(String metodoPago) { this.metodoPago = metodoPago; }

    public String getEstadoPago() { return estadoPago; }
    public void setEstadoPago(String estadoPago) { this.estadoPago = estadoPago; }

    public String getEstado() { return estado; }
    public void setEstado(String estado) { this.estado = estado; }

    public String getTiempoEstimado() { return tiempoEstimado; }
    public void setTiempoEstimado(String tiempoEstimado) { this.tiempoEstimado = tiempoEstimado; }

    public String getComprobante() { return comprobante; }
    public void setComprobante(String comprobante) { this.comprobante = comprobante; }

    public LocalDateTime getFechaCreacion() { return fechaCreacion; }
    public void setFechaCreacion(LocalDateTime fechaCreacion) { this.fechaCreacion = fechaCreacion; }

    public LocalDateTime getFechaListo() { return fechaListo; }
    public void setFechaListo(LocalDateTime fechaListo) { this.fechaListo = fechaListo; }

    public LocalDateTime getFechaEntrega() { return fechaEntrega; }
    public void setFechaEntrega(LocalDateTime fechaEntrega) { this.fechaEntrega = fechaEntrega; }

    public String getHoraTexto() {
        return fechaCreacion == null ? "" : fechaCreacion.format(FORMATO_HORA);
    }

    public String getFechaHoraTexto() {
        return fechaCreacion == null ? "" : fechaCreacion.format(FORMATO_FECHA_HORA);
    }

    public String getHoraListoTexto() {
        return fechaListo == null ? "" : fechaListo.format(FORMATO_HORA);
    }

    public String getHoraEntregaTexto() {
        return fechaEntrega == null ? "" : fechaEntrega.format(FORMATO_HORA);
    }

    public String toJson() {
        return "{" +
                "\"id\":" + id + "," +
                "\"numero\":\"" + escapeJson(numero) + "\"," +
                "\"cliente\":\"" + escapeJson(cliente) + "\"," +
                "\"telefono\":\"" + escapeJson(telefono) + "\"," +
                "\"ubicacion\":\"" + escapeJson(ubicacion) + "\"," +
                "\"latitud\":" + (latitud != null ? latitud : "null") + "," +
                "\"longitud\":" + (longitud != null ? longitud : "null") + "," +
                "\"productosResumen\":\"" + escapeJson(productosResumen) + "\"," +
                "\"nota\":\"" + escapeJson(nota) + "\"," +
                "\"total\":" + (total != null ? total : "0.00") + "," +
                "\"metodoPago\":\"" + escapeJson(metodoPago) + "\"," +
                "\"estadoPago\":\"" + escapeJson(estadoPago) + "\"," +
                "\"estado\":\"" + escapeJson(estado) + "\"," +
                "\"tiempoEstimado\":\"" + escapeJson(tiempoEstimado) + "\"," +
                "\"comprobante\":\"" + escapeJson(comprobante) + "\"," +
                "\"horaTexto\":\"" + escapeJson(getHoraTexto()) + "\"," +
                "\"horaListoTexto\":\"" + escapeJson(getHoraListoTexto()) + "\"," +
                "\"horaEntregaTexto\":\"" + escapeJson(getHoraEntregaTexto()) + "\"," +
                "\"codigoEntrega\":\"" + escapeJson(codigoEntrega) + "\"," +
                "\"distanciaKm\":" + (distanciaKm != null ? distanciaKm : "2.1") + "," +
                "\"tarifaDelivery\":" + (tarifaDelivery != null ? tarifaDelivery : "5.00") + "," +
                "\"propina\":" + (propina != null ? propina : "0.00") + "," +
                "\"gananciaRepartidor\":" + getGananciaRepartidor() + "," +
                "\"tipoServicio\":\"" + escapeJson(tipoServicio) + "\"," +
                "\"restauranteNombre\":\"" + escapeJson(restauranteNombre) + "\"," +
                "\"restauranteLat\":" + (restauranteLat != null ? restauranteLat : "-12.0682") + "," +
                "\"restauranteLng\":" + (restauranteLng != null ? restauranteLng : "-75.2098") +
                "}";
    }

    private String escapeJson(String s) {
        if (s == null) return "";
        return s.replace("\\", "\\\\")
                .replace("\"", "\\\"")
                .replace("\n", "\\n")
                .replace("\r", "\\r")
                .replace("\t", "\\t");
    }
}
