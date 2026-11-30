<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<c:set var="activo" value="productos" />
<c:set var="esNuevo" value="${producto.idProducto == 0}" />
<%@ include file="/WEB-INF/views/layout/menu.jspf" %>

<div class="d-flex justify-content-between align-items-center mb-3">
    <h3 class="mb-0">Productos</h3>
    <button type="button" class="btn btn-primary" id="btnNuevoProducto"
            data-bs-toggle="modal" data-bs-target="#modalProducto">
        <i class="fa-solid fa-plus me-1"></i>Nuevo
    </button>
</div>

<div class="card shadow-sm">
    <div class="card-header bg-white d-flex flex-wrap justify-content-between align-items-center gap-2">
        <span class="card-header-tabla"><i class="fa-solid fa-box me-2"></i>Lista de productos</span>
        <form method="get" action="${ctx}/productos" class="d-flex gap-2">
            <input type="text" name="buscar" class="form-control form-control-sm" style="width: 260px;"
                   placeholder="Buscar por código o nombre" value="${fn:escapeXml(buscar)}">
            <button type="submit" class="btn btn-sm btn-outline-secondary"><i class="fa-solid fa-magnifying-glass"></i></button>
        </form>
    </div>
    <div class="table-responsive">
        <table class="table table-hover align-middle mb-0 tabla-plantilla">
            <thead><tr><th>N°</th><th>Código</th><th>Nombre</th><th>Precio</th><th>Stock</th><th class="text-end">Acción</th></tr></thead>
            <tbody>
            <c:forEach var="p" items="${productos}" varStatus="fila">
                <tr>
                    <td><c:out value="${fila.index + 1}" /></td>
                    <td><c:out value="${p.codigo}" /></td>
                    <td><c:out value="${p.nombre}" /></td>
                    <td><c:out value="${p.precio}" /></td>
                    <td><c:out value="${p.stock}" /></td>
                    <td class="text-end">
                        <button type="button" class="btn btn-sm btn-primary rounded-2 btn-editar-producto"
                                data-bs-toggle="modal" data-bs-target="#modalProducto"
                                data-id-producto="${p.idProducto}" data-codigo="${fn:escapeXml(p.codigo)}"
                                data-nombre="${fn:escapeXml(p.nombre)}" data-descripcion="${fn:escapeXml(p.descripcion)}"
                                data-precio="${p.precio}" data-stock="${p.stock}">
                            <i class="fa-solid fa-pen-to-square"></i>
                        </button>
                        <form method="post" action="${ctx}/productos" class="d-inline"
                              data-confirmar="¿Eliminar el producto ${fn:escapeXml(p.nombre)}?">
                            <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                            <input type="hidden" name="accion" value="eliminar">
                            <input type="hidden" name="id" value="${p.idProducto}">
                            <button type="submit" class="btn btn-sm btn-outline-danger rounded-2"><i class="fa-solid fa-trash"></i></button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty productos}"><tr><td colspan="6" class="text-center text-muted py-4">No hay registros</td></tr></c:if>
            </tbody>
        </table>
    </div>
</div>

<c:if test="${totalPaginas > 1}">
    <nav class="mt-3"><ul class="pagination justify-content-center">
        <c:forEach begin="1" end="${totalPaginas}" var="n">
            <li class="page-item ${n == pagina ? 'active' : ''}">
                <a class="page-link" href="${ctx}/productos?buscar=${fn:escapeXml(buscar)}&pagina=${n}">${n}</a>
            </li>
        </c:forEach>
    </ul></nav>
</c:if>

<div class="modal fade" id="modalProducto" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog"><div class="modal-content">
        <form method="post" action="${ctx}/productos" data-cargando novalidate>
            <div class="modal-header">
                <h5 class="modal-title" id="modalProductoTitulo">${esNuevo ? 'Nuevo producto' : 'Editar producto'}</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                <input type="hidden" name="accion" value="guardar">
                <input type="hidden" name="idProducto" value="${producto.idProducto}">
                <div class="row g-3">
                    <div class="col-md-6"><label class="form-label">Código</label>
                        <input class="form-control" name="codigo" value="${fn:escapeXml(producto.codigo)}" required></div>
                    <div class="col-md-6"><label class="form-label">Nombre</label>
                        <input class="form-control" name="nombre" value="${fn:escapeXml(producto.nombre)}" required></div>
                    <div class="col-12"><label class="form-label">Descripción</label>
                        <textarea class="form-control" name="descripcion">${fn:escapeXml(producto.descripcion)}</textarea></div>
                    <div class="col-md-6"><label class="form-label">Precio</label>
                        <input type="number" step="0.01" min="0" class="form-control" name="precio" value="${producto.precio}" required></div>
                    <div class="col-md-6"><label class="form-label">Stock</label>
                        <input type="number" min="0" class="form-control" name="stock" value="${producto.stock}" required></div>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Cancelar</button>
                <button type="submit" class="btn btn-primary"><i class="fa-solid fa-floppy-disk me-1"></i>Guardar</button>
            </div>
        </form>
    </div></div>
</div>

<c:if test="${abrirModal}"><span class="d-none" data-modal-autoabrir="modalProducto"></span></c:if>
<script>
    (function () {
        var titulo = document.getElementById("modalProductoTitulo");
        document.getElementById("btnNuevoProducto").addEventListener("click", function () {
            titulo.textContent = "Nuevo producto";
        });
        document.querySelectorAll(".btn-editar-producto").forEach(function (boton) {
            boton.addEventListener("click", function () { titulo.textContent = "Editar producto"; });
        });
    })();
</script>
<%@ include file="/WEB-INF/views/layout/scripts.jspf" %>
