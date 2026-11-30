package com.example.plantillaweb.controller;

import com.example.plantillaweb.dao.ProductoDAO;
import com.example.plantillaweb.model.Producto;
import com.example.plantillaweb.security.FileSecurityValidator;
import com.example.plantillaweb.util.Flash;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import java.io.IOException;
import java.io.InputStream;
import java.math.BigDecimal;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.sql.SQLException;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.UUID;
import java.util.logging.Level;
import java.util.logging.Logger;

/** Lista y mantiene los productos activos del inventario con subida de imágenes de hasta 150MB. */
@WebServlet(name = "productoServlet", value = "/productos")
@MultipartConfig(
        maxFileSize = 150 * 1024 * 1024,      // 150 MB por archivo
        maxRequestSize = 160 * 1024 * 1024,   // 160 MB tamaño total del request
        fileSizeThreshold = 5 * 1024 * 1024   // >5MB escribe a disco temporal
)
public class ProductoServlet extends HttpServlet {

    private static final Logger LOG = Logger.getLogger(ProductoServlet.class.getName());
    private static final Map<String, String> TIPOS_IMAGEN = Map.of(
            "image/jpeg", ".jpg",
            "image/png", ".png",
            "image/webp", ".webp",
            "image/gif", ".gif"
    );
    private final ProductoDAO productoDAO = new ProductoDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            mostrarLista(request, response, new Producto(), false);
        } catch (SQLException e) {
            LOG.log(Level.SEVERE, "Error consultando productos", e);
            Flash.error(request, "No se pudo cargar la información de productos.");
            response.sendRedirect(request.getContextPath() + "/dashboard");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String accion = request.getParameter("accion");
        try {
            if ("guardar".equals(accion)) {
                guardar(request, response);
            } else if ("eliminar".equals(accion)) {
                eliminar(request, response);
            } else if ("restaurar".equals(accion)) {
                restaurar(request, response);
            } else if ("eliminar_permanente".equals(accion)) {
                eliminarPermanente(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/productos");
            }
        } catch (SQLException e) {
            LOG.log(Level.SEVERE, "Error guardando el producto", e);
            if (e.getErrorCode() == 2601 || e.getErrorCode() == 2627) {
                Flash.error(request, "Ya existe un producto activo con ese código.");
            } else {
                Flash.error(request, "Ocurrió un error al guardar los datos del producto.");
            }
            response.sendRedirect(request.getContextPath() + "/productos");
        }
    }

    private void mostrarLista(HttpServletRequest request, HttpServletResponse response, Producto producto,
            boolean abrirModal) throws SQLException, ServletException, IOException {
        List<Producto> productos = productoDAO.listar();
        request.setAttribute("productos", productos);
        request.setAttribute("resumen", productoDAO.resumen());
        request.setAttribute("producto", producto);
        request.setAttribute("esNuevo", producto.getId() == 0);
        request.setAttribute("abrirModal", abrirModal);
        request.getRequestDispatcher("/WEB-INF/views/productos/lista.jsp").forward(request, response);
    }

    private void guardar(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        Producto producto = leerProducto(request);
        
        // Manejo de archivo de imagen subido desde el dispositivo local (soporta > 100 MB)
        String imagenSubida = guardarArchivoImagen(request);
        if (imagenSubida != null && !imagenSubida.isBlank()) {
            producto.setImagen(imagenSubida);
        }

        boolean esNuevo = producto.getId() <= 0;
        String error = validar(producto, esNuevo);
        if (error == null && productoDAO.existeCodigo(producto.getCodigo(), producto.getId())) {
            error = "Ya existe otro producto activo con ese código.";
        }
        if (error != null) {
            Flash.error(request, error);
            mostrarLista(request, response, producto, true);
            return;
        }

        if (esNuevo) {
            producto.setId(0); // Asegurar que sea 0 para identity insert en SQL Server
            productoDAO.insertar(producto);
            Flash.exito(request, "Plato o bebida registrado correctamente en la carta.");
        } else if (productoDAO.actualizar(producto)) {
            Flash.exito(request, "Plato o bebida actualizado correctamente.");
        } else {
            Flash.error(request, "El plato o bebida ya no existe o está inactivo.");
        }
        response.sendRedirect(request.getContextPath() + "/productos");
    }

    private String guardarArchivoImagen(HttpServletRequest request) {
        try {
            Part parte = request.getPart("archivoImagen");
            if (parte == null || parte.getSize() == 0) {
                return null;
            }

            // Verificación binaria de Magic Bytes reales
            try (InputStream testIn = parte.getInputStream()) {
                if (!FileSecurityValidator.esImagenValida(testIn)) {
                    LOG.warning("Intento de subida de archivo peligroso o no válido en productos.");
                    return null;
                }
            }

            String contentType = parte.getContentType();
            String extension = contentType != null ? TIPOS_IMAGEN.get(contentType.toLowerCase(Locale.ROOT)) : null;
            if (extension == null) {
                extension = ".jpg";
            }

            String uploadsPath = getServletContext().getRealPath("/assets/images/platos");
            if (uploadsPath == null) {
                return null;
            }
            Path directorio = Path.of(uploadsPath);
            Files.createDirectories(directorio);

            String nombreArchivo = "prod_" + System.currentTimeMillis() + "_" + UUID.randomUUID().toString().substring(0, 8) + extension;
            Path destino = directorio.resolve(nombreArchivo);
            try (InputStream entrada = parte.getInputStream()) {
                Files.copy(entrada, destino, StandardCopyOption.REPLACE_EXISTING);
            }
            return request.getContextPath() + "/assets/images/platos/" + nombreArchivo;
        } catch (Exception e) {
            LOG.log(Level.WARNING, "Error al guardar la imagen subida", e);
            return null;
        }
    }

    private void eliminar(HttpServletRequest request, HttpServletResponse response) throws SQLException, IOException {
        Integer id = entero(request.getParameter("id"));
        if (id == null || id <= 0) {
            Flash.error(request, "El identificador del producto no es válido.");
        } else if (productoDAO.eliminar(id)) {
            Flash.exito(request, "Producto quitado de la carta del cliente correctamente.");
        } else {
            Flash.error(request, "El producto no existe o ya está quitado.");
        }
        response.sendRedirect(request.getContextPath() + "/productos");
    }

    private void restaurar(HttpServletRequest request, HttpServletResponse response) throws SQLException, IOException {
        Integer id = entero(request.getParameter("id"));
        if (id == null || id <= 0) {
            Flash.error(request, "El identificador del producto no es válido.");
        } else if (productoDAO.restaurar(id)) {
            Flash.exito(request, "Producto republicado en la carta del cliente con éxito.");
        } else {
            Flash.error(request, "El producto no existe o ya está en carta.");
        }
        response.sendRedirect(request.getContextPath() + "/productos");
    }

    private void eliminarPermanente(HttpServletRequest request, HttpServletResponse response) throws SQLException, IOException {
        Integer id = entero(request.getParameter("id"));
        if (id == null || id <= 0) {
            Flash.error(request, "El identificador del producto no es válido.");
        } else if (productoDAO.eliminarPermanente(id)) {
            Flash.exito(request, "Producto eliminado definitivamente de la base de datos.");
        } else {
            Flash.error(request, "No se encontró el producto en la base de datos.");
        }
        response.sendRedirect(request.getContextPath() + "/productos");
    }

    private Producto leerProducto(HttpServletRequest request) {
        Producto producto = new Producto();
        Integer id = entero(request.getParameter("id"));
        producto.setId(id == null ? 0 : id);
        
        String codigo = valor(request.getParameter("codigo")).toUpperCase(Locale.ROOT);
        if (codigo.isBlank()) {
            codigo = "PROD-" + System.currentTimeMillis() % 100000;
        }
        producto.setCodigo(codigo);
        producto.setNombre(valor(request.getParameter("nombre")));
        producto.setDescripcion(valor(request.getParameter("descripcion")));
        
        String cat = valor(request.getParameter("categoria"));
        producto.setCategoria(cat.isBlank() ? "Platos" : cat);
        String rest = valor(request.getParameter("restaurante"));
        producto.setRestaurante(rest.isBlank() ? "mcdonalds" : rest);
        producto.setImagen(valor(request.getParameter("imagen")));
        
        String unidad = valor(request.getParameter("unidadMedida"));
        producto.setUnidadMedida(unidad.isBlank() ? "Porción" : unidad);
        
        BigDecimal compra = decimal(request.getParameter("precioCompra"));
        BigDecimal venta = decimal(request.getParameter("precioVenta"));
        producto.setPrecioCompra(compra != null ? compra : (venta != null ? venta.multiply(new BigDecimal("0.6")) : BigDecimal.ZERO));
        producto.setPrecioVenta(venta != null ? venta : BigDecimal.ZERO);
        
        Integer stock = entero(request.getParameter("stock"));
        producto.setStock(stock != null ? stock : 100);
        
        Integer stockMin = entero(request.getParameter("stockMinimo"));
        producto.setStockMinimo(stockMin != null ? stockMin : 5);
        return producto;
    }

    private String validar(Producto producto, boolean esNuevo) {
        if (!esNuevo && producto.getId() <= 0) {
            return "El identificador del producto no es válido.";
        }
        if (producto.getNombre().isBlank()) {
            return "El nombre del plato o bebida es obligatorio.";
        }
        if (producto.getPrecioVenta() == null || producto.getPrecioVenta().compareTo(BigDecimal.ZERO) <= 0) {
            return "Debes ingresar un precio de venta válido mayor a 0.";
        }
        return null;
    }

    private boolean precioValido(BigDecimal precio) {
        return precio.signum() >= 0 && precio.scale() <= 2 && precio.precision() - precio.scale() <= 8;
    }

    private String valor(String texto) {
        return texto == null ? "" : texto.trim();
    }

    private Integer entero(String texto) {
        try {
            return texto == null || texto.isBlank() ? null : Integer.valueOf(texto.trim());
        } catch (NumberFormatException e) {
            return null;
        }
    }

    private BigDecimal decimal(String texto) {
        try {
            return texto == null || texto.isBlank() ? null : new BigDecimal(texto.trim());
        } catch (NumberFormatException e) {
            return null;
        }
    }
}
