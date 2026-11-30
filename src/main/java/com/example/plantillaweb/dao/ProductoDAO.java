package com.example.plantillaweb.dao;

import com.example.plantillaweb.config.Conexion;
import com.example.plantillaweb.model.Producto;
import com.example.plantillaweb.model.ResumenInventario;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

/** Acceso SQL a dbo.producto. */
public class ProductoDAO {

    private static final String COLUMNAS =
            "id_producto, codigo, nombre, descripcion, unidad_medida, precio_compra, precio_venta, " +
            "stock, stock_minimo, categoria, restaurante, imagen, estado, fecha_creacion, fecha_actualizacion";

    public List<Producto> listar() throws SQLException {
        String sql = "SELECT " + COLUMNAS + " FROM dbo.producto ORDER BY estado DESC, restaurante ASC, nombre ASC";
        List<Producto> productos = new ArrayList<>();
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                productos.add(mapear(rs));
            }
        }
        return productos;
    }

    public List<Producto> listarActivos() throws SQLException {
        String sql = "SELECT " + COLUMNAS + " FROM dbo.producto WHERE estado = 1 ORDER BY restaurante ASC, nombre ASC";
        List<Producto> productos = new ArrayList<>();
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                productos.add(mapear(rs));
            }
        }
        return productos;
    }

    public List<Producto> listarPorCategoria(String categoria) throws SQLException {
        String sql = "SELECT " + COLUMNAS + " FROM dbo.producto WHERE estado = 1 AND categoria = ? ORDER BY nombre ASC";
        List<Producto> productos = new ArrayList<>();
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, categoria);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    productos.add(mapear(rs));
                }
            }
        }
        return productos;
    }

    public int contar() throws SQLException {
        String sql = "SELECT COUNT(*) FROM dbo.producto WHERE estado = 1";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            return rs.next() ? rs.getInt(1) : 0;
        }
    }

    public ResumenInventario resumen() throws SQLException {
        String sql = "SELECT COUNT(*), " +
                "SUM(CASE WHEN stock > 0 AND stock <= stock_minimo THEN 1 ELSE 0 END), " +
                "SUM(CASE WHEN stock <= 0 THEN 1 ELSE 0 END), " +
                "SUM(CAST(stock AS DECIMAL(18,2)) * precio_compra) " +
                "FROM dbo.producto WHERE estado = 1";
        ResumenInventario resumen = new ResumenInventario();
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                resumen.setTotalProductos(rs.getInt(1));
                resumen.setStockBajo(rs.getInt(2));
                resumen.setAgotados(rs.getInt(3));
                BigDecimal valor = rs.getBigDecimal(4);
                if (valor != null) {
                    resumen.setValorInventario(valor);
                }
            }
        }
        return resumen;
    }

    public boolean existeCodigo(String codigo, int idExcluir) throws SQLException {
        String sql = "SELECT 1 FROM dbo.producto WHERE estado = 1 AND codigo = ? AND id_producto <> ?";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, codigo);
            ps.setInt(2, idExcluir);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        }
    }

    public Producto obtenerActivoPorId(int id) throws SQLException {
        String sql = "SELECT " + COLUMNAS + " FROM dbo.producto WHERE id_producto = ? AND estado = 1";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? mapear(rs) : null;
            }
        }
    }

    public void insertar(Producto producto) throws SQLException {
        String sql = "INSERT INTO dbo.producto " +
                "(codigo, nombre, descripcion, unidad_medida, precio_compra, precio_venta, stock, stock_minimo, categoria, restaurante, imagen, estado) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 1)";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            enlazarDatos(ps, producto, 1);
            ps.executeUpdate();
            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) {
                    producto.setId(rs.getInt(1));
                }
            }
        }
    }

    public boolean actualizar(Producto producto) throws SQLException {
        String sql = "UPDATE dbo.producto SET codigo = ?, nombre = ?, descripcion = ?, unidad_medida = ?, " +
                "precio_compra = ?, precio_venta = ?, stock = ?, stock_minimo = ?, categoria = ?, restaurante = ?, imagen = ?, fecha_actualizacion = SYSDATETIME() " +
                "WHERE id_producto = ? AND estado = 1";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            enlazarDatos(ps, producto, 1);
            ps.setInt(12, producto.getId());
            return ps.executeUpdate() == 1;
        }
    }

    public boolean eliminar(int id) throws SQLException {
        String sql = "UPDATE dbo.producto SET estado = 0, fecha_actualizacion = SYSDATETIME() " +
                "WHERE id_producto = ? AND estado = 1";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() == 1;
        }
    }

    public boolean restaurar(int id) throws SQLException {
        String sql = "UPDATE dbo.producto SET estado = 1, fecha_actualizacion = SYSDATETIME() " +
                "WHERE id_producto = ? AND estado = 0";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() == 1;
        }
    }

    public boolean eliminarPermanente(int id) throws SQLException {
        String sql = "DELETE FROM dbo.producto WHERE id_producto = ?";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() == 1;
        }
    }

    private void enlazarDatos(PreparedStatement ps, Producto producto, int inicio) throws SQLException {
        ps.setString(inicio, producto.getCodigo());
        ps.setString(inicio + 1, producto.getNombre());
        ps.setString(inicio + 2, producto.getDescripcion().isBlank() ? null : producto.getDescripcion());
        ps.setString(inicio + 3, producto.getUnidadMedida());
        ps.setBigDecimal(inicio + 4, producto.getPrecioCompra() != null ? producto.getPrecioCompra() : BigDecimal.ZERO);
        ps.setBigDecimal(inicio + 5, producto.getPrecioVenta() != null ? producto.getPrecioVenta() : BigDecimal.ZERO);
        ps.setInt(inicio + 6, producto.getStock() != null ? producto.getStock() : 50);
        ps.setInt(inicio + 7, producto.getStockMinimo() != null ? producto.getStockMinimo() : 5);
        ps.setString(inicio + 8, producto.getCategoria());
        ps.setString(inicio + 9, producto.getRestaurante());
        ps.setString(inicio + 10, producto.getImagen().isBlank() ? null : producto.getImagen());
    }

    private Producto mapear(ResultSet rs) throws SQLException {
        Producto producto = new Producto();
        producto.setId(rs.getInt("id_producto"));
        producto.setCodigo(rs.getString("codigo"));
        producto.setNombre(rs.getString("nombre"));
        producto.setDescripcion(rs.getString("descripcion"));
        producto.setUnidadMedida(rs.getString("unidad_medida"));
        producto.setPrecioCompra(rs.getBigDecimal("precio_compra"));
        producto.setPrecioVenta(rs.getBigDecimal("precio_venta"));
        producto.setStock(rs.getInt("stock"));
        producto.setStockMinimo(rs.getInt("stock_minimo"));
        producto.setCategoria(rs.getString("categoria"));
        producto.setRestaurante(rs.getString("restaurante"));
        producto.setImagen(rs.getString("imagen"));
        producto.setEstado(rs.getBoolean("estado"));
        Timestamp creacion = rs.getTimestamp("fecha_creacion");
        if (creacion != null) {
            producto.setFechaCreacion(creacion.toLocalDateTime());
        }
        Timestamp actualizacion = rs.getTimestamp("fecha_actualizacion");
        if (actualizacion != null) {
            producto.setFechaActualizacion(actualizacion.toLocalDateTime());
        }
        return producto;
    }
}
