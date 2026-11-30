package com.example.plantillaweb.model;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

/** Producto del inventario. Los precios usan DECIMAL y las existencias son enteras. */
public class Producto {

    private static final DateTimeFormatter FORMATO_FECHA = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");

    private int id;
    private String codigo = "";
    private String nombre = "";
    private String descripcion = "";
    private String categoria = "Platos";
    private String restaurante = "mcdonalds";
    private String imagen = "";
    private String unidadMedida = "Porción";
    private BigDecimal precioCompra;
    private BigDecimal precioVenta;
    private Integer stock;
    private Integer stockMinimo;
    private boolean estado = true;
    private LocalDateTime fechaCreacion;
    private LocalDateTime fechaActualizacion;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getCodigo() { return codigo; }
    public void setCodigo(String codigo) { this.codigo = codigo; }
    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }
    public String getDescripcion() { return descripcion; }
    public void setDescripcion(String descripcion) { this.descripcion = descripcion; }
    public String getCategoria() { return categoria != null && !categoria.isBlank() ? categoria : "Platos"; }
    public void setCategoria(String categoria) { this.categoria = categoria; }
    public String getRestaurante() { return restaurante != null && !restaurante.isBlank() ? restaurante : "mcdonalds"; }
    public void setRestaurante(String restaurante) { this.restaurante = restaurante; }
    public String getImagen() { return imagen != null ? imagen : ""; }
    public void setImagen(String imagen) { this.imagen = imagen; }
    public String getUnidadMedida() { return unidadMedida; }
    public void setUnidadMedida(String unidadMedida) { this.unidadMedida = unidadMedida; }
    public BigDecimal getPrecioCompra() { return precioCompra; }
    public void setPrecioCompra(BigDecimal precioCompra) { this.precioCompra = precioCompra; }
    public BigDecimal getPrecioVenta() { return precioVenta; }
    public void setPrecioVenta(BigDecimal precioVenta) { this.precioVenta = precioVenta; }
    public Integer getStock() { return stock; }
    public void setStock(Integer stock) { this.stock = stock; }
    public Integer getStockMinimo() { return stockMinimo; }
    public void setStockMinimo(Integer stockMinimo) { this.stockMinimo = stockMinimo; }
    public boolean isEstado() { return estado; }
    public void setEstado(boolean estado) { this.estado = estado; }
    public LocalDateTime getFechaCreacion() { return fechaCreacion; }
    public void setFechaCreacion(LocalDateTime fechaCreacion) { this.fechaCreacion = fechaCreacion; }
    public LocalDateTime getFechaActualizacion() { return fechaActualizacion; }
    public void setFechaActualizacion(LocalDateTime fechaActualizacion) { this.fechaActualizacion = fechaActualizacion; }

    public String getFechaCreacionTexto() {
        return fechaCreacion == null ? "" : fechaCreacion.format(FORMATO_FECHA);
    }

    public String getFechaActualizacionTexto() {
        return fechaActualizacion == null ? "" : fechaActualizacion.format(FORMATO_FECHA);
    }

    public String getEstadoStock() {
        int actual = stock == null ? 0 : stock;
        int minimo = stockMinimo == null ? 0 : stockMinimo;
        if (actual <= 0) {
            return "agotado";
        }
        return actual <= minimo ? "bajo" : "ok";
    }
}
