package com.example.plantillaweb.controller;

import com.example.plantillaweb.dao.PedidoDAO;
import com.example.plantillaweb.dao.ProductoDAO;
import com.example.plantillaweb.model.Pedido;
import com.example.plantillaweb.model.Producto;
import com.example.plantillaweb.model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.util.List;

/**
 * Controlador para la carta y checkout de clientes (Fastorder).
 */
@WebServlet(name = "clienteServlet", value = {"/cliente", "/cliente/*"})
public class ClienteServlet extends HttpServlet {

    private final PedidoDAO pedidoDAO = new PedidoDAO();
    private final ProductoDAO productoDAO = new ProductoDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            List<Producto> productos = productoDAO.listarActivos();
            request.setAttribute("productosCarta", productos);
        } catch (SQLException e) {
            request.setAttribute("errorCarta", e.getMessage());
        }
        request.getRequestDispatcher("/WEB-INF/views/cliente/index.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json;charset=UTF-8");

        HttpSession session = request.getSession(false);
        Usuario usuario = session != null ? (Usuario) session.getAttribute("usuario") : null;

        String accion = request.getParameter("accion");
        if (accion == null || accion.isBlank()) {
            accion = "crearPedido";
        }

        try (PrintWriter out = response.getWriter()) {
            if ("crearPedido".equalsIgnoreCase(accion)) {
                String clienteNombre = request.getParameter("cliente");
                if (clienteNombre == null || clienteNombre.isBlank()) {
                    clienteNombre = (usuario != null && usuario.getNombreCompleto() != null && !usuario.getNombreCompleto().isBlank())
                            ? usuario.getNombreCompleto()
                            : "Cliente Web";
                }

                String telefono = request.getParameter("telefono");
                String ubicacion = request.getParameter("ubicacion");
                if (ubicacion == null || ubicacion.isBlank()) {
                    ubicacion = "Entrega coordinada por GPS";
                }

                Double latitud = null;
                Double longitud = null;
                try {
                    String latStr = request.getParameter("latitud");
                    String lngStr = request.getParameter("longitud");
                    if (latStr != null && !latStr.isBlank()) latitud = Double.parseDouble(latStr);
                    if (lngStr != null && !lngStr.isBlank()) longitud = Double.parseDouble(lngStr);
                } catch (NumberFormatException ignored) {}

                String productosResumen = request.getParameter("productos");
                if (productosResumen == null || productosResumen.isBlank()) {
                    productosResumen = "1x Combo Pollo Broaster Familiar";
                }

                String nota = request.getParameter("nota");
                String totalStr = request.getParameter("total");
                BigDecimal total = BigDecimal.ZERO;
                if (totalStr != null && !totalStr.isBlank()) {
                    try {
                        total = new BigDecimal(totalStr.replaceAll("[^0-9.]", ""));
                    } catch (Exception ignored) {}
                }

                String metodoPago = request.getParameter("metodoPago");
                if (metodoPago == null || metodoPago.isBlank()) {
                    metodoPago = "Yape";
                }

                String estadoPago = request.getParameter("estadoPago");
                if (estadoPago == null || estadoPago.isBlank()) {
                    estadoPago = metodoPago.toLowerCase().contains("entrega") ? "Pendiente" : "Pagado";
                }

                String comprobante = request.getParameter("comprobante");
                if (comprobante == null) {
                    comprobante = "";
                }

                Pedido pedido = new Pedido();
                pedido.setCliente(clienteNombre);
                pedido.setTelefono(telefono != null ? telefono : "");
                pedido.setUbicacion(ubicacion);
                pedido.setLatitud(latitud);
                pedido.setLongitud(longitud);
                pedido.setProductosResumen(productosResumen);
                pedido.setNota(nota != null ? nota : "");
                pedido.setTotal(total);
                pedido.setMetodoPago(metodoPago != null ? metodoPago : "Stripe");
                pedido.setEstadoPago(estadoPago != null ? estadoPago : "Pagado");
                
                // Si el método es Stripe (pago online confirmado con tarjeta)
                // pasa directo a 'espera' (comandas de Cocina) sin requerir validación manual de comprobante del cajero
                if ("Stripe".equalsIgnoreCase(metodoPago) || "Pagado".equalsIgnoreCase(estadoPago)) {
                    pedido.setEstado("espera"); // Directo a cocina
                } else {
                    pedido.setEstado("pago_pendiente");
                }
                
                pedido.setTiempoEstimado("20 min");
                pedido.setComprobante(comprobante);

                int idGenerado = pedidoDAO.insertar(pedido);
                if (idGenerado > 0) {
                    out.print("{\"ok\":true,\"id\":" + idGenerado + ",\"numero\":\"" + pedido.getNumero() + "\"}");
                } else {
                    response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                    out.print("{\"ok\":false,\"mensaje\":\"No se pudo registrar el pedido\"}");
                }
            } else {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                out.print("{\"ok\":false,\"mensaje\":\"Acción no soportada\"}");
            }
        } catch (SQLException e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            try (PrintWriter out = response.getWriter()) {
                out.print("{\"ok\":false,\"mensaje\":\"Error en base de datos: " + e.getMessage().replace("\"", "'") + "\"}");
            }
        }
    }
}
