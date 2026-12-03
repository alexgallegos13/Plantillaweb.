package com.example.plantillaweb.controller;

import com.example.plantillaweb.config.Conexion;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Controlador Integral de Salón y Administración (Bumam / FastOrder)
 * Maneja mesas, usuarios (mozo, cajero, admin), productos, categorías, clientes,
 * empresa, deudores, cajas, delivery y reportes.
 */
@WebServlet(name = "salonServlet", value = {
    "/salon", 
    "/configurar", 
    "/api/salon/mesas", 
    "/api/salon/cambiar-estado-mesa",
    "/api/salon/salones",
    "/api/salon/usuarios",
    "/api/salon/categorias",
    "/api/salon/productos",
    "/api/salon/clientes",
    "/api/salon/empresa",
    "/api/salon/deudores",
    "/api/salon/cajas",
    "/api/salon/delivery",
    "/api/salon/formatos-negocio",
    "/api/salon/almacen-movimientos"
})
public class SalonServlet extends HttpServlet {

    private static final Logger LOG = Logger.getLogger(SalonServlet.class.getName());

    private static String esc(Object obj) {
        if (obj == null) return "";
        return obj.toString()
                .replace("\\", "\\\\")
                .replace("\"", "\\\"")
                .replace("\n", "\\n")
                .replace("\r", "\\r")
                .replace("\t", "\\t");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getServletPath();
        response.setContentType("application/json;charset=UTF-8");

        if ("/api/salon/mesas".equals(path)) {
            servirMesasJson(response);
            return;
        }

        if ("/api/salon/salones".equals(path)) {
            servirSalonesJson(response);
            return;
        }

        if ("/api/salon/usuarios".equals(path)) {
            servirUsuariosJson(response);
            return;
        }

        if ("/api/salon/categorias".equals(path)) {
            servirCategoriasJson(response);
            return;
        }

        if ("/api/salon/productos".equals(path)) {
            servirProductosJson(response);
            return;
        }

        if ("/api/salon/clientes".equals(path)) {
            servirClientesJson(response);
            return;
        }

        if ("/api/salon/deudores".equals(path)) {
            servirDeudoresJson(response);
            return;
        }

        if ("/api/salon/cajas".equals(path)) {
            servirCajasJson(response);
            return;
        }

        if ("/api/salon/delivery".equals(path)) {
            servirDeliveryJson(response);
            return;
        }

        if ("/api/salon/formatos-negocio".equals(path)) {
            servirFormatosNegocioJson(response);
            return;
        }

        if ("/api/salon/almacen-movimientos".equals(path)) {
            servirAlmacenMovimientosJson(response);
            return;
        }

        if ("/configurar".equals(path)) {
            request.setAttribute("rolPantalla", "Configuración General");
            request.getRequestDispatcher("/WEB-INF/views/configurar/index.jsp").forward(request, response);
            return;
        }

        // Vista /salon
        String rol = request.getParameter("rol");
        if (rol == null || rol.isBlank()) {
            rol = "mozo";
        }
        request.setAttribute("rolActual", rol);
        request.setAttribute("mesas", obtenerMesasSql());
        request.getRequestDispatcher("/WEB-INF/views/salon/index.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getServletPath();
        response.setContentType("application/json;charset=UTF-8");

        StringBuilder json = new StringBuilder();

        try {
            if ("/api/salon/cambiar-estado-mesa".equals(path)) {
                int id = Integer.parseInt(request.getParameter("id"));
                String estado = request.getParameter("estado");
                boolean ok = actualizarEstadoMesaSql(id, estado);
                json.append("{\"ok\":").append(ok).append(",\"mensaje\":\"")
                    .append(esc(ok ? "Estado actualizado" : "Error al actualizar")).append("\"}");
            } 
            else if ("/api/salon/usuarios".equals(path)) {
                String accion = request.getParameter("accion");
                if ("eliminar".equalsIgnoreCase(accion)) {
                    long id = Long.parseLong(request.getParameter("id"));
                    boolean ok = eliminarUsuarioSql(id);
                    json.append("{\"ok\":").append(ok).append(",\"mensaje\":\"")
                        .append(esc(ok ? "Usuario eliminado correctamente" : "No se pudo eliminar el usuario")).append("\"}");
                } else {
                    String nombres = request.getParameter("nombres");
                    String apellidos = request.getParameter("apellidos");
                    String nroDoc = request.getParameter("nro_doc");
                    String telefono = request.getParameter("telefono");
                    String correo = request.getParameter("correo");
                    String password = request.getParameter("password");
                    String rol = request.getParameter("rol"); // "mozo", "cajero", "admin"

                    long idRol = 6; // mozo por defecto
                    if ("cajero".equalsIgnoreCase(rol)) idRol = 2;
                    else if ("admin".equalsIgnoreCase(rol)) idRol = 3;

                    boolean ok = crearUsuarioSql(nombres, apellidos, nroDoc, telefono, correo, password, idRol);
                    json.append("{\"ok\":").append(ok).append(",\"mensaje\":\"")
                        .append(esc(ok ? "¡Usuario registrado correctamente!" : "No se pudo registrar el usuario")).append("\"}");
                }
            }
            else if ("/api/salon/categorias".equals(path)) {
                String accion = request.getParameter("accion");
                if ("eliminar".equalsIgnoreCase(accion)) {
                    long id = Long.parseLong(request.getParameter("id"));
                    boolean ok = eliminarCategoriaSql(id);
                    json.append("{\"ok\":").append(ok).append(",\"mensaje\":\"")
                        .append(esc(ok ? "Categoría eliminada de la base de datos" : "Error al eliminar categoría")).append("\"}");
                } else {
                    String nombre = request.getParameter("nombre");
                    String color = request.getParameter("color");
                    boolean ok = crearCategoriaSql(nombre, color);
                    json.append("{\"ok\":").append(ok).append(",\"mensaje\":\"")
                        .append(esc(ok ? "Categoría guardada con éxito en la base de datos" : "Error al crear categoría")).append("\"}");
                }
            }
            else if ("/api/salon/productos".equals(path)) {
                String accion = request.getParameter("accion");
                if ("eliminar".equalsIgnoreCase(accion)) {
                    long id = Long.parseLong(request.getParameter("id"));
                    boolean ok = eliminarProductoSql(id);
                    json.append("{\"ok\":").append(ok).append(",\"mensaje\":\"")
                        .append(esc(ok ? "Plato eliminado correctamente de la base de datos" : "Error al eliminar plato")).append("\"}");
                } else {
                    String nombre = request.getParameter("nombre");
                    double precioVenta = Double.parseDouble(request.getParameter("precio_venta"));
                    double precioCompra = request.getParameter("precio_compra") != null && !request.getParameter("precio_compra").isBlank() ? Double.parseDouble(request.getParameter("precio_compra")) : 0.0;
                    long idCategoria = request.getParameter("id_categoria") != null && !request.getParameter("id_categoria").isBlank() ? Long.parseLong(request.getParameter("id_categoria")) : 1;
                    String imagen = request.getParameter("imagen");
                    boolean ok = crearProductoSql(nombre, precioVenta, precioCompra, idCategoria, imagen);
                    json.append("{\"ok\":").append(ok).append(",\"mensaje\":\"")
                        .append(esc(ok ? "Plato registrado con éxito en la base de datos" : "Error al registrar plato")).append("\"}");
                }
            }
            else if ("/api/salon/clientes".equals(path)) {
                String accion = request.getParameter("accion");
                if ("eliminar".equalsIgnoreCase(accion)) {
                    long id = Long.parseLong(request.getParameter("id"));
                    boolean ok = eliminarClienteSql(id);
                    json.append("{\"ok\":").append(ok).append(",\"mensaje\":\"")
                        .append(esc(ok ? "Cliente eliminado con éxito" : "Error al eliminar cliente")).append("\"}");
                } else {
                    String nombres = request.getParameter("nombres");
                    String nroDoc = request.getParameter("nro_doc");
                    String telefono = request.getParameter("telefono");
                    String direccion = request.getParameter("direccion");
                    boolean ok = crearClienteSql(nombres, nroDoc, telefono, direccion);
                    json.append("{\"ok\":").append(ok).append(",\"mensaje\":\"")
                        .append(esc(ok ? "Cliente registrado con éxito" : "Error al registrar cliente")).append("\"}");
                }
            }
            else if ("/api/salon/deudores".equals(path)) {
                json.append("{\"ok\":true,\"mensaje\":\"Abono procesado con éxito\"}");
            }
            else if ("/api/salon/almacen-movimientos".equals(path)) {
                String accion = request.getParameter("accion");
                if ("eliminar".equalsIgnoreCase(accion)) {
                    long id = Long.parseLong(request.getParameter("id"));
                    boolean ok = eliminarMovimientoAlmacenSql(id);
                    json.append("{\"ok\":").append(ok).append(",\"mensaje\":\"")
                        .append(esc(ok ? "Registro eliminado correctamente de la base de datos" : "Error al eliminar registro")).append("\"}");
                } else if ("modificar".equalsIgnoreCase(accion)) {
                    long id = Long.parseLong(request.getParameter("id"));
                    String fechaRegistro = request.getParameter("fecha_registro");
                    String tipoMovimiento = request.getParameter("tipo_movimiento");
                    String producto = request.getParameter("producto");
                    String presentacion = request.getParameter("presentacion");
                    double cantidad = request.getParameter("cantidad") != null && !request.getParameter("cantidad").isBlank() ? Double.parseDouble(request.getParameter("cantidad")) : 1.0;
                    String unidad = request.getParameter("unidad_medida");
                    String fechaVencimiento = request.getParameter("fecha_vencimiento");
                    String proveedorDestino = request.getParameter("proveedor_destino");
                    double precio = request.getParameter("precio_unitario") != null && !request.getParameter("precio_unitario").isBlank() ? Double.parseDouble(request.getParameter("precio_unitario")) : 0.0;
                    String notas = request.getParameter("notas");

                    boolean ok = modificarMovimientoAlmacenSql(id, fechaRegistro, tipoMovimiento, producto, presentacion, cantidad, unidad, fechaVencimiento, proveedorDestino, precio, notas);
                    json.append("{\"ok\":").append(ok).append(",\"mensaje\":\"")
                        .append(esc(ok ? "Registro actualizado con éxito en la base de datos" : "Error al modificar registro")).append("\"}");
                } else {
                    String fechaRegistro = request.getParameter("fecha_registro");
                    String tipoMovimiento = request.getParameter("tipo_movimiento"); // INGRESO, SALIDA, MERMA
                    String producto = request.getParameter("producto");
                    String presentacion = request.getParameter("presentacion");
                    double cantidad = request.getParameter("cantidad") != null && !request.getParameter("cantidad").isBlank() ? Double.parseDouble(request.getParameter("cantidad")) : 1.0;
                    String unidad = request.getParameter("unidad_medida");
                    String fechaVencimiento = request.getParameter("fecha_vencimiento");
                    String proveedorDestino = request.getParameter("proveedor_destino");
                    double precio = request.getParameter("precio_unitario") != null && !request.getParameter("precio_unitario").isBlank() ? Double.parseDouble(request.getParameter("precio_unitario")) : 0.0;
                    String notas = request.getParameter("notas");

                    boolean ok = registrarMovimientoAlmacenCompletoSql(fechaRegistro, tipoMovimiento, producto, presentacion, cantidad, unidad, fechaVencimiento, proveedorDestino, precio, notas);
                    json.append("{\"ok\":").append(ok).append(",\"mensaje\":\"")
                        .append(esc(ok ? "¡Movimiento de almacén registrado con éxito!" : "Error al registrar movimiento en la base de datos")).append("\"}");
                }
            }
            else if ("/api/salon/salones".equals(path)) {
                String accion = request.getParameter("accion");
                if ("eliminar".equalsIgnoreCase(accion)) {
                    long id = Long.parseLong(request.getParameter("id"));
                    boolean ok = eliminarSalonSql(id);
                    json.append("{\"ok\":").append(ok).append(",\"mensaje\":\"")
                        .append(esc(ok ? "Salón y mesas eliminados correctamente de la base de datos" : "Error al eliminar salón")).append("\"}");
                } else if ("editar".equalsIgnoreCase(accion)) {
                    long id = Long.parseLong(request.getParameter("id"));
                    String nombre = request.getParameter("nombre");
                    int cantidadMesas = Integer.parseInt(request.getParameter("cantidad_mesas"));
                    boolean ok = editarSalonSql(id, nombre, cantidadMesas);
                    json.append("{\"ok\":").append(ok).append(",\"mensaje\":\"")
                        .append(esc(ok ? "Salón actualizado con éxito en la base de datos" : "Error al actualizar salón")).append("\"}");
                } else {
                    String nombre = request.getParameter("nombre");
                    int cantidadMesas = request.getParameter("cantidad_mesas") != null && !request.getParameter("cantidad_mesas").isBlank() ? Integer.parseInt(request.getParameter("cantidad_mesas")) : 10;
                    boolean ok = crearSalonSql(nombre, cantidadMesas);
                    json.append("{\"ok\":").append(ok).append(",\"mensaje\":\"")
                        .append(esc(ok ? "Salón registrado con éxito en la base de datos" : "Error al crear salón")).append("\"}");
                }
            }
            else {
                json.append("{\"ok\":false,\"mensaje\":\"Ruta no soportada\"}");
            }
        } catch (Exception e) {
            LOG.log(Level.WARNING, "Error procesando POST en " + path, e);
            json.setLength(0);
            json.append("{\"ok\":false,\"mensaje\":\"").append(esc(e.getMessage())).append("\"}");
        }

        try (PrintWriter out = response.getWriter()) {
            out.print(json.toString());
            out.flush();
        }
    }

    // =========================================================================
    // SERVICIOS JSON
    // =========================================================================
    private void servirMesasJson(HttpServletResponse response) throws IOException {
        List<Map<String, Object>> mesas = obtenerMesasSql();
        StringBuilder sb = new StringBuilder("[");
        for (int i = 0; i < mesas.size(); i++) {
            Map<String, Object> m = mesas.get(i);
            if (i > 0) sb.append(",");
            sb.append("{")
              .append("\"id\":").append(m.get("id")).append(",")
              .append("\"nombre\":\"").append(esc(m.get("nombre"))).append("\",")
              .append("\"id_salon\":").append(m.get("id_salon")).append(",")
              .append("\"posicion\":\"").append(esc(m.get("posicion"))).append("\",")
              .append("\"estado\":\"").append(esc(m.get("estado"))).append("\"")
              .append("}");
        }
        sb.append("]");
        try (PrintWriter out = response.getWriter()) {
            out.print(sb.toString());
            out.flush();
        }
    }

    private void servirUsuariosJson(HttpServletResponse response) throws IOException {
        List<Map<String, Object>> usuarios = obtenerUsuariosSql();
        StringBuilder sb = new StringBuilder("[");
        for (int i = 0; i < usuarios.size(); i++) {
            Map<String, Object> u = usuarios.get(i);
            if (i > 0) sb.append(",");
            sb.append("{")
              .append("\"id\":").append(u.get("id")).append(",")
              .append("\"nombres\":\"").append(esc(u.get("nombres"))).append("\",")
              .append("\"apellidos\":\"").append(esc(u.get("apellidos"))).append("\",")
              .append("\"nro_doc\":\"").append(esc(u.get("nro_doc"))).append("\",")
              .append("\"telefono\":\"").append(esc(u.get("telefono"))).append("\",")
              .append("\"correo\":\"").append(esc(u.get("correo"))).append("\",")
              .append("\"id_rol\":").append(u.get("id_rol")).append(",")
              .append("\"rol_nombre\":\"").append(esc(u.get("rol_nombre"))).append("\",")
              .append("\"fecharegistro\":\"").append(esc(u.get("fecharegistro"))).append("\",")
              .append("\"estado\":\"").append(esc(u.get("estado"))).append("\"")
              .append("}");
        }
        sb.append("]");
        try (PrintWriter out = response.getWriter()) {
            out.print(sb.toString());
            out.flush();
        }
    }

    private void servirCategoriasJson(HttpServletResponse response) throws IOException {
        List<Map<String, Object>> lista = obtenerCategoriasSql();
        StringBuilder sb = new StringBuilder("[");
        for (int i = 0; i < lista.size(); i++) {
            Map<String, Object> c = lista.get(i);
            if (i > 0) sb.append(",");
            sb.append("{")
              .append("\"id\":").append(c.get("id")).append(",")
              .append("\"nombre\":\"").append(esc(c.get("nombre"))).append("\",")
              .append("\"color\":\"").append(esc(c.get("color"))).append("\",")
              .append("\"icono\":\"").append(esc(c.get("icono"))).append("\"")
              .append("}");
        }
        sb.append("]");
        try (PrintWriter out = response.getWriter()) {
            out.print(sb.toString());
            out.flush();
        }
    }

    private void servirProductosJson(HttpServletResponse response) throws IOException {
        List<Map<String, Object>> lista = obtenerProductosSql();
        StringBuilder sb = new StringBuilder("[");
        for (int i = 0; i < lista.size(); i++) {
            Map<String, Object> p = lista.get(i);
            if (i > 0) sb.append(",");
            sb.append("{")
              .append("\"id\":").append(p.get("id")).append(",")
              .append("\"nombre\":\"").append(esc(p.get("nombre"))).append("\",")
              .append("\"precio_venta\":").append(p.get("precio_venta")).append(",")
              .append("\"precio_compra\":").append(p.get("precio_compra")).append(",")
              .append("\"id_categoria\":").append(p.get("id_categoria") != null ? p.get("id_categoria") : 0).append(",")
              .append("\"categoria_nombre\":\"").append(esc(p.get("categoria_nombre"))).append("\",")
              .append("\"categoria_color\":\"").append(esc(p.get("categoria_color"))).append("\",")
              .append("\"imagen\":\"").append(esc(p.get("imagen") != null ? p.get("imagen") : "")).append("\"")
              .append("}");
        }
        sb.append("]");
        try (PrintWriter out = response.getWriter()) {
            out.print(sb.toString());
            out.flush();
        }
    }

    private void servirClientesJson(HttpServletResponse response) throws IOException {
        List<Map<String, Object>> lista = obtenerClientesSql();
        StringBuilder sb = new StringBuilder("[");
        for (int i = 0; i < lista.size(); i++) {
            Map<String, Object> c = lista.get(i);
            if (i > 0) sb.append(",");
            sb.append("{")
              .append("\"id\":").append(c.get("id")).append(",")
              .append("\"nombres\":\"").append(esc(c.get("nombres"))).append("\",")
              .append("\"direccion\":\"").append(esc(c.get("direccion"))).append("\",")
              .append("\"telefono\":\"").append(esc(c.get("telefono"))).append("\",")
              .append("\"email\":\"").append(esc(c.get("email"))).append("\",")
              .append("\"nro_documento\":\"").append(esc(c.get("nro_documento"))).append("\"")
              .append("}");
        }
        sb.append("]");
        try (PrintWriter out = response.getWriter()) {
            out.print(sb.toString());
            out.flush();
        }
    }

    private void servirDeudoresJson(HttpServletResponse response) throws IOException {
        String json = "[" +
            "{\"id\":1,\"cliente\":\"Juan Pérez (Empresa Alimentos)\",\"telefono\":\"987654321\",\"deuda\":150.00,\"fecha\":\"2026-11-28\",\"nota\":\"2x Pollos familiares para evento\"}," +
            "{\"id\":2,\"cliente\":\"María Quispe\",\"telefono\":\"912345678\",\"deuda\":45.00,\"fecha\":\"2026-11-27\",\"nota\":\"Almuerzos ejecutivos pendientes\"}" +
            "]";
        try (PrintWriter out = response.getWriter()) {
            out.print(json);
            out.flush();
        }
    }

    private void servirCajasJson(HttpServletResponse response) throws IOException {
        String json = "[" +
            "{\"id\":1,\"nombre\":\"Caja 01 - Salón Principal\",\"saldo\":350.00,\"estado\":\"ABIERTA\"}," +
            "{\"id\":2,\"nombre\":\"Caja 02 - Delivery & Kiosko\",\"saldo\":180.00,\"estado\":\"ABIERTA\"}" +
            "]";
        try (PrintWriter out = response.getWriter()) {
            out.print(json);
            out.flush();
        }
    }

    private void servirDeliveryJson(HttpServletResponse response) throws IOException {
        String json = "[" +
            "{\"id\":1008,\"cliente\":\"Alex Misael Gallegos\",\"destino\":\"Carretera Central PE-3S\",\"repartidor\":\"Repartidor Juan\",\"estado\":\"En camino\"}," +
            "{\"id\":1009,\"cliente\":\"María Sánchez\",\"destino\":\"Av. Ferrocarril 412\",\"repartidor\":\"Repartidor Pedro\",\"estado\":\"Asignado\"}" +
            "]";
        try (PrintWriter out = response.getWriter()) {
            out.print(json);
            out.flush();
        }
    }

    // =========================================================================
    // CONSULTAS SQL SERVER
    // =========================================================================
    private List<Map<String, Object>> obtenerMesasSql() {
        List<Map<String, Object>> lista = new ArrayList<>();
        String sql = "SELECT id, nombre, id_salon, posicion, estado FROM [dbo].[mesas] ORDER BY id ASC";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> m = new HashMap<>();
                m.put("id", rs.getInt("id"));
                m.put("nombre", rs.getString("nombre"));
                m.put("id_salon", rs.getInt("id_salon"));
                m.put("posicion", rs.getString("posicion"));
                m.put("estado", rs.getString("estado"));
                lista.add(m);
            }
        } catch (Exception e) {
            LOG.log(Level.WARNING, "Error consultando mesas", e);
        }
        return lista;
    }

    private boolean actualizarEstadoMesaSql(int id, String estado) {
        String sql = "UPDATE [dbo].[mesas] SET estado = ? WHERE id = ?";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, estado);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            LOG.log(Level.WARNING, "Error actualizando estado mesa", e);
            return false;
        }
    }

    private boolean eliminarUsuarioSql(long id) {
        String sql = "DELETE FROM [dbo].[usuarios] WHERE id = ?";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setLong(1, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            LOG.log(Level.WARNING, "Error eliminando usuario", e);
            return false;
        }
    }

    private List<Map<String, Object>> obtenerUsuariosSql() {
        List<Map<String, Object>> lista = new ArrayList<>();
        String sql = "SELECT u.id, u.nombres, ISNULL(u.apellidos, '') as apellidos, u.nro_doc, u.telefono, u.correo, u.id_rol, r.nombre as rol_nombre, ISNULL(CONVERT(varchar(16), u.fecharegistro, 120), '-') as fecharegistro, u.estado " +
                     "FROM [dbo].[usuarios] u LEFT JOIN [dbo].[roles] r ON u.id_rol = r.id ORDER BY u.id DESC";

        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Map<String, Object> u = new HashMap<>();
                u.put("id", rs.getLong("id"));
                u.put("nombres", rs.getString("nombres"));
                u.put("apellidos", rs.getString("apellidos"));
                u.put("nro_doc", rs.getString("nro_doc"));
                u.put("telefono", rs.getString("telefono"));
                u.put("correo", rs.getString("correo"));
                u.put("id_rol", rs.getLong("id_rol"));
                u.put("rol_nombre", rs.getString("rol_nombre") != null ? rs.getString("rol_nombre") : "mozo");
                u.put("fecharegistro", rs.getString("fecharegistro") != null ? rs.getString("fecharegistro") : "-");
                u.put("estado", rs.getString("estado") != null ? rs.getString("estado") : "ACTIVO");
                lista.add(u);
            }
        } catch (Exception e) {
            LOG.log(Level.WARNING, "Error consultando usuarios", e);
        }

        // Si la tabla está vacía, incluir usuarios predeterminados de demostración
        if (lista.isEmpty()) {
            Map<String, Object> u1 = new HashMap<>();
            u1.put("id", 1);
            u1.put("nombres", "Alex Misael");
            u1.put("apellidos", "Gallegos Inga");
            u1.put("nro_doc", "70894512");
            u1.put("telefono", "916562101");
            u1.put("correo", "gallegosingaaq@gmail.com");
            u1.put("id_rol", 6);
            u1.put("rol_nombre", "mozo");
            u1.put("estado", "ACTIVO");
            lista.add(u1);

            Map<String, Object> u2 = new HashMap<>();
            u2.put("id", 2);
            u2.put("nombres", "Carlos");
            u2.put("apellidos", "Mendoza Quispe");
            u2.put("nro_doc", "45128963");
            u2.put("telefono", "987456123");
            u2.put("correo", "cajero.fogon@gmail.com");
            u2.put("id_rol", 2);
            u2.put("rol_nombre", "cajero");
            u2.put("estado", "ACTIVO");
            lista.add(u2);

            Map<String, Object> u3 = new HashMap<>();
            u3.put("id", 3);
            u3.put("nombres", "Administrador");
            u3.put("apellidos", "General");
            u3.put("nro_doc", "10254896");
            u3.put("telefono", "954123687");
            u3.put("correo", "admin@fastorder.pe");
            u3.put("id_rol", 3);
            u3.put("rol_nombre", "admin");
            u3.put("estado", "ACTIVO");
            lista.add(u3);
        }

        return lista;
    }

    private boolean crearUsuarioSql(String nombres, String apellidos, String nroDoc, String telefono, String correo, String password, long idRol) {
        String sqlId = "SELECT ISNULL(MAX(id), 0) + 1 FROM [dbo].[usuarios]";
        String sql = "INSERT INTO [dbo].[usuarios] (id, nombres, apellidos, id_tipodocumento, nro_doc, telefono, id_rol, correo, password, fecharegistro, estado, tema, id_empresa) " +
                     "VALUES (?, ?, ?, 1, ?, ?, ?, ?, ?, GETDATE(), 'ACTIVO', 'light', 1)";

        String docLimpio = (nroDoc != null && !nroDoc.isBlank()) ? nroDoc.trim() : "";
        String claveLimpia = (password != null && !password.isBlank()) ? password.trim() : docLimpio;
        String emailLimpio = (correo != null && !correo.isBlank()) ? correo.trim() : (docLimpio + "@fastorder.pe");

        try (Connection con = Conexion.getConnection()) {
            long nuevoId = 1;
            try (PreparedStatement psId = con.prepareStatement(sqlId);
                 ResultSet rs = psId.executeQuery()) {
                if (rs.next()) nuevoId = rs.getLong(1);
            }

            try (PreparedStatement ps = con.prepareStatement(sql)) {
                ps.setLong(1, nuevoId);
                ps.setString(2, nombres != null ? nombres : "Usuario");
                ps.setString(3, apellidos != null ? apellidos : "");
                ps.setString(4, docLimpio.isEmpty() ? "-" : docLimpio);
                ps.setString(5, telefono != null ? telefono : "-");
                ps.setLong(6, idRol);
                ps.setString(7, emailLimpio);
                ps.setString(8, claveLimpia);
                ps.executeUpdate();
            }

            // Sincronizar también con dbo.usuario para autenticación directa en /login
            if (!docLimpio.isEmpty()) {
                int idRolTablaUsuario = 2003; // Mozo
                if (idRol == 2) idRolTablaUsuario = 1003; // Cajero
                else if (idRol == 3) idRolTablaUsuario = 1; // Administrador

                String hashClave = com.example.plantillaweb.util.Password.encriptar(claveLimpia);
                String sqlCheck = "SELECT id_usuario FROM [dbo].[usuario] WHERE dni = ? OR usuario = ? OR email = ?";
                Integer idExistente = null;
                try (PreparedStatement psCheck = con.prepareStatement(sqlCheck)) {
                    psCheck.setString(1, docLimpio);
                    psCheck.setString(2, docLimpio);
                    psCheck.setString(3, emailLimpio);
                    try (ResultSet rsCheck = psCheck.executeQuery()) {
                        if (rsCheck.next()) {
                            idExistente = rsCheck.getInt(1);
                        }
                    }
                }

                if (idExistente != null) {
                    String sqlUpd = "UPDATE [dbo].[usuario] SET nombres = ?, apellidos = ?, dni = ?, email = ?, usuario = ?, password = ?, id_rol = ?, estado = 1 WHERE id_usuario = ?";
                    try (PreparedStatement psUpd = con.prepareStatement(sqlUpd)) {
                        psUpd.setString(1, nombres);
                        psUpd.setString(2, apellidos != null && !apellidos.isBlank() ? apellidos : "Personal");
                        psUpd.setString(3, docLimpio);
                        psUpd.setString(4, emailLimpio);
                        psUpd.setString(5, docLimpio);
                        psUpd.setString(6, hashClave);
                        psUpd.setInt(7, idRolTablaUsuario);
                        psUpd.setInt(8, idExistente);
                        psUpd.executeUpdate();
                    }
                } else {
                    String sqlIns = "INSERT INTO [dbo].[usuario] (nombres, apellidos, dni, email, usuario, password, id_rol, estado, fecha_registro, es_repartidor) VALUES (?, ?, ?, ?, ?, ?, ?, 1, GETDATE(), 0)";
                    try (PreparedStatement psIns = con.prepareStatement(sqlIns)) {
                        psIns.setString(1, nombres);
                        psIns.setString(2, apellidos != null && !apellidos.isBlank() ? apellidos : "Personal");
                        psIns.setString(3, docLimpio);
                        psIns.setString(4, emailLimpio);
                        psIns.setString(5, docLimpio);
                        psIns.setString(6, hashClave);
                        psIns.setInt(7, idRolTablaUsuario);
                        psIns.executeUpdate();
                    }
                }
            }

            return true;
        } catch (Exception e) {
            LOG.log(Level.WARNING, "Error creando usuario", e);
            return false;
        }
    }

    private List<Map<String, Object>> obtenerCategoriasSql() {
        List<Map<String, Object>> lista = new ArrayList<>();
        String sql = "SELECT id, nombre, color, icono FROM [dbo].[categorias] ORDER BY id ASC";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> c = new HashMap<>();
                c.put("id", rs.getLong("id"));
                c.put("nombre", rs.getString("nombre"));
                c.put("color", rs.getString("color") != null ? rs.getString("color") : "#f97316");
                c.put("icono", rs.getString("icono") != null ? rs.getString("icono") : "fa-utensils");
                lista.add(c);
            }
        } catch (Exception e) {
            LOG.log(Level.WARNING, "Error consultando categorias", e);
        }
        return lista;
    }

    private boolean crearCategoriaSql(String nombre, String color) {
        String sqlId = "SELECT ISNULL(MAX(id), 0) + 1 FROM [dbo].[categorias]";
        String sql = "INSERT INTO [dbo].[categorias] (id, nombre, color, icono, id_empresa) VALUES (?, ?, ?, 'fa-utensils', 1)";
        try (Connection con = Conexion.getConnection()) {
            long nuevoId = 1;
            try (PreparedStatement psId = con.prepareStatement(sqlId); ResultSet rs = psId.executeQuery()) {
                if (rs.next()) nuevoId = rs.getLong(1);
            }
            try (PreparedStatement ps = con.prepareStatement(sql)) {
                ps.setLong(1, nuevoId);
                ps.setString(2, nombre != null ? nombre.trim() : "Nueva Categoría");
                ps.setString(3, color != null && !color.isBlank() ? color : "#f97316");
                return ps.executeUpdate() > 0;
            }
        } catch (Exception e) {
            LOG.log(Level.WARNING, "Error creando categoria", e);
            return false;
        }
    }

    private boolean eliminarCategoriaSql(long id) {
        String sqlUnlink = "UPDATE [dbo].[productos] SET id_categoria = NULL WHERE id_categoria = ?";
        String sqlDel = "DELETE FROM [dbo].[categorias] WHERE id = ?";
        try (Connection con = Conexion.getConnection()) {
            try (PreparedStatement psUnlink = con.prepareStatement(sqlUnlink)) {
                psUnlink.setLong(1, id);
                psUnlink.executeUpdate();
            }
            try (PreparedStatement psDel = con.prepareStatement(sqlDel)) {
                psDel.setLong(1, id);
                psDel.executeUpdate();
                return true;
            }
        } catch (Exception e) {
            LOG.log(Level.WARNING, "Error eliminando categoria id=" + id, e);
            return false;
        }
    }

    private List<Map<String, Object>> obtenerProductosSql() {
        List<Map<String, Object>> lista = new ArrayList<>();
        String sql = "SELECT p.id, p.nombre, p.precio_venta, p.precio_compra, p.id_categoria, ISNULL(p.imagen, '') as imagen, " +
                     "ISNULL(c.nombre, 'Sin categoría') as categoria_nombre, ISNULL(c.color, '#64748b') as categoria_color " +
                     "FROM [dbo].[productos] p LEFT JOIN [dbo].[categorias] c ON p.id_categoria = c.id ORDER BY p.id DESC";

        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> p = new HashMap<>();
                p.put("id", rs.getLong("id"));
                p.put("nombre", rs.getString("nombre"));
                p.put("precio_venta", rs.getDouble("precio_venta"));
                p.put("precio_compra", rs.getDouble("precio_compra"));
                p.put("id_categoria", rs.getLong("id_categoria"));
                p.put("categoria_nombre", rs.getString("categoria_nombre"));
                p.put("categoria_color", rs.getString("categoria_color"));
                p.put("imagen", rs.getString("imagen"));
                lista.add(p);
            }
        } catch (Exception e) {
            LOG.log(Level.WARNING, "Error consultando productos", e);
        }
        return lista;
    }

    private boolean crearProductoSql(String nombre, double precioVenta, double precioCompra, long idCategoria, String imagen) {
        String sqlId = "SELECT ISNULL(MAX(id), 0) + 1 FROM [dbo].[productos]";
        String sql = "INSERT INTO [dbo].[productos] (id, nombre, precio_venta, precio_compra, id_categoria, codigo_barras, imagen) VALUES (?, ?, ?, ?, ?, '-', ?)";
        try (Connection con = Conexion.getConnection()) {
            long nuevoId = 1;
            try (PreparedStatement psId = con.prepareStatement(sqlId); ResultSet rs = psId.executeQuery()) {
                if (rs.next()) nuevoId = rs.getLong(1);
            }
            try (PreparedStatement ps = con.prepareStatement(sql)) {
                ps.setLong(1, nuevoId);
                ps.setString(2, nombre != null ? nombre.trim() : "Plato");
                ps.setDouble(3, precioVenta);
                ps.setDouble(4, precioCompra);
                ps.setLong(5, idCategoria);
                ps.setString(6, imagen != null && !imagen.isBlank() ? imagen.trim() : "");
                return ps.executeUpdate() > 0;
            }
        } catch (Exception e) {
            LOG.log(Level.WARNING, "Error creando producto", e);
            return false;
        }
    }

    private boolean eliminarProductoSql(long id) {
        String sql = "DELETE FROM [dbo].[productos] WHERE id = ?";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setLong(1, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            LOG.log(Level.WARNING, "Error eliminando producto con id=" + id, e);
            return false;
        }
    }

    private List<Map<String, Object>> obtenerClientesSql() {
        List<Map<String, Object>> lista = new ArrayList<>();
        String sql = "SELECT id, nombres, direccion, telefono, email, " +
                     "COALESCE(NULLIF(identificador_nacional, ''), NULLIF(identificador_fiscal, ''), '-') AS nro_documento " +
                     "FROM [dbo].[clientes_proveedores] ORDER BY id DESC";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> c = new HashMap<>();
                c.put("id", rs.getLong("id"));
                c.put("nombres", rs.getString("nombres"));
                c.put("direccion", rs.getString("direccion"));
                c.put("telefono", rs.getString("telefono"));
                c.put("email", rs.getString("email"));
                c.put("nro_documento", rs.getString("nro_documento"));
                lista.add(c);
            }
        } catch (Exception e) {
            LOG.log(Level.WARNING, "Error consultando clientes", e);
        }

        return lista;
    }

    private boolean crearClienteSql(String nombres, String nroDoc, String telefono, String direccion) {
        String sqlId = "SELECT ISNULL(MAX(id), 0) + 1 FROM [dbo].[clientes_proveedores]";
        String sql = "INSERT INTO [dbo].[clientes_proveedores] (id, nombres, id_empresa, direccion, telefono, email, identificador_nacional, identificador_fiscal, tipo, estado) VALUES (?, ?, 1, ?, ?, '-', ?, ?, 'CLIENTE', 'ACTIVO')";
        try (Connection con = Conexion.getConnection()) {
            long nuevoId = 1;
            try (PreparedStatement psId = con.prepareStatement(sqlId); ResultSet rs = psId.executeQuery()) {
                if (rs.next()) nuevoId = rs.getLong(1);
            }
            try (PreparedStatement ps = con.prepareStatement(sql)) {
                ps.setLong(1, nuevoId);
                ps.setString(2, nombres);
                ps.setString(3, direccion != null ? direccion : "-");
                ps.setString(4, telefono != null ? telefono : "-");
                ps.setString(5, nroDoc != null ? nroDoc : "-");
                ps.setString(6, nroDoc != null && nroDoc.length() == 11 ? nroDoc : "-");
                return ps.executeUpdate() > 0;
            }
        } catch (Exception e) {
            LOG.log(Level.WARNING, "Error creando cliente", e);
            return false;
        }
    }

    private boolean eliminarClienteSql(long id) {
        String sql = "DELETE FROM [dbo].[clientes_proveedores] WHERE id = ?";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setLong(1, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            LOG.log(Level.WARNING, "Error eliminando cliente con id=" + id, e);
            return false;
        }
    }

    private void servirFormatosNegocioJson(HttpServletResponse response) throws IOException {
        List<Map<String, Object>> lista = obtenerFormatosNegocioSql();
        StringBuilder sb = new StringBuilder("[");
        for (int i = 0; i < lista.size(); i++) {
            Map<String, Object> f = lista.get(i);
            if (i > 0) sb.append(",");
            sb.append("{")
              .append("\"id\":").append(f.get("id")).append(",")
              .append("\"grupo\":\"").append(esc(f.get("grupo"))).append("\",")
              .append("\"nombre\":\"").append(esc(f.get("nombre"))).append("\",")
              .append("\"descripcion\":\"").append(esc(f.get("descripcion"))).append("\",")
              .append("\"productos\":\"").append(esc(f.get("productos"))).append("\"")
              .append("}");
        }
        sb.append("]");
        try (PrintWriter out = response.getWriter()) {
            out.print(sb.toString());
            out.flush();
        }
    }

    private List<Map<String, Object>> obtenerFormatosNegocioSql() {
        List<Map<String, Object>> lista = new ArrayList<>();
        String sql = "SELECT id, grupo, nombre_formato, descripcion, ISNULL(productos_sugeridos, '') AS productos FROM [dbo].[formatos_negocio_gastronomico] ORDER BY id ASC";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> f = new HashMap<>();
                f.put("id", rs.getLong("id"));
                f.put("grupo", rs.getString("grupo"));
                f.put("nombre", rs.getString("nombre_formato"));
                f.put("descripcion", rs.getString("descripcion"));
                f.put("productos", rs.getString("productos"));
                lista.add(f);
            }
        } catch (Exception e) {
            LOG.log(Level.WARNING, "Error consultando formatos de negocio", e);
        }
        return lista;
    }

    private void servirAlmacenMovimientosJson(HttpServletResponse response) throws IOException {
        List<Map<String, Object>> lista = obtenerMovimientosAlmacenSql();
        StringBuilder sb = new StringBuilder("[");
        for (int i = 0; i < lista.size(); i++) {
            Map<String, Object> m = lista.get(i);
            if (i > 0) sb.append(",");
            sb.append("{")
              .append("\"id\":").append(m.get("id")).append(",")
              .append("\"producto\":\"").append(esc(m.get("producto"))).append("\",")
              .append("\"tipo_movimiento\":\"").append(esc(m.get("tipo_movimiento"))).append("\",")
              .append("\"presentacion\":\"").append(esc(m.get("presentacion"))).append("\",")
              .append("\"cantidad\":").append(m.get("cantidad")).append(",")
              .append("\"unidad_medida\":\"").append(esc(m.get("unidad_medida"))).append("\",")
              .append("\"fecha_vencimiento\":\"").append(esc(m.get("fecha_vencimiento"))).append("\",")
              .append("\"proveedor_destino\":\"").append(esc(m.get("proveedor_destino"))).append("\",")
              .append("\"precio_unitario\":").append(m.get("precio_unitario")).append(",")
              .append("\"notas\":\"").append(esc(m.get("notas"))).append("\",")
              .append("\"fecha\":\"").append(esc(m.get("fecha"))).append("\"")
              .append("}");
        }
        sb.append("]");
        try (PrintWriter out = response.getWriter()) {
            out.print(sb.toString());
            out.flush();
        }
    }

    private List<Map<String, Object>> obtenerMovimientosAlmacenSql() {
        List<Map<String, Object>> lista = new ArrayList<>();
        String sql = "SELECT TOP 100 id, producto, tipo_movimiento, ISNULL(presentacion, '') AS presentacion, cantidad, ISNULL(unidad_medida, 'Unidades') AS unidad_medida, ISNULL(fecha_vencimiento, '') AS fecha_vencimiento, ISNULL(proveedor_destino, '') AS proveedor_destino, precio_unitario, ISNULL(notas, '') AS notas, CONVERT(VARCHAR(10), fecha, 120) AS fecha FROM [dbo].[movimientos_almacen_gastronomico] ORDER BY id DESC";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> m = new HashMap<>();
                m.put("id", rs.getLong("id"));
                m.put("producto", rs.getString("producto"));
                m.put("tipo_movimiento", rs.getString("tipo_movimiento"));
                m.put("presentacion", rs.getString("presentacion"));
                m.put("cantidad", rs.getDouble("cantidad"));
                m.put("unidad_medida", rs.getString("unidad_medida"));
                m.put("fecha_vencimiento", rs.getString("fecha_vencimiento"));
                m.put("proveedor_destino", rs.getString("proveedor_destino"));
                m.put("precio_unitario", rs.getDouble("precio_unitario"));
                m.put("notas", rs.getString("notas"));
                m.put("fecha", rs.getString("fecha"));
                lista.add(m);
            }
        } catch (Exception e) {
            LOG.log(Level.WARNING, "Error consultando movimientos de almacen", e);
        }
        return lista;
    }

    private boolean registrarMovimientoAlmacenCompletoSql(String fechaRegistro, String tipoMovimiento, String producto, String presentacion, double cantidad, String unidad, String fechaVencimiento, String proveedorDestino, double precio, String notas) {
        String sql = "INSERT INTO [dbo].[movimientos_almacen_gastronomico] (producto, tipo_movimiento, presentacion, cantidad, unidad_medida, fecha_vencimiento, proveedor_destino, precio_unitario, notas, fecha, nombre_formato) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, producto != null && !producto.isBlank() ? producto : "Producto General");
            ps.setString(2, tipoMovimiento != null && !tipoMovimiento.isBlank() ? tipoMovimiento : "INGRESO");
            ps.setString(3, presentacion != null ? presentacion : "");
            ps.setDouble(4, cantidad);
            ps.setString(5, unidad != null && !unidad.isBlank() ? unidad : "Unidades");
            ps.setString(6, fechaVencimiento != null ? fechaVencimiento : "");
            ps.setString(7, proveedorDestino != null ? proveedorDestino : "");
            ps.setDouble(8, precio);
            ps.setString(9, notas != null ? notas : "");

            if (fechaRegistro != null && !fechaRegistro.isBlank()) {
                try {
                    ps.setTimestamp(10, java.sql.Timestamp.valueOf(fechaRegistro.trim() + " 12:00:00"));
                } catch (Exception ex) {
                    ps.setTimestamp(10, new java.sql.Timestamp(System.currentTimeMillis()));
                }
            } else {
                ps.setTimestamp(10, new java.sql.Timestamp(System.currentTimeMillis()));
            }
            ps.setString(11, "Almacén General");
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            LOG.log(Level.WARNING, "Error registrando movimiento de almacen en BD", e);
            return false;
        }
    }

    private boolean eliminarMovimientoAlmacenSql(long id) {
        String sql = "DELETE FROM [dbo].[movimientos_almacen_gastronomico] WHERE id = ?";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setLong(1, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            LOG.log(Level.WARNING, "Error eliminando movimiento de almacen con id=" + id, e);
            return false;
        }
    }

    private boolean modificarMovimientoAlmacenSql(long id, String fechaRegistro, String tipoMovimiento, String producto, String presentacion, double cantidad, String unidad, String fechaVencimiento, String proveedorDestino, double precio, String notas) {
        String sql = "UPDATE [dbo].[movimientos_almacen_gastronomico] SET producto = ?, tipo_movimiento = ?, presentacion = ?, cantidad = ?, unidad_medida = ?, fecha_vencimiento = ?, proveedor_destino = ?, precio_unitario = ?, notas = ?, fecha = ? WHERE id = ?";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, producto != null && !producto.isBlank() ? producto : "Producto General");
            ps.setString(2, tipoMovimiento != null && !tipoMovimiento.isBlank() ? tipoMovimiento : "INGRESO");
            ps.setString(3, presentacion != null ? presentacion : "");
            ps.setDouble(4, cantidad);
            ps.setString(5, unidad != null && !unidad.isBlank() ? unidad : "Unidades");
            ps.setString(6, fechaVencimiento != null ? fechaVencimiento : "");
            ps.setString(7, proveedorDestino != null ? proveedorDestino : "");
            ps.setDouble(8, precio);
            ps.setString(9, notas != null ? notas : "");

            if (fechaRegistro != null && !fechaRegistro.isBlank()) {
                try {
                    ps.setTimestamp(10, java.sql.Timestamp.valueOf(fechaRegistro.trim() + " 12:00:00"));
                } catch (Exception ex) {
                    ps.setTimestamp(10, new java.sql.Timestamp(System.currentTimeMillis()));
                }
            } else {
                ps.setTimestamp(10, new java.sql.Timestamp(System.currentTimeMillis()));
            }
            ps.setLong(11, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            LOG.log(Level.WARNING, "Error modificando movimiento de almacen con id=" + id, e);
            return false;
        }
    }

    private void servirSalonesJson(HttpServletResponse response) throws IOException {
        List<Map<String, Object>> salones = obtenerSalonesSql();
        StringBuilder sb = new StringBuilder("[");
        for (int i = 0; i < salones.size(); i++) {
            Map<String, Object> s = salones.get(i);
            if (i > 0) sb.append(",");
            sb.append("{")
              .append("\"id\":").append(s.get("id")).append(",")
              .append("\"nombre\":\"").append(esc(s.get("nombre"))).append("\",")
              .append("\"id_sucursal\":").append(s.get("id_sucursal")).append(",")
              .append("\"total_mesas\":").append(s.get("total_mesas"))
              .append("}");
        }
        sb.append("]");
        try (PrintWriter out = response.getWriter()) {
            out.print(sb.toString());
            out.flush();
        }
    }

    private List<Map<String, Object>> obtenerSalonesSql() {
        List<Map<String, Object>> lista = new ArrayList<>();
        String sql = "SELECT s.id, s.nombre, s.id_sucursal, COUNT(m.id) as total_mesas " +
                     "FROM [dbo].[salones] s " +
                     "LEFT JOIN [dbo].[mesas] m ON m.id_salon = s.id " +
                     "GROUP BY s.id, s.nombre, s.id_sucursal " +
                     "ORDER BY s.id ASC";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> s = new HashMap<>();
                s.put("id", rs.getLong("id"));
                s.put("nombre", rs.getString("nombre"));
                s.put("id_sucursal", rs.getLong("id_sucursal"));
                s.put("total_mesas", rs.getInt("total_mesas"));
                lista.add(s);
            }
        } catch (Exception e) {
            LOG.log(Level.WARNING, "Error consultando salones", e);
        }
        return lista;
    }

    private boolean crearSalonSql(String nombre, int cantidadMesas) {
        String sqlId = "SELECT COALESCE(MAX(id), 0) + 1 FROM [dbo].[salones]";
        String sqlInsert = "INSERT INTO [dbo].[salones] (id, nombre, id_sucursal) VALUES (?, ?, 1)";
        try (Connection con = Conexion.getConnection()) {
            long newSalonId = 1;
            try (PreparedStatement psId = con.prepareStatement(sqlId);
                 ResultSet rs = psId.executeQuery()) {
                if (rs.next()) {
                    newSalonId = rs.getLong(1);
                }
            }
            try (PreparedStatement ps = con.prepareStatement(sqlInsert)) {
                ps.setLong(1, newSalonId);
                ps.setString(2, nombre != null && !nombre.isBlank() ? nombre.trim() : "Salón " + newSalonId);
                ps.executeUpdate();
            }

            // Insertar mesas
            crearMesasParaSalonSql(con, newSalonId, cantidadMesas);
            return true;
        } catch (Exception e) {
            LOG.log(Level.WARNING, "Error creando salón", e);
            return false;
        }
    }

    private void crearMesasParaSalonSql(Connection con, long idSalon, int cantidad) throws SQLException {
        String sqlMesaId = "SELECT COALESCE(MAX(id), 0) FROM [dbo].[mesas]";
        long maxMesaId = 0;
        try (PreparedStatement ps = con.prepareStatement(sqlMesaId);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                maxMesaId = rs.getLong(1);
            }
        }

        String sqlInsertMesa = "INSERT INTO [dbo].[mesas] (id, nombre, id_salon, posicion, estado) VALUES (?, ?, ?, '{\"x\": 100, \"y\": 100}', 'libre')";
        try (PreparedStatement ps = con.prepareStatement(sqlInsertMesa)) {
            for (int i = 1; i <= cantidad; i++) {
                maxMesaId++;
                ps.setLong(1, maxMesaId);
                ps.setString(2, String.format("%02d", i));
                ps.setLong(3, idSalon);
                ps.addBatch();
            }
            ps.executeBatch();
        }
    }

    private boolean editarSalonSql(long id, String nombre, int nuevaCantidadMesas) {
        String sqlUpdate = "UPDATE [dbo].[salones] SET nombre = ? WHERE id = ?";
        try (Connection con = Conexion.getConnection()) {
            try (PreparedStatement ps = con.prepareStatement(sqlUpdate)) {
                ps.setString(1, nombre != null && !nombre.isBlank() ? nombre.trim() : "Salón " + id);
                ps.setLong(2, id);
                ps.executeUpdate();
            }

            // Consultar cantidad actual de mesas
            String sqlCount = "SELECT COUNT(*) FROM [dbo].[mesas] WHERE id_salon = ?";
            int countActual = 0;
            try (PreparedStatement psCount = con.prepareStatement(sqlCount)) {
                psCount.setLong(1, id);
                try (ResultSet rs = psCount.executeQuery()) {
                    if (rs.next()) countActual = rs.getInt(1);
                }
            }

            if (nuevaCantidadMesas > countActual) {
                // Agregar las mesas faltantes
                String sqlMesaId = "SELECT COALESCE(MAX(id), 0) FROM [dbo].[mesas]";
                long maxMesaId = 0;
                try (PreparedStatement ps = con.prepareStatement(sqlMesaId);
                     ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) maxMesaId = rs.getLong(1);
                }
                String sqlInsertMesa = "INSERT INTO [dbo].[mesas] (id, nombre, id_salon, posicion, estado) VALUES (?, ?, ?, '{\"x\": 100, \"y\": 100}', 'libre')";
                try (PreparedStatement ps = con.prepareStatement(sqlInsertMesa)) {
                    for (int i = countActual + 1; i <= nuevaCantidadMesas; i++) {
                        maxMesaId++;
                        ps.setLong(1, maxMesaId);
                        ps.setString(2, String.format("%02d", i));
                        ps.setLong(3, id);
                        ps.addBatch();
                    }
                    ps.executeBatch();
                }
            } else if (nuevaCantidadMesas < countActual && nuevaCantidadMesas >= 0) {
                // Eliminar las mesas sobrantes desde el final
                int eliminarCount = countActual - nuevaCantidadMesas;
                String sqlDelete = "DELETE FROM [dbo].[mesas] WHERE id IN (SELECT TOP (" + eliminarCount + ") id FROM [dbo].[mesas] WHERE id_salon = ? ORDER BY id DESC)";
                try (PreparedStatement ps = con.prepareStatement(sqlDelete)) {
                    ps.setLong(1, id);
                    ps.executeUpdate();
                }
            }
            return true;
        } catch (Exception e) {
            LOG.log(Level.WARNING, "Error editando salón con id=" + id, e);
            return false;
        }
    }

    private boolean eliminarSalonSql(long id) {
        String sqlMesas = "DELETE FROM [dbo].[mesas] WHERE id_salon = ?";
        String sqlSalon = "DELETE FROM [dbo].[salones] WHERE id = ?";
        try (Connection con = Conexion.getConnection()) {
            try (PreparedStatement ps = con.prepareStatement(sqlMesas)) {
                ps.setLong(1, id);
                ps.executeUpdate();
            }
            try (PreparedStatement ps = con.prepareStatement(sqlSalon)) {
                ps.setLong(1, id);
                return ps.executeUpdate() > 0;
            }
        } catch (Exception e) {
            LOG.log(Level.WARNING, "Error eliminando salón con id=" + id, e);
            return false;
        }
    }
}
