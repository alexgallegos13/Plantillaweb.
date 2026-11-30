<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<c:set var="activo" value="productos" />
<%@ include file="/WEB-INF/views/layout/menu.jspf" %>

<div class="page-header">
    <div>
        <h3 class="page-title">Productos</h3>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${ctx}/dashboard">Inicio</a></li>
                <li class="breadcrumb-item active" aria-current="page">Productos</li>
            </ol>
        </nav>
    </div>
</div>

<section class="productos-resumen" aria-label="Resumen del inventario">
    <article class="producto-indicador">
        <span class="producto-indicador-icono"><i class="fa-solid fa-boxes-stacked"></i></span>
        <div><span class="producto-indicador-label">Productos activos</span>
            <strong><c:out value="${resumen.totalProductos}" /></strong></div>
    </article>
    <article class="producto-indicador">
        <span class="producto-indicador-icono producto-icono-warning"><i class="fa-solid fa-triangle-exclamation"></i></span>
        <div><span class="producto-indicador-label">Stock bajo</span>
            <strong><c:out value="${resumen.stockBajo}" /></strong></div>
    </article>
    <article class="producto-indicador">
        <span class="producto-indicador-icono producto-icono-danger"><i class="fa-solid fa-box-open"></i></span>
        <div><span class="producto-indicador-label">Agotados</span>
            <strong><c:out value="${resumen.agotados}" /></strong></div>
    </article>
    <article class="producto-indicador">
        <span class="producto-indicador-icono producto-icono-success"><i class="fa-solid fa-coins"></i></span>
        <div><span class="producto-indicador-label">Valor del inventario</span>
            <strong>$ <c:out value="${resumen.valorInventario}" /></strong></div>
    </article>
</section>

<div class="table-card">
    <div class="table-header">
        <span class="card-header-tabla"><i class="fa-solid fa-box me-2 text-primary"></i>Inventario de productos</span>
        <button type="button" class="btn btn-primary" id="btnNuevoProducto"
                data-bs-toggle="modal" data-bs-target="#modalProducto">
            <i class="fa-solid fa-plus me-1"></i>Nuevo producto
        </button>
    </div>
    <div class="table-responsive">
        <table class="table table-hover align-middle mb-0 tabla-plantilla" id="tablaProductos">
            <thead>
            <tr>
                <th>Código</th><th>Producto</th><th>Unidad</th><th class="text-end">Compra</th>
                <th class="text-end">Venta</th><th class="text-end">Stock</th><th>Estado</th><th class="text-end">Acción</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="p" items="${productos}">
                <tr>
                    <td><span class="producto-codigo"><c:out value="${p.codigo}" /></span></td>
                    <td>
                        <strong><c:out value="${p.nombre}" /></strong>
                        <c:if test="${not empty p.descripcion}">
                            <small class="d-block text-muted"><c:out value="${p.descripcion}" /></small>
                        </c:if>
                    </td>
                    <td><c:out value="${p.unidadMedida}" /></td>
                    <td class="text-end">$ <c:out value="${p.precioCompra}" /></td>
                    <td class="text-end">$ <c:out value="${p.precioVenta}" /></td>
                    <td class="text-end"><c:out value="${p.stock}" /></td>
                    <td>
                        <c:choose>
                            <c:when test="${p.estadoStock == 'agotado'}"><span class="badge badge-danger">Agotado</span></c:when>
                            <c:when test="${p.estadoStock == 'bajo'}"><span class="badge badge-warning">Stock bajo</span></c:when>
                            <c:otherwise><span class="badge badge-success">Disponible</span></c:otherwise>
                        </c:choose>
                    </td>
                    <td class="text-end text-nowrap">
                        <button type="button" class="btn btn-accion btn-accion-primary btn-editar-producto"
                                title="Editar producto" data-bs-toggle="modal" data-bs-target="#modalProducto"
                                data-id="${p.id}" data-codigo="${fn:escapeXml(p.codigo)}"
                                data-nombre="${fn:escapeXml(p.nombre)}" data-descripcion="${fn:escapeXml(p.descripcion)}"
                                data-unidad-medida="${fn:escapeXml(p.unidadMedida)}"
                                data-precio-compra="${p.precioCompra}" data-precio-venta="${p.precioVenta}"
                                data-stock="${p.stock}" data-stock-minimo="${p.stockMinimo}">
                            <i class="fa-solid fa-pen-to-square"></i>
                        </button>
                        <form method="post" action="${ctx}/productos" class="d-inline"
                              data-confirmar="¿Desactivar el producto ${fn:escapeXml(p.nombre)}?"
                              data-confirmar-tipo="advertencia">
                            <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                            <input type="hidden" name="accion" value="eliminar">
                            <input type="hidden" name="id" value="${p.id}">
                            <button type="submit" class="btn btn-accion btn-accion-warning" title="Desactivar producto">
                                <i class="fa-solid fa-ban"></i>
                            </button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty productos}">
                <tr><td colspan="8">
                    <div class="empty-state">
                        <i class="fa-solid fa-box-open"></i>
                        <span class="empty-state-titulo">No hay productos</span>
                        <span class="empty-state-texto">Registra el primer producto para comenzar el inventario.</span>
                    </div>
                </td></tr>
            </c:if>
            </tbody>
        </table>
    </div>
