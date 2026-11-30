<%@ include file="/WEB-INF/views/layout/head.jspf" %>
<c:set var="activo" value="personas" />
<c:set var="esNueva" value="${persona.idPersona == 0}" />
<%@ include file="/WEB-INF/views/layout/menu.jspf" %>

<div class="d-flex justify-content-between align-items-center mb-3">
    <h3 class="mb-0">Personas</h3>
    <button type="button" class="btn btn-primary" id="btnNuevaPersona"
            data-bs-toggle="modal" data-bs-target="#modalPersona">
        <i class="fa-solid fa-plus me-1"></i>Nuevo
    </button>
</div>

<div class="card shadow-sm">
    <div class="card-header bg-white d-flex flex-wrap justify-content-between align-items-center gap-2">
        <span class="card-header-tabla"><i class="fa-solid fa-list me-2"></i>Lista de personas</span>
        <form method="get" action="${ctx}/personas" class="d-flex gap-2">
            <input type="text" name="buscar" class="form-control form-control-sm" style="width: 260px;"
                   placeholder="Buscar por nombre, apellido o DNI" value="${fn:escapeXml(buscar)}">
            <button type="submit" class="btn btn-sm btn-outline-secondary"><i class="fa-solid fa-magnifying-glass"></i></button>
        </form>
    </div>
    <div class="table-responsive">
        <table class="table table-hover align-middle mb-0 tabla-plantilla">
            <thead>
            <tr>
                <th>N°</th>
                <th>Nombre</th>
                <th>Apellido</th>
                <th>DNI</th>
                <th>Teléfono</th>
                <th class="text-end">Acción</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="p" items="${personas}" varStatus="fila">
                <tr>
                    <td><c:out value="${fila.index + 1}" /></td>
                    <td><c:out value="${p.nombre}" /></td>
                    <td><c:out value="${p.apellido}" /></td>
                    <td><c:out value="${p.dni}" /></td>
                    <td><c:out value="${p.telefono}" /></td>
                    <td class="text-end">
                        <button type="button" class="btn btn-sm btn-primary rounded-2 btn-editar-persona"
                                data-bs-toggle="modal" data-bs-target="#modalPersona"
                                data-id-persona="${p.idPersona}"
                                data-nombre="${fn:escapeXml(p.nombre)}"
                                data-apellido="${fn:escapeXml(p.apellido)}"
                                data-dni="${p.dni}"
                                data-telefono="${fn:escapeXml(p.telefono)}">
                            <i class="fa-solid fa-pen-to-square"></i>
                        </button>
                        <form method="post" action="${ctx}/personas" class="d-inline"
                              data-confirmar="¿Eliminar a ${fn:escapeXml(p.nombreCompleto)}?">
                            <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                            <input type="hidden" name="accion" value="eliminar">
                            <input type="hidden" name="id" value="${p.idPersona}">
                            <button type="submit" class="btn btn-sm btn-outline-danger rounded-2">
                                <i class="fa-solid fa-trash"></i>
                            </button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty personas}">
                <tr>
                    <td colspan="6" class="text-center text-muted py-4">No hay registros</td>
                </tr>
            </c:if>
            </tbody>
        </table>
    </div>
</div>

<c:if test="${totalPaginas > 1}">
    <nav class="mt-3">
        <ul class="pagination justify-content-center">
            <c:forEach begin="1" end="${totalPaginas}" var="n">
                <li class="page-item ${n == pagina ? 'active' : ''}">
                    <a class="page-link" href="${ctx}/personas?buscar=${fn:escapeXml(buscar)}&pagina=${n}">${n}</a>
                </li>
            </c:forEach>
        </ul>
    </nav>
</c:if>

<%-- Un solo modal para crear y editar, igual que en usuarios/lista.jsp --%>
<div class="modal fade" id="modalPersona" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <form method="post" action="${ctx}/personas" data-cargando novalidate>
                <div class="modal-header">
                    <h5 class="modal-title" id="modalPersonaTitulo">${esNueva ? 'Nueva persona' : 'Editar persona'}</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <input type="hidden" name="_csrf" value="${sessionScope.csrf}">
                    <input type="hidden" name="accion" value="guardar">
                    <input type="hidden" name="idPersona" value="${persona.idPersona}">

                    <div class="row g-3">
                        <div class="col-md-6">
                            <label class="form-label" for="nombre">Nombre</label>
                            <input type="text" class="form-control" id="nombre" name="nombre"
                                   value="${fn:escapeXml(persona.nombre)}" required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label" for="apellido">Apellido</label>
                            <input type="text" class="form-control" id="apellido" name="apellido"
                                   value="${fn:escapeXml(persona.apellido)}" required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label" for="dni">DNI</label>
                            <input type="text" class="form-control" id="dni" name="dni" maxlength="8" pattern="\d{8}"
                                   value="${fn:escapeXml(persona.dni)}" required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label" for="telefono">Teléfono</label>
                            <input type="text" class="form-control" id="telefono" name="telefono"
                                   value="${fn:escapeXml(persona.telefono)}" required>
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
    <span class="d-none" data-modal-autoabrir="modalPersona"></span>
</c:if>

<script>
    (function () {
        var tituloEl = document.getElementById("modalPersonaTitulo");

        document.getElementById("btnNuevaPersona").addEventListener("click", function () {
            tituloEl.textContent = "Nueva persona";
        });

        document.querySelectorAll(".btn-editar-persona").forEach(function (boton) {
            boton.addEventListener("click", function () {
                tituloEl.textContent = "Editar persona";
            });
        });
    })();
</script>

<%@ include file="/WEB-INF/views/layout/scripts.jspf" %>