</div>

<div class="modal fade" id="modalProducto" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <form method="post" action="${ctx}/productos" autocomplete="off" data-cargando novalidate>
                <div class="modal-header">
                    <h5 class="modal-title" id="modalProductoTitulo">${esNuevo ? 'Nuevo producto' : 'Editar producto'}</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
                </div>
                <div class="modal-body">
                    <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                    <input type="hidden" name="accion" value="guardar">
                    <input type="hidden" name="id" value="${producto.id}">
                    <div class="row g-3">
                        <div class="col-12 col-md-4">
                            <label class="form-label" for="codigo">Código</label>
                            <input class="form-control" id="codigo" name="codigo" maxlength="30" required
                                   pattern="[A-Za-z0-9][A-Za-z0-9._/-]{0,29}" value="${fn:escapeXml(producto.codigo)}">
                        </div>
                        <div class="col-12 col-md-8">
                            <label class="form-label" for="nombre">Nombre</label>
                            <input class="form-control" id="nombre" name="nombre" maxlength="150" required
                                   value="${fn:escapeXml(producto.nombre)}">
                        </div>
                        <div class="col-12">
                            <label class="form-label" for="descripcion">Descripción</label>
                            <input class="form-control" id="descripcion" name="descripcion" maxlength="255"
                                   value="${fn:escapeXml(producto.descripcion)}">
                        </div>
                        <div class="col-12 col-md-4">
                            <label class="form-label" for="unidadMedida">Unidad de medida</label>
                            <input class="form-control" id="unidadMedida" name="unidadMedida" maxlength="20" required
                                   value="${fn:escapeXml(producto.unidadMedida)}">
                        </div>
                        <div class="col-12 col-md-4">
                            <label class="form-label" for="precioCompra">Precio de compra</label>
                            <input type="number" class="form-control" id="precioCompra" name="precioCompra"
                                   min="0" max="99999999.99" step="0.01" required value="${producto.precioCompra}">
                        </div>
                        <div class="col-12 col-md-4">
                            <label class="form-label" for="precioVenta">Precio de venta</label>
                            <input type="number" class="form-control" id="precioVenta" name="precioVenta"
                                   min="0" max="99999999.99" step="0.01" required value="${producto.precioVenta}">
                        </div>
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="stock">Stock actual</label>
                            <input type="number" class="form-control" id="stock" name="stock" min="0"
                                   max="2147483647" step="1" required value="${producto.stock}">
                        </div>
                        <div class="col-12 col-md-6">
                            <label class="form-label" for="stockMinimo">Stock mínimo</label>
                            <input type="number" class="form-control" id="stockMinimo" name="stockMinimo" min="0"
                                   max="2147483647" step="1" required value="${producto.stockMinimo}">
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Cancelar</button>
                    <button type="submit" class="btn btn-primary"><i class="fa-solid fa-floppy-disk me-1"></i>Guardar</button>
                </div>
            </form>
        </div>
    </div>
</div>

<c:if test="${abrirModal}">
    <span class="d-none" data-modal-autoabrir="modalProducto"></span>
</c:if>

<script>
    (function () {
        var titulo = document.getElementById("modalProductoTitulo");
        document.getElementById("btnNuevoProducto").addEventListener("click", function () {
            titulo.textContent = "Nuevo producto";
        });
        document.querySelectorAll(".btn-editar-producto").forEach(function (boton) {
            boton.addEventListener("click", function () {
                titulo.textContent = "Editar producto";
            });
        });
    })();
</script>

<c:if test="${not empty productos}">
    <script>
        function inicializarTablaProductos() {
            $("#tablaProductos").DataTable({
                language: DATATABLES_ES,
                pageLength: 10,
                lengthMenu: [10, 25, 50, 100],
                responsive: true,
                autoWidth: false,
                columnDefs: [
                    { orderable: false, targets: [7] },
                    { responsivePriority: 1, targets: [1, 7] },
                    { responsivePriority: 2, targets: 0 },
                    { responsivePriority: 3, targets: 6 }
                ]
            });
        }
        if (document.readyState === "loading") {
            document.addEventListener("DOMContentLoaded", inicializarTablaProductos);
        } else {
            inicializarTablaProductos();
        }
    </script>
</c:if>

<%@ include file="/WEB-INF/views/layout/scripts.jspf" %>
